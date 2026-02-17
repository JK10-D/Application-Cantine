package cantine.controller;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import cantine.domain.Ingredient;
import cantine.domain.PlatIngredient;
import cantine.repository.IngredientRepository;
import cantine.repository.PlatIngredientRepository;
import cantine.repository.PlatRepository;
import cantine.repository.TypePlatRepository;
import cantine.repository.UniteRepository;
import cantine.util.Alert;
import cantine.util.Paging;
import jakarta.annotation.security.RolesAllowed;
import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
@RolesAllowed( "GESTION" )
@RequestMapping( "/ingredient" )
@SessionAttributes( "pagingIngredient" )
public class IngredientController {

	// -------
	// Composants injectés
	// -------

	private final IngredientRepository		ingredientRepository;
	private final UniteRepository			uniteRepository;
	private final PlatRepository			platRepository;
	private final TypePlatRepository		typePlatRepository;
	private final PlatIngredientRepository	platIngredientRepository;

	// -------
	// Attributs de session
	// -------

	@ModelAttribute
	public Paging getPaging( @ModelAttribute( "pagingIngredient" ) Paging paging ) {
		return paging;
	}

	// =======
	// Page Liste
	// =======

	// list()

	@GetMapping( "/list" )
	public String list( Paging paging, Model model ) {

		buildListContent( paging, model );
		return "ingredient/list.html";

	}

	// delete()

	@PostMapping( "/delete" )
	public String delete( Long id, Paging paging, Model model ) {

		if ( platIngredientRepository.countByIdIngredient( id ) == 0 ) {
			ingredientRepository.deleteById( id );
			model.addAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Suppression effectuée avec succès" ) );
		} else {
			model.addAttribute( "alert", new Alert( Alert.Color.DANGER,
					"Suppression impossible.<br>Au moins un plat est rattaché à cet ingredient" ) );
		}
		return buildListContent( paging, model );

	}

	// buildListContent()
	// Contenu asynchrone de la page Listee

	@PostMapping( "/list/content" )
	public String buildListContent( Paging paging, Model model ) {
		var page = getPage( paging );
		for ( var item : page ) {
			item.setUnite( uniteRepository );
		}
		model.addAttribute( "list", page.getContent() );
		return "ingredient/list.html :: #async_content";
	}

	// getPage() : pagination de la liste

	private Page<Ingredient> getPage( Paging paging ) {
		Page<Ingredient> page;
		while ( true ) {
			var pageable = PageRequest.of( paging.getPageNum() - 1, paging.getPageSize(), Sort.by( "nom" ) );
			if ( paging.getSearch() == null ) {
				page = ingredientRepository.findAll( pageable );
			} else {
				page = ingredientRepository.findByNomContainingIgnoreCase( paging.getSearch(), pageable );
			}
			if ( paging.getPageNum() <= page.getTotalPages() || page.getTotalPages() == 0 ) {
				paging.setTotalPages( page.getTotalPages() );
				return page;
			}
			paging.setPageNum( page.getTotalPages() );
		}
	}

	// =======
	// Page Formulaire
	// =======

	// edit()

	@GetMapping( path = "/form" )
	public String edit( Long id, Model model ) {

		Ingredient item;
		if ( id == null ) {
			item = new Ingredient();
		} else {
			item = ingredientRepository.findById( id ).get();
		}
		return buildPageForm( item, model );

	}

	// save()

	@PostMapping( "/form" )
	public String save(
			@ModelAttribute( "item" ) Ingredient item,
			BindingResult result,
			Model model,
			RedirectAttributes ra ) {

		if ( !ingredientRepository.verifierUniciteNom( item.getNom(), item.getIdIngredient() ) ) {
			result.rejectValue( "nom", "", "Ce nom est déjà utilisé" );
			return buildPageForm( item, model );
		}
		ingredientRepository.save( item );
		ra.addFlashAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Mise à jour effectuée avec succès" ) );
		return "redirect:/ingredient/list";

	}

	// private buildPageForm()

	private String buildPageForm( Ingredient item, Model model ) {
		model.addAttribute( "item", item );
		model.addAttribute( "unites", uniteRepository.findAll() );
		return "ingredient/form.html";
	}

	// =======
	// Page Liste des plats d'un ingrédient versin1
	// Mise à jour individuelle d'un élément PlatIngredient
	// =======

	// plats()

	@GetMapping( path = "/plats" )
	public String plats( Long id, Model model ) {

		buildPlatsContent( id, model );
		return "ingredient/plats.html";

	}

	// removePlat()

	@PostMapping( "/removePlat" )
	public String removePlat( Long idPlat, Long idIngredient, String abrevUnite, Model model ) {

		platIngredientRepository.delete( idPlat, idIngredient );
		return buildPlatsContent( idIngredient, model );

	}

	// buildPlatsContent()

	private String buildPlatsContent( Long idIngredient, Model model ) {
		var item = ingredientRepository.findById( idIngredient ).get();
		item.setUnite( uniteRepository );
		item.setPlatIngredients( platIngredientRepository );
		item.updatePlatIngredients( platRepository, null );
		model.addAttribute( "item", item );
		return "ingredient/plats.html :: #async_content";
	}

	// =======
	// Page Formulaire d'un plat pour un ingrédient
	// =======

