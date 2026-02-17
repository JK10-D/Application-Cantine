package cantine.domain;

import org.springframework.data.annotation.Id;
import org.springframework.data.annotation.Transient;

import cantine.repository.MenuRepository;
import cantine.repository.PlatRepository;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@EqualsAndHashCode( of = { "idMenu", "idPlat" }  )
public class MenuPlat {
	
	//-------
	// Champs
	//-------
	
	private Long idMenu;
	private Long idPlat;
	@Id
	private Long pseudoId;

	@Transient
	private Menu menu;
	@Transient
	private Plat plat;
	
	//-------
	// Constructeur
	//-------
	
	public MenuPlat( Long idMenu, Long idPlat ) {
		this.idMenu = idMenu;
		this.idPlat = idPlat;
	}

	//-------
	// Actions
	//-------
	
	public void setMenu( MenuRepository menuRepository ) {
		menu = menuRepository.findById( idMenu ).get() ;
	}
	
	public void setPlat( PlatRepository platRepository ) {
		plat = platRepository.findById( idPlat ).get() ;
	}

}
