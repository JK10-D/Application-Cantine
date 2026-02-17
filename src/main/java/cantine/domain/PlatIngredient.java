package cantine.domain;

import org.springframework.data.annotation.Id;
import org.springframework.data.annotation.Transient;

import cantine.repository.IngredientRepository;
import cantine.repository.PlatRepository;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@EqualsAndHashCode( of = { "idPlat", "idIngredient" } )
public class PlatIngredient {
	
	//-------
	// Champs
	//-------

	private Long	idPlat;
	private Long	idIngredient;
	private float	quantite;
	@Id
	private Long	pseudoId;

	@Transient
	private Plat		plat;
	@Transient
	private Ingredient	ingredient;

	//-------
	// Constructeur
	//-------

	public PlatIngredient(  Long idPlat, Long idINgredient ) {
		this.idPlat = idPlat;
		this.idIngredient = idINgredient;
	}
	
	//-------
	// Actions
	//-------

	public void setPlat( PlatRepository platRepository ) {
		plat = platRepository.findById( idPlat ).get();
	}

	public void setIngredient( IngredientRepository ingredientRepository ) {
		ingredient = ingredientRepository.findById( idIngredient ).get();
	}

}
