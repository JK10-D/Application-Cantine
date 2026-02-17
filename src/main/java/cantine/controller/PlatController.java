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

import cantine.domain.MenuPlat;
import cantine.domain.Plat;
import cantine.domain.PlatIngredient;
import cantine.repository.IngredientRepository;
import cantine.repository.MenuPlatRepository;
import cantine.repository.MenuRepository;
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
@RequestMapping( "/plat" )
@SessionAttributes( "pagingPlat" )
public class PlatController {

	// -------
	// Composants injectés
	// -------

	private final PlatRepository			platRepository;
	private final TypePlatRepository		typePlatRepository;
	private final PlatIngredientRepository	platIngredientRepository;
	private final IngredientRepository		ingredientRepository;
	private final UniteRepository			uniteRepository;
	private final MenuRepository			menuRepository;
	private final MenuPlatRepository		menuPlatRepository;

	// -------
	// Attributs de session
	// -------

	@ModelAttribute
	public Paging getPaging( @ModelAttribute( "pagingPlat" ) Paging paging ) {
		return paging;
	}

	// =======
	// Page Liste
	// =======

	// list()

	@GetMapping( "/list" )
	public String list( Paging paging, Model model ) {

		buildListContent( paging, model );
		return "plat/list.html";

	}

	// delete()

	@PostMapping( "/delete" )
	public String delete( Long id, Paging paging, Model model ) {

		if ( menuRepository.countByIdPlat( id ) == 0 ) {
			platRepository.deleteById( id );
			model.addAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Suppression effectuée avec succès" ) );
		} else {
			model.addAttribute( "alert", new Alert( Alert.Color.DANGER,
					"Suppression impossible.<br>Au moins un menu est rattaché à ce plat" ) );
		}
		return buildListContent( paging, model );

	}

	// buildListContent()
	// Contenu asynchrone de la page Listee

	@PostMapping( "/list/content" )
	public String buildListContent( Paging paging, Model model ) {
		var page = getPage( paging );
		for ( var item : page ) {
			item.setTypePlat( typePlatRepository );
		}
		model.addAttribute( "list", page.getContent() );
		return "plat/list.html :: #async_content";
	}

	// getPage() : page de la liste

	private Page<Plat> getPage( Paging paging ) {
		while( true ) {
			Page<Plat> page;
			var pageable = PageRequest.of( paging.getPageNum() - 1, paging.getPageSize(), Sort.by( "nom" ) );
			if ( paging.getSearch() == null ) {
				page = platRepository.findAll( pageable );
			} else {
				page = platRepository.findByNomContainingIgnoreCase( paging.getSearch(), pageable );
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

		Plat item;
		if ( id == null ) {
			item = new Plat();
		} else {
			item = platRepository.findById( id ).get();
			item.setPlatIngredients( platIngredientRepository );
		}
		return buildPageForm( item, model );

	}

	// save()

	@PostMapping( "/form" )
	public String save(
			@ModelAttribute( "item" ) Plat item,
			BindingResult result,
			Model model,
			RedirectAttributes ra ) {

		if ( !platRepository.verifierUniciteNom( item.getNom(), item.getIdPlat() ) ) {
			result.rejectValue( "nom", "", "Ce nom est déjà utilisé" );
			return buildPageForm( item, model );
		}
		platRepository.save( item );
		platIngredientRepository.saveChildren( item );
		ra.addFlashAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Mise à jour effectuée avec succès" ) );
		return "redirect:/plat/list";

	}

	// addIngredient()

	@PostMapping( "/addIngredient" )
	public String addIngredient( Plat item, Long idIngredient, Model model ) {

		var pi = new PlatIngredient( item.getIdPlat(), idIngredient );
		if ( !item.getPlatIngredients().contains( pi ) ) {
			item.getPlatIngredients().add( pi );
		}
		return buildTableIngredients( item, model );

	}

	// removeIngredient()

	@PostMapping( "/removeIngredient" )
	public String removeIngredient( Plat item, Long idIngredient, Model model ) {

		var pi = new PlatIngredient( item.getIdPlat(), idIngredient );
		item.getPlatIngredients().remove( pi );
		return buildTableIngredients( item, model );

	}

	// buildTableIngredients()

	private String buildTableIngredients( Plat item, Model model ) {
		item.updatePlatIngredients( ingredientRepository, uniteRepository );
		model.addAttribute( "item", item );
		return "plat/form.html :: #tableIngredients";
	}

	// buildPageForm()

	private String buildPageForm( Plat item, Model model ) {
		model.addAttribute( "typePlats", typePlatRepository.findAll() );
		model.addAttribute( "ingredients", ingredientRepository.findAll() );
		buildTableIngredients( item, model );
		return "plat/form.html";
	}

	// =======
	// Page Menus
	// =======

	// menus()

	@GetMapping( path = "/menus" )
	public String menus( Long id, Model model ) {

		buildMenusContent( id, model );
		model.addAttribute( "menus", menuRepository.findAll() );
		return "plat/menus.html";

	}

	// addMenu()

	@PostMapping( "/addMenu" )
	public String addMenu( MenuPlat menuPlat, Model model ) {

		if ( !menuPlatRepository.exists( menuPlat.getIdMenu(), menuPlat.getIdPlat() ) ) {
			menuPlatRepository.save( menuPlat );
			model.addAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Mise à jour effectuée avec succès" ) );
		} else {
			model.addAttribute( "alert", new Alert( Alert.Color.DANGER, "Le plat est déjà dans ce menu" ) );
		}
		return buildMenusContent( menuPlat.getIdPlat(), model );

	}

	// removeMenu()

	@PostMapping( "/removeMenu" )
	public String removeMenu( MenuPlat menuPlat, Model model ) {

		menuPlatRepository.delete( menuPlat.getIdMenu(), menuPlat.getIdPlat() );
		model.addAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Suppression effectuée avec succès" ) );
		return buildMenusContent( menuPlat.getIdPlat(), model );

	}

	// buildMenusContent()

	private String buildMenusContent( Long idPlat, Model model ) {
		var plat = platRepository.findById( idPlat ).get();
		plat.setMenuPlats( menuPlatRepository );
		plat.updateMenuPlats( menuRepository );
		for ( var menuPlat : plat.getMenuPlats() ) {
			menuPlat.getMenu().setMenuPlats( menuPlatRepository );
			menuPlat.getMenu().updateMenuPlats( platRepository, null );
		}
		model.addAttribute( "item", plat );
		return "plat/menus.html :: #async_content";
	}

}
