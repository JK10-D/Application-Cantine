package cantine.repository;

import java.util.List;

import org.springframework.data.jdbc.repository.query.Modifying;
import org.springframework.data.jdbc.repository.query.Query;
import org.springframework.data.repository.ListCrudRepository;

import cantine.domain.Menu;
import cantine.domain.MenuPlat;

public interface MenuPlatRepository extends ListCrudRepository<MenuPlat, Long> {

	@Query( "SELECT mp.* FROM menu_plat mp JOIN plat p ON mp.id_plat = p.id_plat JOIN type_plat tp ON p.id_type_plat = tp.id_type_plat WHERE mp.id_menu = :idMenu  ORDER BY tp.rang, p.nom" )
	List<MenuPlat> findByIdMenu( Long idMenu );

	@Query( "SELECT mp.* FROM menu_plat mp JOIN menu m ON mp.id_menu = m.id_menu WHERE mp.id_plat = :idPlat  ORDER BY m.date_repas" )
	List<MenuPlat> findByIdPlat( Long idPlat );

	@Query( "SELECT COUNT(*) > 0 FROM menu_plat WHERE id_menu = :idMenu AND id_plat = :idPlat" )
	boolean exists( Long idMenu, Long idPlat );

	@Modifying
	@Query( "DELETE FROM menu_plat WHERE id_menu = :idMenu  AND id_plat = :idPlat" )
	boolean delete( Long idMenu, Long idPlat );

	@Modifying
	@Query( "DELETE FROM menu_plat WHERE id_menu = :idMenu" )
	void deleteByIdMenu( Long idMenu );

	default void saveChildren( Menu menu ) {
		deleteByIdMenu( menu.getIdMenu() );
		for ( var mp : menu.getMenuPlats() ) {
			save( mp );
		}
	}

}
