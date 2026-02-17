package cantine.repository;

import java.util.List;

import org.springframework.data.jdbc.repository.query.Query;
import org.springframework.data.repository.ListCrudRepository;

import cantine.domain.Unite;

public interface UniteRepository extends ListCrudRepository<Unite, Long> {

	@Query( "SELECT * FROM unite ORDER BY nom" )
	List<Unite> findAll();

	@Query( "SELECT COUNT(*)=0 FROM unite WHERE nom = :nom AND id_unite <> COALESCE(:id, 0)" )
	boolean verifierUniciteNom( String nom, Long id );

	@Query( "SELECT COUNT(*)=0 FROM unite WHERE abrev = :abrev AND id_unite <> COALESCE(:id, 0)" )
	boolean verifierUniciteAbrev( String abrev, Long id );

}
