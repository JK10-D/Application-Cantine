package cantine.repository;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.jdbc.repository.query.Query;
import org.springframework.data.repository.ListCrudRepository;
import org.springframework.data.repository.ListPagingAndSortingRepository;

import cantine.domain.Menu;

public interface MenuRepository extends ListCrudRepository<Menu, Long>, ListPagingAndSortingRepository<Menu, Long> {

	@Query( "SELECT * FROM menu ORDER BY date_repas" )
	List<Menu> findAll();

	long countByDateRepasLessThan( LocalDate date );

	@Query( "SELECT m.* FROM menu_plat mp JOIN menu m ON mp.id_menu = m.id_menu WHERE mp.id_plat = :idPlat  ORDER BY m.date_repas" )
	Iterable<Menu> findByIdPlat( Long idPlat );

	@Query( "SELECT COUNT(*) FROM menu_plat WHERE id_plat = :idPlat" )
	long countByIdPlat( Long idPlat );

}
