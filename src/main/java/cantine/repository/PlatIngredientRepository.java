package cantine.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jdbc.repository.query.Modifying;
import org.springframework.data.jdbc.repository.query.Query;
import org.springframework.data.repository.ListCrudRepository;

import cantine.domain.Ingredient;
import cantine.domain.Plat;
import cantine.domain.PlatIngredient;

public interface PlatIngredientRepository extends ListCrudRepository<PlatIngredient, Long> {
	
	@Query( "SELECT * FROM plat_ingredient WHERE id_plat = :idPlat AND id_ingredient = :idIngredient" )
	Optional<PlatIngredient> findById( Long idPlat, Long idIngredient );

	@Query( "SELECT pi.* FROM plat_ingredient pi JOIN ingredient i ON pi.id_ingredient = i.id_ingredient WHERE id_plat = :idPlat  ORDER BY i.nom" )
	List<PlatIngredient> findByIdPlat( Long idPlat );

	@Query( "SELECT pi.* FROM plat_ingredient pi JOIN plat p ON pi.id_plat = p.id_plat WHERE id_ingredient = :idIngredient  ORDER BY p.nom" )
	List<PlatIngredient> findByIdIngredient( Long idIngredient );
	
	@Query( "SELECT COUNT(*) > 0 FROM plat_ingredient WHERE id_plat = :idPlat  AND id_ingredient = :idIngredient" )
	boolean exists( Long idPlat, Long idIngredient );
	
	@Query( "SELECT COUNT(*) FROM plat_ingredient WHERE id_ingredient = :idIngredient" )
	long countByIdIngredient( Long idIngredient );

	@Modifying
	@Query( "DELETE FROM plat_ingredient WHERE id_plat = :idPlat  AND id_ingredient = :idIngredient" )
	boolean delete( Long idPlat, Long idIngredient );
	
	@Modifying
	@Query( "DELETE FROM plat_ingredient WHERE id_ingredient = :idIngredient" )
	boolean deleteByIdIngredient( Long idIngredient );
	
	@Modifying
	@Query( "DELETE FROM plat_ingredient WHERE id_plat = :idPlat" )
	boolean deleteByIdPlat( Long idPlat );

	default void saveChildren( Plat plat ) {
		deleteByIdPlat( plat.getIdPlat() );
		for ( var pi : plat.getPlatIngredients() ) {
			save( pi );
		}
	}

	default void saveChildren( Ingredient ingredient ) {
		deleteByIdIngredient( ingredient.getIdIngredient() );
		for ( var pi : ingredient.getPlatIngredients() ) {
			save( pi );
		}
	}

	
}
