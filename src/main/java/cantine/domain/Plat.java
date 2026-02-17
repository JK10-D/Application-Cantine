package cantine.domain;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import org.springframework.data.annotation.Id;
import org.springframework.data.annotation.Transient;

import cantine.repository.IngredientRepository;
import cantine.repository.MenuPlatRepository;
import cantine.repository.MenuRepository;
import cantine.repository.PlatIngredientRepository;
import cantine.repository.TypePlatRepository;
import cantine.repository.UniteRepository;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode( of = { "idPlat" } )
public class Plat {

	//-------
	// Champs
	//-------

	@Id
	private Long		idPlat;
	private String		nom;
	private int			nbPersonnes;
	private BigDecimal	cout;
	private Long		idTypePlat;
	@Transient
	private TypePlat	typePlat;

	@Transient
	private List<PlatIngredient>	platIngredients	= new ArrayList<>();
	@Transient
	private List<MenuPlat>			menuPlats	= new ArrayList<>();

	
	//-------
	// Actions
	//-------
	
	public void setTypePlat( TypePlatRepository typePlatRepository ) {
		typePlat = typePlatRepository.findById( idTypePlat ).get() ;
	}
	
	public void setPlatIngredients( PlatIngredientRepository platIngredientRepository ) {
		platIngredients = platIngredientRepository.findByIdPlat( idPlat);
	}
	
	public void updatePlatIngredients( IngredientRepository ingredientRepository, UniteRepository uniteRepository  ) {
		for( var pi : platIngredients ) {
			pi.setIngredient( ingredientRepository );
			if( uniteRepository != null ) {
				pi.getIngredient().setUnite( uniteRepository );
			}
		}
	}

	public void setMenuPlats( MenuPlatRepository menuPlatRepository) {
		menuPlats = menuPlatRepository.findByIdPlat( idPlat );
	}

	public void updateMenuPlats( MenuRepository menuRepository ) {
		for ( var item : menuPlats ) {
			item.setMenu( menuRepository );
		}
	}

}
