package cantine.controller;

import java.util.Collections;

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

import cantine.domain.Menu;
import cantine.domain.MenuPlat;
import cantine.repository.MenuPlatRepository;
import cantine.repository.MenuRepository;
import cantine.repository.PlatRepository;
import cantine.repository.TypePlatRepository;
import cantine.util.Alert;
import cantine.util.PagingMenu;
import jakarta.annotation.security.RolesAllowed;
import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
@RequestMapping( "/menu" )
@SessionAttributes( "pagingMenu" )
public class MenuController {

	// -------
	// Composants injectés
	// -------

	private final MenuPlatRepository	menuPlatRepository;
	private final MenuRepository		menuRepository;
	private final TypePlatRepository	typePlatRepository;
	private final PlatRepository		platRepository;

	// -------
	// Attributs de session
	// -------

	@ModelAttribute
	public PagingMenu getPaging( @ModelAttribute( "pagingMenu" ) PagingMenu paging ) {
		return paging;
	}

	// =======
	// Page Liste
	// =======

	// list()

	@GetMapping( "/list" )
	public String list( PagingMenu paging, Model model ) {
		buildListContent( paging, model );
		return "menu/list.html";
	}

	// delete()

	@PostMapping( "/delete" )
	@RolesAllowed( "GESTION" )
	public String delete( Long id, PagingMenu paging, Model model ) {

		menuRepository.deleteById( id );
		model.addAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Suppression effectuée avec succès" ) );
		buildListContent( paging, model );
		return "menu/list.html :: #async_content";

	}

	// buildListContent()
	// Contenu asynchrone de la page Listee

	@PostMapping( "/list/content" )
	public String buildListContent( PagingMenu paging, Model model ) {
		var page = getPage( paging );
		for ( var item : page ) {
			item.setMenuPlats( menuPlatRepository );
			item.updateMenuPlats( platRepository, typePlatRepository );
		}
		model.addAttribute( "list", page.getContent() );
		return "menu/list.html :: #async_content";
	}

	// getPage() : pagination de la liste

	private Page<Menu> getPage( PagingMenu paging ) {
		Page<Menu> page;
		while ( true ) {
			if ( paging.getPageNum() < 0 ) {
				if ( paging.getDate() == null ) {
					paging.setPageNum( 1 );
				} else {
					var nbMenus = menuRepository.countByDateRepasLessThan( paging.getDate() );
					paging.setPageNum( 1 + (int) ( nbMenus / paging.getPageSize() ) );
				}
			}
			var pageable = PageRequest.of( paging.getPageNum() - 1, paging.getPageSize(), Sort.by( "dateRepas" ) );
			page = menuRepository.findAll( pageable );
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
	@RolesAllowed( "GESTION" )
	public String edit( Long id, Model model ) {

		Menu item;
		if ( id == null ) {
			item = new Menu();
		} else {
			item = menuRepository.findById( id ).get();
			item.setMenuPlats( menuPlatRepository );
		}
		return buildPageForm( item, model );

	}

	// save()

	@PostMapping( "/form" )
	@RolesAllowed( "GESTION" )
	public String save(
			@ModelAttribute( "item" ) Menu item,
			BindingResult result,
			Model model,
			RedirectAttributes ra ) {

		menuRepository.save( item );
		menuPlatRepository.saveChildren( item );
		ra.addFlashAttribute( "alert", new Alert( Alert.Color.SUCCESS, "Mise à jour effectuée avec succès" ) );
		return "redirect:/menu/list";

	}

	// addPlat()

	@PostMapping( "/addPlat" )
	@RolesAllowed( "GESTION" )
	public String addPlat( Menu item, Long idPlat, Model model ) {

		var mp = new MenuPlat( item.getIdMenu(), idPlat );
		if ( !item.getMenuPlats().contains( mp ) ) {
			item.getMenuPlats().add( mp );
		}
		return buildTablePlats( item, model, true );

	}

	// removePlat()

	@PostMapping( "/removePlat" )
	@RolesAllowed( "GESTION" )
	public String removePlat( Menu item, Long idPlat, Model model ) {

		var mp = new MenuPlat( item.getIdMenu(), idPlat );
		item.getMenuPlats().remove( mp );
		return buildTablePlats( item, model, false );

	}

	// buildTablePlats

	private String buildTablePlats( Menu item, Model model, boolean flagTri ) {
		item.updateMenuPlats( platRepository, typePlatRepository );
		if ( flagTri ) {
			Collections.sort( item.getMenuPlats(),
					( mp1, mp2 ) -> {
						int result = (int) ( mp1.getPlat().getTypePlat().getRang()
								- mp2.getPlat().getTypePlat().getRang() );
						if ( result == 0 ) {
							result = mp1.getPlat().getNom().compareTo( mp2.getPlat().getNom() );
						}
						return result;
					} );

		}
		model.addAttribute( "item", item );
		return "menu/form.html :: #tablePlats";
	}

	// buildSelectPlats()

	@PostMapping( "/platsDuType" )
	public String buildSelectPlats( Long idTypePlat, Model model ) {
		model.addAttribute( "plats", platRepository.findByIdTypePlat( idTypePlat ) );
		return "menu/form.html :: #selectPlats";
	}

	// buildPageForm()

	private String buildPageForm( Menu item, Model model ) {
		var	typePlats	= typePlatRepository.findAll();
		var	idTypePlat	= typePlats.iterator().next().getIdTypePlat();
		model.addAttribute( "typePlats", typePlats );
		model.addAttribute( "idTypePlat", idTypePlat );
		buildSelectPlats( idTypePlat, model );
		buildTablePlats( item, model, false );
		return "menu/form.html";
	}

}