	// editPlat()

	@GetMapping( path = "/plat" )
	public String editPlat( Long idIngredient, Long idPlat, Model model ) {

		PlatIngredient item;
		if ( idPlat == null ) {
			item = new PlatIngredient( null, idIngredient );
		} else {
			item = platIngredientRepository.findById( idPlat, idIngredient ).get();
		}
		return buildPagePlat( item, model );

	}

	// savePlat()

	@PostMapping( "/plat" )
	public String savePlat(
			@ModelAttribute( "item" ) PlatIngredient item,
			BindingResult result,
			Model model,
			RedirectAttributes ra ) {

		if ( item.getPseudoId() == null
				&& platIngredientRepository.exists( item.getIdPlat(), item.getIdIngredient() ) ) {
			model.addAttribute( "alert", new Alert( Alert.Color.DANGER, "Ce plat contient d'éjà l'ingrédient" ) );
			return buildPagePlat( item, model );
		}
		platIngredientRepository.save( item );
		ra.addFlashAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Mise à jour effectuée avec succès" ) );
		return "redirect:/ingredient/plats?id=" + item.getIdIngredient();

	}

	// buildSelectPlats()

	@PostMapping( "/platsDuType" )
	public String buildSelectPlats( Long idTypePlat, Model model ) {
		model.addAttribute( "plats", platRepository.findByIdTypePlat( idTypePlat ) );
		return "ingredient/plat.html :: #selectPlats";
	}
	
	
	// buildPagePlat()

	private String buildPagePlat( PlatIngredient item, Model model ) {
		if ( item.getPseudoId() == null ) {
			Long	idTypePlat	= null;
			var		typePlats	= typePlatRepository.findAll();
			if ( item.getIdPlat() == null ) {
				idTypePlat = typePlats.iterator().next().getIdTypePlat();
			} else {
				item.setPlat( platRepository );
				idTypePlat = item.getPlat().getIdTypePlat();
			}
			model.addAttribute( "typePlats", typePlats );
			model.addAttribute( "idTypePlat", idTypePlat );
			buildSelectPlats( idTypePlat, model );
		} else {
			item.setPlat( platRepository );
			item.getPlat().setTypePlat( typePlatRepository );
		}
		item.setIngredient( ingredientRepository );
		item.getIngredient().setUnite( uniteRepository );
		model.addAttribute( "item", item );
		return "ingredient/plat.html";
	}

	// =======
	// Page Liste des plats d'un ingrédient version 2
	// Mise à jour globale
	// =======

	// v2_plats()

	@GetMapping( path = "/v2/plats" )
	public String v2_plats( Long id, Model model ) {

		var item = ingredientRepository.findById( id ).get();
		item.setPlatIngredients( platIngredientRepository );
		return v2_buildPagePlats( item, model );

	}

	// v2_addPlat()

	@PostMapping( "/v2/addPlat" )
	public String v2_addPlat( Ingredient item, Long idPlat, Model model ) {

		var pi = new PlatIngredient( idPlat, item.getIdIngredient() );
		if ( item.getPlatIngredients().contains( pi ) ) {
			model.addAttribute( "alert", new Alert( Alert.Color.DANGER, "Ce plat est déjà présent dans la liste" ) );
		} else {
			item.getPlatIngredients().add( pi );
		}
		return v2_buildPlatsContent( item, model );

	}

	// v2_removePlat()

	@PostMapping( "/v2/removePlat" )
	public String v2_removePlat( Ingredient item, Long idPlat, Model model ) {

		var pi = new PlatIngredient( idPlat, item.getIdIngredient() );
		item.getPlatIngredients().remove( pi );
		return v2_buildPlatsContent( item, model );

	}

	// v2_savePlats()

	@PostMapping( "/v2/savePlats" )
	public String v2_savePlats( Ingredient item, RedirectAttributes ra ) {

		platIngredientRepository.saveChildren( item );
		ra.addFlashAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Mise à jour effectuée avec succès" ) );
		return "redirect:/ingredient/list";

	}
	
	// v2_buildSelectPlats()

	@PostMapping( "/v2/platsDuType" )
	public String v2_buildSelectPlats( Long idTypePlat, Model model ) {
		model.addAttribute( "plats", platRepository.findByIdTypePlat( idTypePlat ) );
		return "ingredient/plats2.html :: #selectPlats";
	}

	// v2_buildPlatsContent()

	private String v2_buildPlatsContent( Ingredient item, Model model ) {
		item.setUnite( uniteRepository );
		item.updatePlatIngredients( platRepository, typePlatRepository );
		model.addAttribute( "item", item );
		return "ingredient/plats2.html :: #formIngredient";
	}

	// v2_buildPagePlats()
	
	private String v2_buildPagePlats( Ingredient item, Model model ) {
		var	typePlats	= typePlatRepository.findAll();
		var	idTypePlat	= typePlats.iterator().next().getIdTypePlat();
		model.addAttribute( "idTypePlat", idTypePlat );
		model.addAttribute( "plats", platRepository.findByIdTypePlat( idTypePlat ) );
		model.addAttribute( "typePlats", typePlatRepository.findAll() );
		v2_buildSelectPlats( idTypePlat, model );
		v2_buildPlatsContent( item, model );
		return "ingredient/plats2.html";
	}

	
}
