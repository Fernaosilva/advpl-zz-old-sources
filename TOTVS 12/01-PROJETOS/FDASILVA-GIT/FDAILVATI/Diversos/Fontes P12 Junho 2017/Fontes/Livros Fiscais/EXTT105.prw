#Include "Protheus.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} ExtT105
Função responsável pela geração do registro T105 do Layout TAF 
Informações Provenientes da DIPJ

@Param cArqMerc   - Nome do Arquivo de Trabalho com as informações necessárias para geração
		dDataAte   - Data final do período de processamento

@author Rodrigo Aguilar
@since 05/09/2015
@version 1.0
/*/
//-------------------------------------------------------------------
function ExtT105( cArqMerc, dDataAte )

local	cRegistro := '' 
local  cSepar    := '|'

local	nPos	:= 0
local	nx		:= 0

local	aRegT105	:= {}

dbSelectArea( cArqMerc )
(cArqMerc)->( dbSetOrder( 2 ) )

//Busco somente as movimentações de Saída
if (cArqMerc)->( MsSeek( 'S' ) )

	while (cArqMerc)->( !Eof() ) .and. (cArqMerc)->TIPO == 'S'
	
		//Realizo a quebra do registro por CNAE
		nPos := aScan( aRegT105, {|x| x[5] == Alltrim( SM0->M0_CNAE ) } )		 
		if nPos == 0
		
       	aadd( aRegT105, { 'T105',;
       		   				dToS( dDataAte ),; 
                 				Alltrim( SM0->M0_CGC ),;  													
			   	   				(cArqMerc)->VALOR,;
								Alltrim( SM0->M0_CNAE ) } )   
		else
			aRegT105[ nPos, 4 ] += (cArqMerc)->VALOR
			
		endif
		
		(cArqMerc)->( dbSkip() )	
	enddo

	for nx := 1 to len( aRegT105 )	
		
		cRegistro  := cSepar
		cRegistro  += aRegT105[ nx, 01 ] + cSepar												// REG
		cRegistro  += aRegT105[ nx, 02 ] + cSepar												// PERIODO
		cRegistro  += aRegT105[ nx, 03 ] + cSepar   											// CNPJ_ESTAB
	 	cRegistro  += Val2Str( aRegT105[ nx,04], 19, 2 ) + cSepar							// VL_REC_ESTAB 
		cRegistro  += aRegT105[ nx, 05 ] + cSepar		   										// CNAE	

		//Função para realizar a gravação na tabela TAFST1
		ECFParseDIPJ( cRegistro )
				
	next
	
endif
			
return ( nil )
