package cantine.repository;

import java.util.List;

import org.springframework.data.jdbc.repository.query.Query;
import org.springframework.data.repository.ListCrudRepository;

import cantine.domain.TypePlat;

public interface TypePlatRepository extends ListCrudRepository<TypePlat, Long> {

	@Query( "SELECT * FROM type_plat ORDER BY rang" )
	List<TypePlat> findAll();

	@Query( "SELECT COUNT(*)=0 FROM type_plat WHERE nom = :nom AND id_type_plat <> COALESCE(:id, 0)" )
	boolean verifierUniciteNom( String nom, Long id );
	
}
