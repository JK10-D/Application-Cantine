package cantine.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jdbc.repository.query.Query;
import org.springframework.data.repository.ListCrudRepository;
import org.springframework.data.repository.ListPagingAndSortingRepository;

import cantine.domain.Plat;

public interface PlatRepository extends ListCrudRepository<Plat, Long>, ListPagingAndSortingRepository<Plat, Long> {

	@Query( "SELECT COUNT(*) FROM plat WHERE id_type_plat  = :idTypePlat" )
	long compterPourIdTypePlat( Long idTypePlat );

	@Query( "SELECT * FROM plat WHERE id_type_plat  = :idTypePlat ORDER By nom" )
	Iterable<Plat> findByIdTypePlat( Long idTypePlat );

	Page<Plat> findByNomContainingIgnoreCase( String search, Pageable pageable );

	@Query( "SELECT COUNT(*)=0 FROM plat WHERE nom = :nom AND id_plat <> COALESCE(:id, 0)" )
	boolean verifierUniciteNom( String nom, Long id );

	@Query( "SELECT p.* FROM plat_ingredient pi JOIN plat p ON pi.id_plat = p.id_plat WHERE pi.id_ingredient  = :idIngredient" )
	Iterable<Plat> findByIdIngredient( Long idIngredient );

}
