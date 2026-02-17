package cantine.util;

import java.io.Serializable;
import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

import lombok.Data;
import lombok.NoArgsConstructor;

@SuppressWarnings( "serial" )
@Data
@NoArgsConstructor
public class PagingMenu implements Serializable {

	private int			pageNum		= -1;
	private int			pageSize	= 5;
	@DateTimeFormat( pattern = "yyyy-MM-dd" )
	private LocalDate	date		= LocalDate.now();
	private int			totalPages;

}
