package cantine.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import cantine.domain.Unite;
import cantine.repository.IngredientRepository;
import cantine.repository.UniteRepository;
import cantine.util.Alert;
import jakarta.annotation.security.RolesAllowed;
import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
@RolesAllowed( "ADMIN" )
@RequestMapping( "/unite" )
public class UniteController {

	// -------
	// Composants injectés
	// -------

	private final UniteRepository		uniteRepository;
	private final IngredientRepository	ingredientRepository;

	// =======
	// Page Liste
	// =======

	// list()

	@GetMapping( "/list" )
	public String list( Model model ) {
		buildListContent( model );
		return "unite/list.html";
	}

	// delete()

	@PostMapping( "/delete" )
	public String delete( Long id, Model model ) {

		if ( ingredientRepository.compterPourIdUnite( id ) == 0 ) {
			uniteRepository.deleteById( id );
			model.addAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Suppression effectuée avec succès" ) );
		} else {
			model.addAttribute( "alert", new Alert( Alert.Color.DANGER,
					"Suppression impossible.<br>Au moins un ingrédient est rattaché à cette unité" ) );
		}
		return buildListContent( model );

	}

	// buildListContent()
	// Contenu asynchrone de la page Listee

	@PostMapping( "/list/content" )
	public String buildListContent( Model model ) {
		model.addAttribute( "list", uniteRepository.findAll() );
		return "unite/list.html :: #async_content";
	}

	// =======
	// Page Formulaire
	// =======

	// edit()

	@GetMapping( path = "/form" )
	public String edit( Long id, Model model ) {

		Unite item;
		if ( id == null ) {
			item = new Unite();
		} else {
			item = uniteRepository.findById( id ).get();
		}

		model.addAttribute( "item", item );
		return "unite/form.html";

	}

	// save()

	@PostMapping( "/form" )
	public String save(
			@ModelAttribute( "item" ) Unite item,
			BindingResult result,
			Model model,
			RedirectAttributes ra ) {

		// Vérifie l'unicité du nom
		if ( !uniteRepository.verifierUniciteNom( item.getNom(), item.getIdUnite() ) ) {
			result.rejectValue( "nom", "", "Ce nom est déjà utilisé" );
		}
		// Vérifie l'unicité de l'abréviation
		if ( !uniteRepository.verifierUniciteAbrev( item.getAbrev(), item.getIdUnite() ) ) {
			result.rejectValue( "abrev", "", "Cette abréviation est déjà utilisée" );
		}
		// Réaffiche la page Formulaire en cas d'erreurs
		if ( result.hasErrors() ) {
			return buildPageForm( item, model );
		}

		uniteRepository.save( item );
		ra.addFlashAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Mise à jour effectuée avec succès" ) );
		return "redirect:/unite/list";

	}

	// buildPageForm()

	private String buildPageForm( Unite item, Model model ) {
		model.addAttribute( "item", item );
		return "unite/form.html";
	}

}
