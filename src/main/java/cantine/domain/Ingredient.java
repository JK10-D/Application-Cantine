package cantine.domain;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import org.springframework.data.annotation.Id;
import org.springframework.data.annotation.Transient;

import cantine.repository.PlatIngredientRepository;
import cantine.repository.PlatRepository;
import cantine.repository.TypePlatRepository;
import cantine.repository.UniteRepository;
import lombok.Data;
import lombok.EqualsAndHashCode;


@Data
@EqualsAndHashCode( of="idIngredient" )
public class Ingredient {
	
	//-------
	// Champs
	//-------

	@Id
	private Long		idIngredient;
	private String		nom;
	private float		quantiteStock;
	private BigDecimal	prixUnitaire;
	private boolean		perissable;
	private char		stockage;
	private Long		idUnite;
	@Transient
	private Unite		unite;
	
	@Transient
	private List<PlatIngredient>	platIngredients = new ArrayList<>();

	//-------
	// Actions
	//-------
	
	public void setUnite( UniteRepository uniteRepository ) {
		unite = uniteRepository.findById( idUnite ).get() ;
	}
	
	public void setPlatIngredients( PlatIngredientRepository platIngredientRepository ) {
		platIngredients = platIngredientRepository.findByIdIngredient( idIngredient );
	}
	
	public void updatePlatIngredients( PlatRepository platRepository, TypePlatRepository typePlatRepository  ) {
		for( var pi : platIngredients ) {
			pi.setPlat( platRepository );
			if( typePlatRepository != null ) {
				pi.getPlat().setTypePlat( typePlatRepository );
			}
		}
	}

}
