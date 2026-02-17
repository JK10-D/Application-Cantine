package cantine.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import cantine.domain.TypePlat;
import cantine.repository.PlatRepository;
import cantine.repository.TypePlatRepository;
import cantine.util.Alert;
import jakarta.annotation.security.RolesAllowed;
import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
@RolesAllowed( "ADMIN" )
@RequestMapping( "/typePlat" )
public class TypePlatController {

	// -------
	// Composants injectés
	// -------

	private final TypePlatRepository	typePlatRepository;
	private final PlatRepository		platRepository;

	// =======
	// Page Liste
	// =======

	// list()

	@GetMapping( "/list" )
	public String list( Model model ) {
		
		buildListContent( model );
		return "typePlat/list.html";
		
	}

	// delete()

	@PostMapping( "/delete" )
	public String delete( Long id, Model model ) {

		if ( platRepository.compterPourIdTypePlat( id ) == 0 ) {
			typePlatRepository.deleteById( id );
			model.addAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Suppression effectuée avec succès" ) );
		} else {
			model.addAttribute( "alert", new Alert( Alert.Color.DANGER,
					"Suppression impossible.<br>Au moins un plat est rattaché à ce type" ) );
		}

		return buildListContent( model );

	}

	// buildListContent()
	// Contenu asynchrone de la page Listee

	@PostMapping( "/list/content" )
	public String buildListContent( Model model ) {
		var list = typePlatRepository.findAll();
		model.addAttribute( "list", list );
		return "typePlat/list.html :: #async_content";
	}

	// =======
	// Page Formulaire
	// =======

	// edit()

	@GetMapping( path = "/form" )
	public String edit( Long id, Model model ) {

		TypePlat item;
		if ( id == null ) {
			item = new TypePlat();
		} else {
			item = typePlatRepository.findById( id ).get();
		}
		return buildPageForm( item, model );

	}

	// save()

	@PostMapping( "/form" )
	public String save(
			TypePlat item,
			BindingResult result,
			Model model,
			RedirectAttributes ra ) {

		// Vérifie l'unicité du nom
		if ( !platRepository.verifierUniciteNom( item.getNom(), item.getIdTypePlat() ) ) {
			result.rejectValue( "nom", "", "Ce nom est déjà utilisé" );
			return buildPageForm( item, model );
		}
		// Effectue la mise à jour
		typePlatRepository.save( item );
		ra.addFlashAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Mise à jour effectuée avec succès" ) );
		return "redirect:/typePlat/list";

	}

	// buildPageForm()

	private String buildPageForm( TypePlat item, Model model ) {
		model.addAttribute( "item", item );
		return "plat/form.html";
	}

}
