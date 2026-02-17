package cantine.repository;

import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jdbc.repository.query.Query;
import org.springframework.data.repository.ListCrudRepository;
import org.springframework.data.repository.ListPagingAndSortingRepository;

import cantine.domain.Ingredient;

public interface IngredientRepository
		extends ListCrudRepository<Ingredient, Long>, ListPagingAndSortingRepository<Ingredient, Long> {

	@Query( "SELECT COUNT(*) FROM ingredient WHERE id_unite  = :idUnite" )
	long compterPourIdUnite( Long idUnite );

	Page<Ingredient> findByNomContainingIgnoreCase( String search, Pageable pageable );

	@Query( "SELECT COUNT(*)=0 FROM ingredient WHERE nom = :nom AND id_ingredient <> COALESCE(:id, 0)" )
	boolean verifierUniciteNom( String nom, Long id );

	@Query( "SELECT * FROM ingredient ORDER BY nom" )
	List<Ingredient> findAll();
}
