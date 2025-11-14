#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDRHCH1
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/ //Borra la tabla sx5 antes d ingresar la informacion. Sol por Conchita 12/02/15
// se agrega GPER012COL Sol por Conchita 07/04/15
//--------------------------------------------------------------------
Function UPDRHCH1( CTEXTO )

			//------------------------------------
			// Atualiza o dicionário SX5
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de tabelas sistema" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX5(@CTEXTO)

			//------------------------------------
			// Atualiza o dicionário SX9
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de relacionamentos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX9(@CTEXTO)

			//------------------------------------
			// Atualiza o dicionário SX1
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1(@CTEXTO)

			//------------------------------------
			// Atualiza os helps
			//------------------------------------
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp(@CTEXTO)
			FSAtuHlpX1(@CTEXTO)
	
Return 

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX5
Função de processamento da gravação do SX5 - Indices

@author TOTVS Protheus
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX5(CTEXTO)
Local aEstrut   := {}
Local aSX5      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamFil   := Len( SX5->X5_FILIAL )

cTexto += "Ínicio da Atualização SX5" + CRLF 

aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }

//
// Tabela 00
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'BH'																	, ; //X5_CHAVE
	'Tabela S - Tabela de Países'											, ; //X5_DESCRI
	'Tabla S - Tabla de Paises'												, ; //X5_DESCSPA
	'S Table - Countries Table'												} ) //X5_DESCENG

//
// Tabela BH
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'001'																	, ; //X5_CHAVE
	'A‡ores'																, ; //X5_DESCRI
	'Azores'																, ; //X5_DESCSPA
	'Azores'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'002'																	, ; //X5_CHAVE
	'AfeganistÆo'															, ; //X5_DESCRI
	'Afganistan'															, ; //X5_DESCSPA
	'Afghanistan'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'003'																	, ; //X5_CHAVE
	'µfrica do Sul'															, ; //X5_DESCRI
	'Sudafrica'																, ; //X5_DESCSPA
	'South Africa'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'004'																	, ; //X5_CHAVE
	'Alasca (EUA)'															, ; //X5_DESCRI
	'Alasca (EEUU)'															, ; //X5_DESCSPA
	'Alaska (USA)'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'005'																	, ; //X5_CHAVE
	'Albƒnia'																, ; //X5_DESCRI
	'Albania'																, ; //X5_DESCSPA
	'Albania'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'006'																	, ; //X5_CHAVE
	'Alemanha'																, ; //X5_DESCRI
	'Alemania'																, ; //X5_DESCSPA
	'Germany'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'007'																	, ; //X5_CHAVE
	'Andorra'																, ; //X5_DESCRI
	'Andorra'																, ; //X5_DESCSPA
	'Andorra'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'008'																	, ; //X5_CHAVE
	'Angola'																, ; //X5_DESCRI
	'Angola'																, ; //X5_DESCSPA
	'Angola'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'009'																	, ; //X5_CHAVE
	'Ant rtica 	'															, ; //X5_DESCRI
	'Antartida'																, ; //X5_DESCSPA
	'Antarctica'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'010'																	, ; //X5_CHAVE
	'Ant¡gua'																, ; //X5_DESCRI
	'Antigua'																, ; //X5_DESCSPA
	'Antigua'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'011'																	, ; //X5_CHAVE
	'Antilhas Holandesas	'													, ; //X5_DESCRI
	'Antillas Neerlandesas	'												, ; //X5_DESCSPA
	'Netherlands Antilles'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'012'																	, ; //X5_CHAVE
	'Ar bia Saudita'														, ; //X5_DESCRI
	'Arabia Saudi'															, ; //X5_DESCSPA
	'Saudi Arabia'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'013'																	, ; //X5_CHAVE
	'Arg‚lia'																, ; //X5_DESCRI
	'Argelia'																, ; //X5_DESCSPA
	'Argelia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'014'																	, ; //X5_CHAVE
	'Argentina'																, ; //X5_DESCRI
	'Argentina'																, ; //X5_DESCSPA
	'Argentina'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'015'																	, ; //X5_CHAVE
	'Armˆnia'																, ; //X5_DESCRI
	'Armenia'																, ; //X5_DESCSPA
	'Armenia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'016'																	, ; //X5_CHAVE
	'Austr lia'																, ; //X5_DESCRI
	'Australia'																, ; //X5_DESCSPA
	'Australia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'017'																	, ; //X5_CHAVE
	'µustria'																, ; //X5_DESCRI
	'Austria'																, ; //X5_DESCSPA
	'Austria'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'018'																	, ; //X5_CHAVE
	'AzerbaijÆo'															, ; //X5_DESCRI
	'Azerbaiyan'															, ; //X5_DESCSPA
	'Azerbaijan'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'019'																	, ; //X5_CHAVE
	'Bahamas'																, ; //X5_DESCRI
	'Bahamas'																, ; //X5_DESCSPA
	'Bahamas'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'020'																	, ; //X5_CHAVE
	'Bahrein (Bareine)'														, ; //X5_DESCRI
	'Bahrein'																, ; //X5_DESCSPA
	'Bahrain'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'021'																	, ; //X5_CHAVE
	'Bangladesh 		'															, ; //X5_DESCRI
	'Bangladesh 		'															, ; //X5_DESCSPA
	'Bangladesh 		'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'022'																	, ; //X5_CHAVE
	'Barbados 		'															, ; //X5_DESCRI
	'Barbados 		'															, ; //X5_DESCSPA
	'Barbados 		'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'023'																	, ; //X5_CHAVE
	'Bashkortostan 	'														, ; //X5_DESCRI
	'Bashkortostan 	'														, ; //X5_DESCSPA
	'Bashkortostan 	'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'024'																	, ; //X5_CHAVE
	'Belarus 		'															, ; //X5_DESCRI
	'Bielorrusia'															, ; //X5_DESCSPA
	'Belarus 		'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'025'																	, ; //X5_CHAVE
	'B‚lgica 		'															, ; //X5_DESCRI
	'Belgica 		'															, ; //X5_DESCSPA
	'Belgium 		'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'026'																	, ; //X5_CHAVE
	'Belize 		'																, ; //X5_DESCRI
	'Belice 		'																, ; //X5_DESCSPA
	'Belize 		'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'027'																	, ; //X5_CHAVE
	'Benin 		'																, ; //X5_DESCRI
	'Benin 		'																, ; //X5_DESCSPA
	'Benin 		'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'028'																	, ; //X5_CHAVE
	'Bermudas 		'															, ; //X5_DESCRI
	'Bermudas 		'															, ; //X5_DESCSPA
	'Bermuda 		'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'029'																	, ; //X5_CHAVE
	'Bol¡via 		'															, ; //X5_DESCRI
	'Bolivia 		'															, ; //X5_DESCSPA
	'Bolivia 		'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'030'																	, ; //X5_CHAVE
	'B¢snia-Herzegovina 	'													, ; //X5_DESCRI
	'Bosnia y Hercegovina'													, ; //X5_DESCSPA
	'Bosnia and Herzegovina'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'031'																	, ; //X5_CHAVE
	'Botswana 		'															, ; //X5_DESCRI
	'Botsuana 		'															, ; //X5_DESCSPA
	'Botswana 		'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'032'																	, ; //X5_CHAVE
	'Brasil'																, ; //X5_DESCRI
	'Brasil'																, ; //X5_DESCSPA
	'Brazil'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'033'																	, ; //X5_CHAVE
	'Brunei'																, ; //X5_DESCRI
	'Brunei'																, ; //X5_DESCSPA
	'Brunei'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'034'																	, ; //X5_CHAVE
	'Bulg ria 	'															, ; //X5_DESCRI
	'Bulgaria 	'															, ; //X5_DESCSPA
	'Bulgaria 	'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'035'																	, ; //X5_CHAVE
	'Burkina Fasso'															, ; //X5_DESCRI
	'Burkina Faso'															, ; //X5_DESCSPA
	'Burkina Faso'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'036'																	, ; //X5_CHAVE
	'Burundi'																, ; //X5_DESCRI
	'Burundi'																, ; //X5_DESCSPA
	'Burundi'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'037'																	, ; //X5_CHAVE
	'ButÆo'																	, ; //X5_DESCRI
	'Butan'																	, ; //X5_DESCSPA
	'Buthan'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'038'																	, ; //X5_CHAVE
	'Cabo Verde (Rep£blica do)'												, ; //X5_DESCRI
	'Cabo Verde (Republica de)'												, ; //X5_DESCSPA
	'Cape Verde (Republic of)'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'039'																	, ; //X5_CHAVE
	'Camaräes'																, ; //X5_DESCRI
	'Camerun'																, ; //X5_DESCSPA
	'Cameroon'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'040'																	, ; //X5_CHAVE
	'Camboja'																, ; //X5_DESCRI
	'Camboya'																, ; //X5_DESCSPA
	'Cambodia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'041'																	, ; //X5_CHAVE
	'Canad '																, ; //X5_DESCRI
	'Canada'																, ; //X5_DESCSPA
	'Canada'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'042'																	, ; //X5_CHAVE
	'Catar'																	, ; //X5_DESCRI
	'Catar'																	, ; //X5_DESCSPA
	'Qatar'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'043'																	, ; //X5_CHAVE
	'CazaquistÆo'															, ; //X5_DESCRI
	'Kazajistan'															, ; //X5_DESCSPA
	'Kasakhstan'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'044'																	, ; //X5_CHAVE
	'Chade'																	, ; //X5_DESCRI
	'Chad'																	, ; //X5_DESCSPA
	'Chad'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'045'																	, ; //X5_CHAVE
	'Chile'																	, ; //X5_DESCRI
	'Chile'																	, ; //X5_DESCSPA
	'Chile'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'046'																	, ; //X5_CHAVE
	'China'																	, ; //X5_DESCRI
	'China'																	, ; //X5_DESCSPA
	'China'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'047'																	, ; //X5_CHAVE
	'Chipre (Rep£blica de)'													, ; //X5_DESCRI
	'Chipre (Republica de)'													, ; //X5_DESCSPA
	'Cyprus'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'048'																	, ; //X5_CHAVE
	'Chuvash (Rep£blica de)'												, ; //X5_DESCRI
	'Chuvasia'																, ; //X5_DESCSPA
	'Chuvash (Republic of)'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'049'																	, ; //X5_CHAVE
	'Cingapura'																, ; //X5_DESCRI
	'Singapur'																, ; //X5_DESCSPA
	'Singapore'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'050'																	, ; //X5_CHAVE
	'Col“mbia'																, ; //X5_DESCRI
	'Colombia'																, ; //X5_DESCSPA
	'Colombia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'051'																	, ; //X5_CHAVE
	'Comoros (Rep£blica Federal Islƒmica de)'								, ; //X5_DESCRI
	'Comoras (Republica Federal Islamica de las)'							, ; //X5_DESCSPA
	'Comoros (Federal and Islamic Republic of the)'							} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'052'																	, ; //X5_CHAVE
	'Congo (Zaire)'															, ; //X5_DESCRI
	'Congo (Zaire)'															, ; //X5_DESCSPA
	'Congo (Zaire)'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'053'																	, ; //X5_CHAVE
	'Cor‚ia do Norte'														, ; //X5_DESCRI
	'Corea del Norte'														, ; //X5_DESCSPA
	'North Korea'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'054'																	, ; //X5_CHAVE
	'Cor‚ia do Sul'															, ; //X5_DESCRI
	'Corea del Sur'															, ; //X5_DESCSPA
	'South Korea'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'055'																	, ; //X5_CHAVE
	'Costa do Marfim'														, ; //X5_DESCRI
	'Costa de Marfil'														, ; //X5_DESCSPA
	'C“te D Voire'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'056'																	, ; //X5_CHAVE
	'Costa Rica'															, ; //X5_DESCRI
	'Costa Rica'															, ; //X5_DESCSPA
	'Costa Rica'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'057'																	, ; //X5_CHAVE
	'Cro cia'																, ; //X5_DESCRI
	'Croacia'																, ; //X5_DESCSPA
	'Croatia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'058'																	, ; //X5_CHAVE
	'Cuba'																	, ; //X5_DESCRI
	'Cuba'																	, ; //X5_DESCSPA
	'Cuba'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'059'																	, ; //X5_CHAVE
	'Dinamarca'																, ; //X5_DESCRI
	'Dinamarca'																, ; //X5_DESCSPA
	'Denmark'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'060'																	, ; //X5_CHAVE
	'Djibouti'																, ; //X5_DESCRI
	'Yibuti'																, ; //X5_DESCSPA
	'Djibouti'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'061'																	, ; //X5_CHAVE
	'Dom¡nica'																, ; //X5_DESCRI
	'Dominica'																, ; //X5_DESCSPA
	'Dominica'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'062'																	, ; //X5_CHAVE
	'Egito'																	, ; //X5_DESCRI
	'Egipto'																, ; //X5_DESCSPA
	'Egypt'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'063'																	, ; //X5_CHAVE
	'El Salvador'															, ; //X5_DESCRI
	'El Salvador'															, ; //X5_DESCSPA
	'El Salvador'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'064'																	, ; //X5_CHAVE
	'Emirados µrabes Unidos'												, ; //X5_DESCRI
	'Emirados Arabes Unidos'												, ; //X5_DESCSPA
	'United Arab Emirates'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'065'																	, ; //X5_CHAVE
	'Equador'																, ; //X5_DESCRI
	'Ecuador'																, ; //X5_DESCSPA
	'Ecuador'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'066'																	, ; //X5_CHAVE
	'Eriteia (Eritreia)'													, ; //X5_DESCRI
	'Eritrea'																, ; //X5_DESCSPA
	'Eritrea'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'067'																	, ; //X5_CHAVE
	'Esc¢cia (GBR)'															, ; //X5_DESCRI
	'Escocia (GBR)'															, ; //X5_DESCSPA
	'Scotland (GBR)'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'068'																	, ; //X5_CHAVE
	'Eslov quia'															, ; //X5_DESCRI
	'Eslovaquia'															, ; //X5_DESCSPA
	'Slovakia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'069'																	, ; //X5_CHAVE
	'Eslovˆnia'																, ; //X5_DESCRI
	'Eslovenia'																, ; //X5_DESCSPA
	'Slovenia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'070'																	, ; //X5_CHAVE
	'Espanha'																, ; //X5_DESCRI
	'Espana'																, ; //X5_DESCSPA
	'Spain'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'071'																	, ; //X5_CHAVE
	'Estados Unidos da Am‚rica'												, ; //X5_DESCRI
	'Estados Unidos'														, ; //X5_DESCSPA
	'United States of America'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'072'																	, ; //X5_CHAVE
	'Est“nia'																, ; //X5_DESCRI
	'Estonia'																, ; //X5_DESCSPA
	'Estonia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'073'																	, ; //X5_CHAVE
	'Eti¢pia'																, ; //X5_DESCRI
	'Etiopia'																, ; //X5_DESCSPA
	'Ethiopia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'074'																	, ; //X5_CHAVE
	'Fiji (Ilhas)'															, ; //X5_DESCRI
	'Fiji (Islas)'															, ; //X5_DESCSPA
	'Fiji (Islands)'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'075'																	, ; //X5_CHAVE
	'Filipinas'																, ; //X5_DESCRI
	'Filipinas'																, ; //X5_DESCSPA
	'Philippines'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'076'																	, ; //X5_CHAVE
	'Finlƒndia'																, ; //X5_DESCRI
	'Finlandia'																, ; //X5_DESCSPA
	'Finland'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'077'																	, ; //X5_CHAVE
	'Formosa Taiwan (China) 		'												, ; //X5_DESCRI
	'Formosa Taiwan (China) 		'												, ; //X5_DESCSPA
	'Taiwan (China) 		'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'078'																	, ; //X5_CHAVE
	'Fran‡a 				'															, ; //X5_DESCRI
	'Francia 				'															, ; //X5_DESCSPA
	'France 				'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'079'																	, ; //X5_CHAVE
	'GabÆo 				'															, ; //X5_DESCRI
	'Gabon'																	, ; //X5_DESCSPA
	'Gabon'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'080'																	, ; //X5_CHAVE
	'Gƒmbia 				'															, ; //X5_DESCRI
	'Gambia'																, ; //X5_DESCSPA
	'Gambia 				'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'081'																	, ; //X5_CHAVE
	'Gana 				'																, ; //X5_DESCRI
	'Ghana 				'															, ; //X5_DESCSPA
	'Ghana'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'082'																	, ; //X5_CHAVE
	'Ge¢rgia (Rep£blica de) 		'												, ; //X5_DESCRI
	'Georgia (Republica de) 		'												, ; //X5_DESCSPA
	'Georgia (Republic of) 		'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'083'																	, ; //X5_CHAVE
	'Gibraltar (GBR) 			'													, ; //X5_DESCRI
	'Gibraltar (GBR) 			'													, ; //X5_DESCSPA
	'Gibraltar (GBR) 			'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'084'																	, ; //X5_CHAVE
	'GrÆ-Bretanha 			'														, ; //X5_DESCRI
	'Gran Bretana'															, ; //X5_DESCSPA
	'Great Britain'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'085'																	, ; //X5_CHAVE
	'Granada 				'															, ; //X5_DESCRI
	'Granada 				'															, ; //X5_DESCSPA
	'Grenada 				'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'086'																	, ; //X5_CHAVE
	'Gr‚cia 				'															, ; //X5_DESCRI
	'Grecia 				'															, ; //X5_DESCSPA
	'Greece'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'087'																	, ; //X5_CHAVE
	'Groenlƒndia (Dinamarca) 		'											, ; //X5_DESCRI
	'Groenlandia (Dinamarca) 		'											, ; //X5_DESCSPA
	'Greenland (Denmark) 		'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'088'																	, ; //X5_CHAVE
	'Guadalupe (Fran‡a) 			'												, ; //X5_DESCRI
	'Guadalupe (Francia) 			'												, ; //X5_DESCSPA
	'Guadalupe (France) 			'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'089'																	, ; //X5_CHAVE
	'Guam (EUA) 				'														, ; //X5_DESCRI
	'Guam (EEUU) 				'														, ; //X5_DESCSPA
	'Guam (USA) 				'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'090'																	, ; //X5_CHAVE
	'Guatemala 				'														, ; //X5_DESCRI
	'Guatemala 				'														, ; //X5_DESCSPA
	'Guatemala 				'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'091'																	, ; //X5_CHAVE
	'Guernsey (GRB) 	'														, ; //X5_DESCRI
	'Guernsey (GRB) 	'														, ; //X5_DESCSPA
	'Guernsey (GRB) 	'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'092'																	, ; //X5_CHAVE
	'Guiana'																, ; //X5_DESCRI
	'Guyana'																, ; //X5_DESCSPA
	'Guyana'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'093'																	, ; //X5_CHAVE
	'Guiana Francesa 	'														, ; //X5_DESCRI
	'Guayana Francesa'														, ; //X5_DESCSPA
	'French Guiana'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'094'																	, ; //X5_CHAVE
	'Guin‚ 				'															, ; //X5_DESCRI
	'Guinea 				'															, ; //X5_DESCSPA
	'Guinea 				'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'095'																	, ; //X5_CHAVE
	'Guin‚ Equatorial'														, ; //X5_DESCRI
	'Guinea Ecuatorial'														, ; //X5_DESCSPA
	'Equatorial Guinea'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'096'																	, ; //X5_CHAVE
	'Guin‚-Bissau'															, ; //X5_DESCRI
	'Guinea-Bissau'															, ; //X5_DESCSPA
	'Guinea-Bissau'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'097'																	, ; //X5_CHAVE
	'Guin‚-Conacri'															, ; //X5_DESCRI
	'Guinea-Conakry'														, ; //X5_DESCSPA
	'Guinea-Conakry'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'098'																	, ; //X5_CHAVE
	'Haiti'																	, ; //X5_DESCRI
	'Haiti'																	, ; //X5_DESCSPA
	'Haiti'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'099'																	, ; //X5_CHAVE
	'Honduras'																, ; //X5_DESCRI
	'Honduras'																, ; //X5_DESCSPA
	'Honduras'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'100'																	, ; //X5_CHAVE
	'Hong Kong'																, ; //X5_DESCRI
	'Hong Kong'																, ; //X5_DESCSPA
	'Hong Kong'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'101'																	, ; //X5_CHAVE
	'Hungria'																, ; //X5_DESCRI
	'Hungria'																, ; //X5_DESCSPA
	'Hungary'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'102'																	, ; //X5_CHAVE
	'Iˆmen (Rep£blica do)'													, ; //X5_DESCRI
	'Yemen (Republica de)'													, ; //X5_DESCSPA
	'Yemen (Republic of)'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'103'																	, ; //X5_CHAVE
	'Ilha Norfolk'															, ; //X5_DESCRI
	'Isla Norfolk'															, ; //X5_DESCSPA
	'Norfolk Island'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'104'																	, ; //X5_CHAVE
	'Ilhas CaimÆ'															, ; //X5_DESCRI
	'Islas Caiman'															, ; //X5_DESCSPA
	'Cayman Islands'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'105'																	, ; //X5_CHAVE
	'Ilhas Can rias'														, ; //X5_DESCRI
	'Islas Canarias'														, ; //X5_DESCSPA
	'Canary Islands'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'106'																	, ; //X5_CHAVE
	'Ilhas Cocos (Keeling)'													, ; //X5_DESCRI
	'Islas Cocos (Keeling)'													, ; //X5_DESCSPA
	'Cocos (Keeling) Islands'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'107'																	, ; //X5_CHAVE
	'Ilhas Cook'															, ; //X5_DESCRI
	'Islas Cook'															, ; //X5_DESCSPA
	'Cook Islands'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'108'																	, ; //X5_CHAVE
	'Ilhas Marshall'														, ; //X5_DESCRI
	'Islas Marshall'														, ; //X5_DESCSPA
	'Marshall Islands'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'109'																	, ; //X5_CHAVE
	'Öndia'																	, ; //X5_DESCRI
	'India'																	, ; //X5_DESCSPA
	'India'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'110'																	, ; //X5_CHAVE
	'Indon‚sia'																, ; //X5_DESCRI
	'Indonesia'																, ; //X5_DESCSPA
	'Indonesia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'111'																	, ; //X5_CHAVE
	'IrÆ'																	, ; //X5_DESCRI
	'Iran'																	, ; //X5_DESCSPA
	'Iran'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'112'																	, ; //X5_CHAVE
	'Iraque'																, ; //X5_DESCRI
	'Irak'																	, ; //X5_DESCSPA
	'Iraq'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'113'																	, ; //X5_CHAVE
	'Irlanda'																, ; //X5_DESCRI
	'Irlanda'																, ; //X5_DESCSPA
	'Ireland'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'114'																	, ; //X5_CHAVE
	'Islƒndia'																, ; //X5_DESCRI
	'Islandia'																, ; //X5_DESCSPA
	'Iceland'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'115'																	, ; //X5_CHAVE
	'Israel'																, ; //X5_DESCRI
	'Israel'																, ; //X5_DESCSPA
	'Israel'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'116'																	, ; //X5_CHAVE
	'It lia'																, ; //X5_DESCRI
	'Italia'																, ; //X5_DESCSPA
	'Italy'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'117'																	, ; //X5_CHAVE
	'Iugosl via'															, ; //X5_DESCRI
	'Yugoslavia'															, ; //X5_DESCSPA
	'Yugoslavia'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'118'																	, ; //X5_CHAVE
	'Jamaica'																, ; //X5_DESCRI
	'Jamaica'																, ; //X5_DESCSPA
	'Jamaica'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'119'																	, ; //X5_CHAVE
	'JapÆo'																	, ; //X5_DESCRI
	'Japon'																	, ; //X5_DESCSPA
	'Japan'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'120'																	, ; //X5_CHAVE
	'Jordƒnia'																, ; //X5_DESCRI
	'Jordania'																, ; //X5_DESCSPA
	'Jordan'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'121'																	, ; //X5_CHAVE
	'Kuwait'																, ; //X5_DESCRI
	'Kuwait'																, ; //X5_DESCSPA
	'Kuwait'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'122'																	, ; //X5_CHAVE
	'Laos'																	, ; //X5_DESCRI
	'Laos'																	, ; //X5_DESCSPA
	'Laos'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'123'																	, ; //X5_CHAVE
	'Lesoto'																, ; //X5_DESCRI
	'Lesoto'																, ; //X5_DESCSPA
	'Lesotho'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'124'																	, ; //X5_CHAVE
	'Let“nia (Rep£blica da)'												, ; //X5_DESCRI
	'Letonia (Republica de)'												, ; //X5_DESCSPA
	'Latvia (Republic of)'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'125'																	, ; //X5_CHAVE
	'L¡bano'																, ; //X5_DESCRI
	'L¡bano'																, ; //X5_DESCSPA
	'Leban'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'126'																	, ; //X5_CHAVE
	'Lib‚ria'																, ; //X5_DESCRI
	'Liberia'																, ; //X5_DESCSPA
	'Liberia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'127'																	, ; //X5_CHAVE
	'L¡bia'																	, ; //X5_DESCRI
	'Libia'																	, ; //X5_DESCSPA
	'Libya'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'128'																	, ; //X5_CHAVE
	'Liechtenstein'															, ; //X5_DESCRI
	'Liechtenstein'															, ; //X5_DESCSPA
	'Liechtenstein'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'129'																	, ; //X5_CHAVE
	'Lituƒnia'																, ; //X5_DESCRI
	'Lituania'																, ; //X5_DESCSPA
	'Lithuania'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'130'																	, ; //X5_CHAVE
	'Luxemburgo'															, ; //X5_DESCRI
	'Luxemburgo'															, ; //X5_DESCSPA
	'Luxembourg'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'131'																	, ; //X5_CHAVE
	'Macau'																	, ; //X5_DESCRI
	'Macao'																	, ; //X5_DESCSPA
	'Macao'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'132'																	, ; //X5_CHAVE
	'Maced“nia'																, ; //X5_DESCRI
	'Macedonia'																, ; //X5_DESCSPA
	'Macedonia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'133'																	, ; //X5_CHAVE
	'Madagascar'															, ; //X5_DESCRI
	'Madagascar'															, ; //X5_DESCSPA
	'Madagascar'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'134'																	, ; //X5_CHAVE
	'Mal sia'																, ; //X5_DESCRI
	'Malasia'																, ; //X5_DESCSPA
	'Malaysia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'135'																	, ; //X5_CHAVE
	'Mald¡vas (Ilhas)'														, ; //X5_DESCRI
	'Maldivas (Islas)'														, ; //X5_DESCSPA
	'Maldives (Islands)'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'136'																	, ; //X5_CHAVE
	'Mali'																	, ; //X5_DESCRI
	'Mali'																	, ; //X5_DESCSPA
	'Mali'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'137'																	, ; //X5_CHAVE
	'Malta'																	, ; //X5_DESCRI
	'Malta'																	, ; //X5_DESCSPA
	'Malta'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'138'																	, ; //X5_CHAVE
	'Marrocos'																, ; //X5_DESCRI
	'Marruecos'																, ; //X5_DESCSPA
	'Morocco'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'139'																	, ; //X5_CHAVE
	'Martinica (Fran‡a)'													, ; //X5_DESCRI
	'Martinica (Francia)'													, ; //X5_DESCSPA
	'Martinique (France)'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'140'																	, ; //X5_CHAVE
	'Mauritƒnia'															, ; //X5_DESCRI
	'Mauritania'															, ; //X5_DESCSPA
	'Mauritania'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'141'																	, ; //X5_CHAVE
	'Mauritius (Maur¡cio)'													, ; //X5_DESCRI
	'Mauricio'																, ; //X5_DESCSPA
	'Mauritius'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'142'																	, ; //X5_CHAVE
	'Mayotte (Fran‡a)'														, ; //X5_DESCRI
	'Mayotte (Francia)'														, ; //X5_DESCSPA
	'Mayotte (France)'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'143'																	, ; //X5_CHAVE
	'M‚xico'																, ; //X5_DESCRI
	'Mexico'																, ; //X5_DESCSPA
	'Mexico'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'144'																	, ; //X5_CHAVE
	'Micron‚sia'															, ; //X5_DESCRI
	'Micronesia'															, ; //X5_DESCSPA
	'Micronesia'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'145'																	, ; //X5_CHAVE
	'Mo‡ambique'															, ; //X5_DESCRI
	'Mozambique'															, ; //X5_DESCSPA
	'Mozambique'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'146'																	, ; //X5_CHAVE
	'Moldavia (Rep£blica de)'												, ; //X5_DESCRI
	'Moldavia (Republica de)'												, ; //X5_DESCSPA
	'Moldavia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'147'																	, ; //X5_CHAVE
	'M“naco (Principado de)'												, ; //X5_DESCRI
	'Monaco (Principado de)'												, ; //X5_DESCSPA
	'Monaco (Principality)'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'148'																	, ; //X5_CHAVE
	'Mong¢lia'																, ; //X5_DESCRI
	'Mongolia'																, ; //X5_DESCSPA
	'Mongolia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'149'																	, ; //X5_CHAVE
	'Montserrat (GBR)'														, ; //X5_DESCRI
	'Montserrat (GBR)'														, ; //X5_DESCSPA
	'Montserrat (GBR)'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'150'																	, ; //X5_CHAVE
	'Nam¡bia'																, ; //X5_DESCRI
	'Namibia'																, ; //X5_DESCSPA
	'Namibia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'151'																	, ; //X5_CHAVE
	'Nauru'																	, ; //X5_DESCRI
	'Nauru'																	, ; //X5_DESCSPA
	'Nauru'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'152'																	, ; //X5_CHAVE
	'Nepal'																	, ; //X5_DESCRI
	'Nepal'																	, ; //X5_DESCSPA
	'Nepal'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'153'																	, ; //X5_CHAVE
	'Nevis'																	, ; //X5_DESCRI
	'Nevis'																	, ; //X5_DESCSPA
	'Nevis'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'154'																	, ; //X5_CHAVE
	'Nicar gua'																, ; //X5_DESCRI
	'Nicaragua'																, ; //X5_DESCSPA
	'Nicaragua'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'155'																	, ; //X5_CHAVE
	'N¡ger'																	, ; //X5_DESCRI
	'Niger'																	, ; //X5_DESCSPA
	'Niger'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'156'																	, ; //X5_CHAVE
	'Nig‚ria'																, ; //X5_DESCRI
	'Nigeria'																, ; //X5_DESCSPA
	'Nigeria'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'157'																	, ; //X5_CHAVE
	'Noruega'																, ; //X5_DESCRI
	'Noruega'																, ; //X5_DESCSPA
	'Norway'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'158'																	, ; //X5_CHAVE
	'Nova Caled“nia'														, ; //X5_DESCRI
	'Nueva Caledonia'														, ; //X5_DESCSPA
	'New Caledonia'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'159'																	, ; //X5_CHAVE
	'Nova Zelƒndia'															, ; //X5_DESCRI
	'Nova Zelanda'															, ; //X5_DESCSPA
	'New Zealand'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'160'																	, ; //X5_CHAVE
	'OmÆ (Muscat)'															, ; //X5_DESCRI
	'Oman (Muscat)'															, ; //X5_DESCSPA
	'Oman (Muscat)'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'161'																	, ; //X5_CHAVE
	'Pa¡ses Baixos (Holanda)'												, ; //X5_DESCRI
	'Paises Bajos (Holanda)'												, ; //X5_DESCSPA
	'Netherlands (Holland)'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'162'																	, ; //X5_CHAVE
	'Palau (Rep£blica de)'													, ; //X5_DESCRI
	'Palaos (Republica de)'													, ; //X5_DESCSPA
	'Palau (Republic of)'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'163'																	, ; //X5_CHAVE
	'Panam '																, ; //X5_DESCRI
	'Panama'																, ; //X5_DESCSPA
	'Panama'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'164'																	, ; //X5_CHAVE
	'Papua Nova Guin‚'														, ; //X5_DESCRI
	'Papua-Nueva Guinea'													, ; //X5_DESCSPA
	'Papua New Guinea'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'165'																	, ; //X5_CHAVE
	'PaquistÆo'																, ; //X5_DESCRI
	'Pakistan'																, ; //X5_DESCSPA
	'Pakistan'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'166'																	, ; //X5_CHAVE
	'Paraguai'																, ; //X5_DESCRI
	'Paraguay'																, ; //X5_DESCSPA
	'Paraguayi'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'167'																	, ; //X5_CHAVE
	'Peru'																	, ; //X5_DESCRI
	'Peru'																	, ; //X5_DESCSPA
	'Peru'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'168'																	, ; //X5_CHAVE
	'Polin‚sia Francesa'													, ; //X5_DESCRI
	'Polinesia Francesa'													, ; //X5_DESCSPA
	'French Polynesia'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'169'																	, ; //X5_CHAVE
	'Pol“nia'																, ; //X5_DESCRI
	'Polonia'																, ; //X5_DESCSPA
	'Poland'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'170'																	, ; //X5_CHAVE
	'Porto Rico (EUA)'														, ; //X5_DESCRI
	'Puerto Rico (EEUU)'													, ; //X5_DESCSPA
	'Puerto Rico (USA)'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'171'																	, ; //X5_CHAVE
	'Portugal'																, ; //X5_DESCRI
	'Portugal'																, ; //X5_DESCSPA
	'Portugal'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'172'																	, ; //X5_CHAVE
	'Qatar (Doha)'															, ; //X5_DESCRI
	'Qatar (Doha)'															, ; //X5_DESCSPA
	'Qatar (Doha)'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'173'																	, ; //X5_CHAVE
	'Quˆnia'																, ; //X5_DESCRI
	'Kenia'																	, ; //X5_DESCSPA
	'Kenya'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'174'																	, ; //X5_CHAVE
	'Rep£blica Centro Africana'												, ; //X5_DESCRI
	'Republica Centroafricana'												, ; //X5_DESCSPA
	'Central African Republic'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'175'																	, ; //X5_CHAVE
	'Rep£blica Dominicana'													, ; //X5_DESCRI
	'Republica Dominicana'													, ; //X5_DESCSPA
	'Dominican Republic'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'176'																	, ; //X5_CHAVE
	'Rep£blica Tcheca'														, ; //X5_DESCRI
	'Republica Checa'														, ; //X5_DESCSPA
	'Czech Republic'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'177'																	, ; //X5_CHAVE
	'Romˆnia'																, ; //X5_DESCRI
	'Rumania'																, ; //X5_DESCSPA
	'Romania'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'178'																	, ; //X5_CHAVE
	'Ruanda'																, ; //X5_DESCRI
	'Ruanda'																, ; //X5_DESCSPA
	'Rwanda'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'179'																	, ; //X5_CHAVE
	'R£ssia'																, ; //X5_DESCRI
	'Rusia'																	, ; //X5_DESCSPA
	'Russia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'180'																	, ; //X5_CHAVE
	'Saara Ocidental'														, ; //X5_DESCRI
	'Sahara Occidental'														, ; //X5_DESCSPA
	'Western Sahara'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'181'																	, ; //X5_CHAVE
	'Samoa Americana (EUA.)'												, ; //X5_DESCRI
	'Samoa Americana (EEUU)'												, ; //X5_DESCSPA
	'American Samoa (USA)'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'182'																	, ; //X5_CHAVE
	'Samoa Ocidental'														, ; //X5_DESCRI
	'Samoa Occidental'														, ; //X5_DESCSPA
	'Western Samoa'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'183'																	, ; //X5_CHAVE
	'San Marino'															, ; //X5_DESCRI
	'San Marino'															, ; //X5_DESCSPA
	'San Marino'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'184'																	, ; //X5_CHAVE
	'Santa L£cia'															, ; //X5_DESCRI
	'Santa Lucia'															, ; //X5_DESCSPA
	'Saint Lucia'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'185'																	, ; //X5_CHAVE
	'Santa S‚ (Cidade do Vaticano)'											, ; //X5_DESCRI
	'Santa Sede (Ciudad de Vaticano)'										, ; //X5_DESCSPA
	'Holy See (Vatican City)'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'186'																	, ; //X5_CHAVE
	'SÆo Pedro e Miquelon (Fran‡a)'											, ; //X5_DESCRI
	'San Pedro y Miquelon (Francia)'										, ; //X5_DESCSPA
	'Saint Pierre and Michelon (France)'									} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'187'																	, ; //X5_CHAVE
	'SÆo Tom‚ e Pr¡ncipe'													, ; //X5_DESCRI
	'Santo Tome y Principe'													, ; //X5_DESCSPA
	'SÆo Tom‚ and Pr¡ncipe'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'188'																	, ; //X5_CHAVE
	'SÆo Vicente e Granadinas'												, ; //X5_DESCRI
	'San Vicente y las Granadinas'											, ; //X5_DESCSPA
	'St. Vincent and the Grenadines'										} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'189'																	, ; //X5_CHAVE
	'Senegal'																, ; //X5_DESCRI
	'Senegal'																, ; //X5_DESCSPA
	'Senegal'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'190'																	, ; //X5_CHAVE
	'Serra Leoa'															, ; //X5_DESCRI
	'Sierra Leona'															, ; //X5_DESCSPA
	'Sierra Leone'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'191'																	, ; //X5_CHAVE
	'S‚rvia'																, ; //X5_DESCRI
	'Serbia'																, ; //X5_DESCSPA
	'Serbia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'192'																	, ; //X5_CHAVE
	'S¡ria'																	, ; //X5_DESCRI
	'Siria'																	, ; //X5_DESCSPA
	'Syria'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'193'																	, ; //X5_CHAVE
	'Som lia'																, ; //X5_DESCRI
	'Somalia'																, ; //X5_DESCSPA
	'Somalia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'194'																	, ; //X5_CHAVE
	'Sri Lanka (CeilÆo)'													, ; //X5_DESCRI
	'Sri Lanka (Ceilan)'													, ; //X5_DESCSPA
	'Sri Lanka (Ceylon)'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'195'																	, ; //X5_CHAVE
	'SÆo Kitts (e Nevis) Independente'										, ; //X5_DESCRI
	'San Cristobal y Nieves (Indpendiente)'									, ; //X5_DESCSPA
	'Independent St. Kitts-Nevis'											} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'196'																	, ; //X5_CHAVE
	'Santa Helena (GBR)'													, ; //X5_DESCRI
	'Santa Helena (GBR)'													, ; //X5_DESCSPA
	'Saint Helena'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'197'																	, ; //X5_CHAVE
	'Suazilƒndia'															, ; //X5_DESCRI
	'Suazilandia'															, ; //X5_DESCSPA
	'Swaziland'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'198'																	, ; //X5_CHAVE
	'SudÆo'																	, ; //X5_DESCRI
	'Sudan'																	, ; //X5_DESCSPA
	'Sudan'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'199'																	, ; //X5_CHAVE
	'Su‚cia'																, ; //X5_DESCRI
	'Suecia'																, ; //X5_DESCSPA
	'Sweden'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'200'																	, ; //X5_CHAVE
	'Su¡‡a'																	, ; //X5_DESCRI
	'Suiza'																	, ; //X5_DESCSPA
	'Switzerland'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'201'																	, ; //X5_CHAVE
	'Suriname'																, ; //X5_DESCRI
	'Surinam'																, ; //X5_DESCSPA
	'Suriname'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'202'																	, ; //X5_CHAVE
	'TadjiquistÆo (Rep£blica)'												, ; //X5_DESCRI
	'Tayikistan'															, ; //X5_DESCSPA
	'Tajikistan (Republic of)'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'203'																	, ; //X5_CHAVE
	'Tailƒndia'																, ; //X5_DESCRI
	'Tailandia'																, ; //X5_DESCSPA
	'Thailand'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'204'																	, ; //X5_CHAVE
	'Taiti (Polin‚sia Francesa)'											, ; //X5_DESCRI
	'Tahiti (Polinesia Francesa)'											, ; //X5_DESCSPA
	'Tahiti (French Polynesia)'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'205'																	, ; //X5_CHAVE
	'Tanzƒnia'																, ; //X5_DESCRI
	'Tanzania'																, ; //X5_DESCSPA
	'Tanzania'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'206'																	, ; //X5_CHAVE
	'Togo'																	, ; //X5_DESCRI
	'Togo'																	, ; //X5_DESCSPA
	'Togo'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'207'																	, ; //X5_CHAVE
	'Tokelau (Ilhas)'														, ; //X5_DESCRI
	'Tokelau (Islas)'														, ; //X5_DESCSPA
	'Tokelau (Islands)'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'208'																	, ; //X5_CHAVE
	'Tonga'																	, ; //X5_DESCRI
	'Tonga'																	, ; //X5_DESCSPA
	'Tonga'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'209'																	, ; //X5_CHAVE
	'Trinidad e Tobago'														, ; //X5_DESCRI
	'Trinidad y Tobago'														, ; //X5_DESCSPA
	'Trinidad and Tobago'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'210'																	, ; //X5_CHAVE
	'Tun¡sia'																, ; //X5_DESCRI
	'Tunez'																	, ; //X5_DESCSPA
	'Tunisia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'211'																	, ; //X5_CHAVE
	'TurcomenistÆo (Turcomˆnia)'											, ; //X5_DESCRI
	'Turkmeninstan'															, ; //X5_DESCSPA
	'Turkmenistan (Turcomen)'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'212'																	, ; //X5_CHAVE
	'Turquia'																, ; //X5_DESCRI
	'Turquia'																, ; //X5_DESCSPA
	'Turkey'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'213'																	, ; //X5_CHAVE
	'Tuvalu'																, ; //X5_DESCRI
	'Tuvalu'																, ; //X5_DESCSPA
	'Tuvalu'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'214'																	, ; //X5_CHAVE
	'Ucrƒnia'																, ; //X5_DESCRI
	'Ucrania'																, ; //X5_DESCSPA
	'Ukraine'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'215'																	, ; //X5_CHAVE
	'Uganda'																, ; //X5_DESCRI
	'Uganda'																, ; //X5_DESCSPA
	'Uganda'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'216'																	, ; //X5_CHAVE
	'Uruguai'																, ; //X5_DESCRI
	'Uruguay'																, ; //X5_DESCSPA
	'Uruguay'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'217'																	, ; //X5_CHAVE
	'UzbequistÆo'															, ; //X5_DESCRI
	'Uzbekistan'															, ; //X5_DESCSPA
	'Uzbekistan'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'218'																	, ; //X5_CHAVE
	'Vanuatu'																, ; //X5_DESCRI
	'Vanuatu'																, ; //X5_DESCSPA
	'Vanuatu'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'219'																	, ; //X5_CHAVE
	'Venezuela'																, ; //X5_DESCRI
	'Venezuela'																, ; //X5_DESCSPA
	'Venezuela'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'220'																	, ; //X5_CHAVE
	'VietnÆ'																, ; //X5_DESCRI
	'Vietnam'																, ; //X5_DESCSPA
	'Vietnam'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'221'																	, ; //X5_CHAVE
	'Zaire'																	, ; //X5_DESCRI
	'Zaire'																	, ; //X5_DESCSPA
	'Zaire'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'222'																	, ; //X5_CHAVE
	'Zƒmbia'																, ; //X5_DESCRI
	'Zambia'																, ; //X5_DESCSPA
	'Zambia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'223'																	, ; //X5_CHAVE
	'Zanzibar e Pemba (Tanganica)'											, ; //X5_DESCRI
	'Zanzibar y Pemba (Tanganica)'											, ; //X5_DESCSPA
	'Zanzibar and Pemba (Tanganyika)'										} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'BH'																	, ; //X5_TABELA
	'224'																	, ; //X5_CHAVE
	'Zimb bue (Zimbabwe)'													, ; //X5_DESCRI
	'Zimbabue'																, ; //X5_DESCSPA
	'Zimbabwe'																} ) //X5_DESCENG


//
// Tabela 00
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'XC'																	, ; //X5_CHAVE
	'CARGA FAMILIAR'														, ; //X5_DESCRI
	'CARGA FAMILIAR'														, ; //X5_DESCSPA
	'CARGA FAMILIAR'														} ) //X5_DESCENG

//
// Tabela XC
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XC'																	, ; //X5_TABELA
	'1'																		, ; //X5_CHAVE
	'SIMPLE'																, ; //X5_DESCRI
	'SIMPLE'																, ; //X5_DESCSPA
	'SIMPLE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XC'																	, ; //X5_TABELA
	'2'																		, ; //X5_CHAVE
	'MATERNAL'																, ; //X5_DESCRI
	'MATERNAL'																, ; //X5_DESCSPA
	'MATERNAL'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XC'																	, ; //X5_TABELA
	'3'																		, ; //X5_CHAVE
	'INVALIDEZ'																, ; //X5_DESCRI
	'INVALIDEZ'																, ; //X5_DESCSPA
	'INVALIDEZ'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XC'																	, ; //X5_TABELA
	'4'																		, ; //X5_CHAVE
	'NO CARGA'																, ; //X5_DESCRI
	'NO CARGA'																, ; //X5_DESCSPA
	'NO CARGA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XC'																	, ; //X5_TABELA
	'5'																		, ; //X5_CHAVE
	'SOLO CARGAS'															, ; //X5_DESCRI
	'SOLO CARGAS'															, ; //X5_DESCSPA
	'SOLO CARGAS'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XC'																	, ; //X5_TABELA
	'6'																		, ; //X5_CHAVE
	'TODOS'																	, ; //X5_DESCRI
	'TODOS'																	, ; //X5_DESCSPA
	'TODOS'																	} ) //X5_DESCENG


aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'CZ'																	, ; //X5_CHAVE
	'Grupo ou módulo'														, ; //X5_DESCRI
	'Grupo o modulo'														, ; //X5_DESCSPA
	'Group or module'														} ) //X5_DESCENG

//
// Tabela CZ
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000001'																, ; //X5_CHAVE
	'SIGACTB'																, ; //X5_DESCRI
	'SIGACTB'																, ; //X5_DESCSPA
	'SIGACTB'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000002'																, ; //X5_CHAVE
	'SIGAFAT'																, ; //X5_DESCRI
	'SIGAFAT'																, ; //X5_DESCSPA
	'SIGAFAT'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000003'																, ; //X5_CHAVE
	'SIGACOM'																, ; //X5_DESCRI
	'SIGACOM'																, ; //X5_DESCSPA
	'SIGACOM'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000004'																, ; //X5_CHAVE
	'SIGAPCP'																, ; //X5_DESCRI
	'SIGAPCP'																, ; //X5_DESCSPA
	'SIGAPCP'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000005'																, ; //X5_CHAVE
	'SIGAGPE'																, ; //X5_DESCRI
	'SIGAGPE'																, ; //X5_DESCSPA
	'SIGAGPE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000006'																, ; //X5_CHAVE
	'SIGAEST'																, ; //X5_DESCRI
	'SIGAEST'																, ; //X5_DESCSPA
	'SIGAEST'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000007'																, ; //X5_CHAVE
	'SIGAFIN'																, ; //X5_DESCRI
	'SIGAFIN'																, ; //X5_DESCSPA
	'SIGAFIN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000008'																, ; //X5_CHAVE
	'SIGAATF'																, ; //X5_DESCRI
	'SIGAATF'																, ; //X5_DESCSPA
	'SIGAATF'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000009'																, ; //X5_CHAVE
	'SIGAFIS'																, ; //X5_DESCRI
	'SIGAFIS'																, ; //X5_DESCSPA
	'SIGAFIS'																} ) //X5_DESCENG

//
// Tabela 00
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'12'																	, ; //X5_CHAVE
	'UNIDADE FEDERATIVA'													, ; //X5_DESCRI
	'REGION'																, ; //X5_DESCSPA
	'STATE'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'O0'																	, ; //X5_CHAVE
	'Colunas do Livro de Remuneracoes'										, ; //X5_DESCRI
	'Columnas del Libro de Remuneraciones'									, ; //X5_DESCSPA
	'Wages Book Columns'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'VV'																	, ; //X5_CHAVE
	'CONCEPTOS INE'														, ; //X5_DESCRI
	'CONCEPTOS INE'														, ; //X5_DESCSPA
	'CONCEPTOS INE'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'VW'																	, ; //X5_CHAVE
	'GRUPOS OCUPACIONALES INE'											, ; //X5_DESCRI
	'GRUPOS OCUPACIONALES INE'											, ; //X5_DESCSPA
	'GRUPOS OCUPACIONALES INE'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'XA'																	, ; //X5_CHAVE
	'CIUDADES'																, ; //X5_DESCRI
	'CIUDADES'																, ; //X5_DESCSPA
	'CIUDADES'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'XB'																	, ; //X5_CHAVE
	'PROVINCIAS'																, ; //X5_DESCRI
	'PROVINCIAS'															, ; //X5_DESCSPA
	'PROVINCIAS'																} ) //X5_DESCENG

//
// Tabela 12
//          
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'00'																	, ; //X5_CHAVE
	'ARICA Y PARINACOTA'																, ; //X5_DESCRI
	'ARICA Y PARINACOTA'																, ; //X5_DESCSPA
	'ARICA Y PARINACOTA'																} ) //X5_DESCENG
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'01'																	, ; //X5_CHAVE
	'TARAPACA'																, ; //X5_DESCRI
	'TARAPACA'																, ; //X5_DESCSPA
	'TARAPACA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'02'																	, ; //X5_CHAVE
	'ANTOFAGASTA'															, ; //X5_DESCRI
	'ANTOFAGASTA'															, ; //X5_DESCSPA
	'ANTOFAGASTA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'03'																	, ; //X5_CHAVE
	'ATACAMA'																, ; //X5_DESCRI
	'ATACAMA'																, ; //X5_DESCSPA
	'ATACAMA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'04'																	, ; //X5_CHAVE
	'COQUIMBO'																, ; //X5_DESCRI
	'COQUIMBO'																, ; //X5_DESCSPA
	'COQUIMBO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'05'																	, ; //X5_CHAVE
	'VALPARAISO'															, ; //X5_DESCRI
	'VALPARAISO'															, ; //X5_DESCSPA
	'VALPARAISO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'06'																	, ; //X5_CHAVE
	'DEL LIBERTADOR GRAL. BDO. O HIGGINS'									, ; //X5_DESCRI
	'DEL LIBERTADOR GRAL. BDO. O HIGGINS'									, ; //X5_DESCSPA
	'DEL LIBERTADOR GRAL. BDO. O HIGGINS'									} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'07'																	, ; //X5_CHAVE
	'DEL MAULE'																, ; //X5_DESCRI
	'DEL MAULE'																, ; //X5_DESCSPA
	'DEL MAULE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'08'																	, ; //X5_CHAVE
	'DEL BIOBIO'															, ; //X5_DESCRI
	'DEL BIOBIO'															, ; //X5_DESCSPA
	'DEL BIOBIO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'09'																	, ; //X5_CHAVE
	'LA ARAUCANIA'															, ; //X5_DESCRI
	'LA ARAUCANIA'															, ; //X5_DESCSPA
	'LA ARAUCANIA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'10'																	, ; //X5_CHAVE
	'LOS LAGOS'																, ; //X5_DESCRI
	'LOS LAGOS'																, ; //X5_DESCSPA
	'LOS LAGOS'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'11'																	, ; //X5_CHAVE
	'AISEN DELGRAL.C.I. DEL CAMPO'											, ; //X5_DESCRI
	'AISEN DEL GRAL. C.I. DEL CAMPO'										, ; //X5_DESCSPA
	'AISEN DELGRAL.C.I. DEL CAMPO'											} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'12'																	, ; //X5_CHAVE
	'MAGALLANES Y DE LA ANTARTICA CHILENA'									, ; //X5_DESCRI
	'MAGALLANES Y DE LA ANTARTICA CHILENA'									, ; //X5_DESCSPA
	'MAGALLANES Y DE LA ANTARTICA CHILENA'									} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'13'																	, ; //X5_CHAVE
	'METROPOLITANA DE SANTIAGO'												, ; //X5_DESCRI
	'METROPOLITANA DE SANTIAGO'												, ; //X5_DESCSPA
	'METROPOLITANA DE SANTIAGO'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'EX'																	, ; //X5_CHAVE
	'Estrangeiro'															, ; //X5_DESCRI
	'Extranjero'															, ; //X5_DESCSPA
	'Foreigner'																} ) //X5_DESCENG


aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'12'																	, ; //X5_TABELA
	'14'																	, ; //X5_CHAVE
	'DE LOS RÍOS'																, ; //X5_DESCRI
	'DE LOS RÍOS'																, ; //X5_DESCSPA
	'DE LOS RÍOS'																} ) //X5_DESCENG

//
// Tabela O0
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0101'																	, ; //X5_CHAVE
	'Salario Base'															, ; //X5_DESCRI
	'Sueldo Base'															, ; //X5_DESCSPA
	'Base Salary'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0102'																	, ; //X5_CHAVE
	'BONOS FIJOS'														, ; //X5_DESCRI
	'BONOS FIJOS'															, ; //X5_DESCSPA
	'BONOS FIJOS'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0103'																	, ; //X5_CHAVE
	'AGUINALDOS'															, ; //X5_DESCRI
	'AGUINALDOS'															, ; //X5_DESCSPA
	'AGUINALDOS'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0104'																	, ; //X5_CHAVE
	'TOT IMPONIBLE'															, ; //X5_DESCRI
	'TOT IMPONIBLE'															, ; //X5_DESCSPA
	'TOT IMPONIBLE'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0105'																	, ; //X5_CHAVE
	'MOVILIZACION'																, ; //X5_DESCRI
	'MOVILIZACION'															, ; //X5_DESCSPA
	'MOVILIZACION'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0106'																	, ; //X5_CHAVE
	'INDEMNIZACIONES'															, ; //X5_DESCRI
	'INDEMNIZACIONES'															, ; //X5_DESCSPA
	'INDEMNIZACIONES'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0107'																	, ; //X5_CHAVE
	'TOT HAB NO IMPONIBLES'															, ; //X5_DESCRI
	'TOT HAB NO IMPONIBLES'															, ; //X5_DESCSPA
	'TOT HAB NO IMPONIBLES'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0108'																	, ; //X5_CHAVE
	'APV'															, ; //X5_DESCRI
	'APV'														, ; //X5_DESCSPA
	'APV'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0109'																	, ; //X5_CHAVE
	'AHORRO CTA 2'															, ; //X5_DESCRI
	'AHORRO CTA 2'															, ; //X5_DESCSPA
	'AHORRO CTA 2'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0110'																	, ; //X5_CHAVE
	'IMPTO UNICO'																, ; //X5_DESCRI
	'IMPTO UNICO'															, ; //X5_DESCSPA
	'IMPTO UNICO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0111'																	, ; //X5_CHAVE
	'RETEN JUDICIAL'															, ; //X5_DESCRI
	'RETEN JUDICIAL'															, ; //X5_DESCSPA
	'RETEN JUDICIAL'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0112'																	, ; //X5_CHAVE
	'ANTIC AGUINALDO'															, ; //X5_DESCRI
	'ANTIC AGUINALDO'															, ; //X5_DESCSPA
	'ANTIC AGUINALDO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0113'																	, ; //X5_CHAVE
	'TOT OTRS DESCTOS'															, ; //X5_DESCRI
	'TOT OTRS DESCTOS'														, ; //X5_DESCSPA
	'TOT OTRS DESCTOS'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0201'																	, ; //X5_CHAVE
	'GRATIFIC LEGAL'																, ; //X5_DESCRI
	'GRATIFIC LEGAL'																, ; //X5_DESCSPA
	'GRATIFIC LEGAL'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0202'																	, ; //X5_CHAVE
	'BONOS VARIABLES'															, ; //X5_DESCRI
	'BONOS VARIABLES'															, ; //X5_DESCSPA
	'BONOS VARIABLES'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0203'																	, ; //X5_CHAVE
	'VARIAB VACACIONES'														, ; //X5_DESCRI
	'VARIAB VACACIONES'															, ; //X5_DESCSPA
	'VARIAB VACACIONES'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0204'																	, ; //X5_CHAVE
	'ASIG FAMILIAR'															, ; //X5_DESCRI
	'ASIG FAMILIAR'															, ; //X5_DESCSPA
	'ASIG FAMILIAR'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0205'																	, ; //X5_CHAVE
	'OTRS NO IMPONIBLES'															, ; //X5_DESCRI
	'OTRS NO IMPONIBLES'															, ; //X5_DESCSPA
	'OTRS NO IMPONIBLES'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0206'																	, ; //X5_CHAVE
	'DESAHUCIO'															, ; //X5_DESCRI
	'DESAHUCIO'															, ; //X5_DESCSPA
	'DESAHUCIO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0207'																	, ; //X5_CHAVE
	'TOTAL HABERES'																, ; //X5_DESCRI
	'TOTAL HABERES'															, ; //X5_DESCSPA
	'TOTAL HABERES'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0208'																	, ; //X5_CHAVE
	'SALUD 7%'														, ; //X5_DESCRI
	'SALUD 7%'															, ; //X5_DESCSPA
	'SALUD 7%'														} ) //X5_DESCENG


aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0209'																	, ; //X5_CHAVE
	'SEGURO CESANTIA'															, ; //X5_DESCRI
	'SEGURO CESANTIA'															, ; //X5_DESCSPA
	'SEGURO CESANTIA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0210'																	, ; //X5_CHAVE
	'TOT DESCTOS LEGALES'															, ; //X5_DESCRI
	'TOT DESCTOS LEGALES'															, ; //X5_DESCSPA
	'TOT DESCTOS LEGALES'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0211'																	, ; //X5_CHAVE
	'DESCTOS CCAF'															, ; //X5_DESCRI
	'DESCTOS CCAF'															, ; //X5_DESCSPA
	'DESCTOS CCAF'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0212'																	, ; //X5_CHAVE
	'OTROS DESCTOS'																, ; //X5_DESCRI
	'OTROS DESCTOS'															, ; //X5_DESCSPA
	'OTROS DESCTOS'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0213'																	, ; //X5_CHAVE
	'TOTAL DESCTOS'														, ; //X5_DESCRI
	'TOTAL DESCTOS'															, ; //X5_DESCSPA
	'TOTAL DESCTOS'														} ) //X5_DESCENG




aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0301'																	, ; //X5_CHAVE
	'HORAS EXTRAS'														, ; //X5_DESCRI
	'HORAS EXTRAS'														, ; //X5_DESCSPA
	'HORAS EXTRAS'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0302'																	, ; //X5_CHAVE
	'SEMANA CORRIDA'															, ; //X5_DESCRI
	'SEMANA CORRIDA'															, ; //X5_DESCSPA
	'SEMANA CORRIDA'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0303'																	, ; //X5_CHAVE
	'SEM CORR VACACIONES'																, ; //X5_DESCRI
	'SEM CORR VACACIONES'																, ; //X5_DESCSPA
	'SEM CORR VACACIONES'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0304'																	, ; //X5_CHAVE
	'COLACION'															, ; //X5_DESCRI
	'COLACION'															, ; //X5_DESCSPA
	'COLACION'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0305'																	, ; //X5_CHAVE
	'DEPOSITO CONVENIDO'															, ; //X5_DESCRI
	'DEPOSITO CONVENIDO'															, ; //X5_DESCSPA
	'DEPOSITO CONVENIDO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0306'																	, ; //X5_CHAVE
	'VACACIONES FINIQUITO'														, ; //X5_DESCRI
	'VACACIONES FINIQUITO'															, ; //X5_DESCSPA
	'VACACIONES FINIQUITO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0307'																	, ; //X5_CHAVE
	'PREVISION'															, ; //X5_DESCRI
	'PREVISION'															, ; //X5_DESCSPA
	'PREVISION'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0308'																	, ; //X5_CHAVE
	'SALUD ADICIONAL'														, ; //X5_DESCRI
	'SALUD ADICIONAL'														, ; //X5_DESCSPA
	'SALUD ADICIONAL'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0309'																	, ; //X5_CHAVE
	'TOTAL TRIBUTABLE'														, ; //X5_DESCRI
	'TOTAL TRIBUTABLE'														, ; //X5_DESCSPA
	'TOTAL TRIBUTABLE'														} ) //X5_DESCENG
	
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0310'																	, ; //X5_CHAVE
	'ANTICIPO DE SUELDO'														, ; //X5_DESCRI
	'ANTICIPO DE SUELDO'														, ; //X5_DESCSPA
	'ANTICIPO DE SUELDO'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0311'																	, ; //X5_CHAVE
	'PRÉSTAMO EMPRESA'														, ; //X5_DESCRI
	'PRÉSTAMO EMPRESA'														, ; //X5_DESCSPA
	'PRÉSTAMO EMPRESA'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0312'																	, ; //X5_CHAVE
	'DEP CONVENIDO'														, ; //X5_DESCRI
	'DEP CONVENIDO'														, ; //X5_DESCSPA
	'DEP CONVENIDO'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'O0'																	, ; //X5_TABELA
	'0313'																	, ; //X5_CHAVE
	'LIQUIDO A PAGO'														, ; //X5_DESCRI
	'LIQUIDO A PAGO'														, ; //X5_DESCSPA
	'LIQUIDO A PAGO'														} ) //X5_DESCENG


//
// Tabela VV
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'01'																	, ; //X5_CHAVE
	'Salario Base: Fixo ou por Semana Corrida'								, ; //X5_DESCRI
	'Sueldo Base : Fijo o por Semana Corrida'								, ; //X5_DESCSPA
	'Base Salary: Fixed or Consecutive Week'								} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'02'																	, ; //X5_CHAVE
	'Outros Salarios e Salarios basicos e permanentes'						, ; //X5_DESCRI
	'Otros Sueldos y Salarios basicos y permanentes'						, ; //X5_DESCSPA
	'Other Salarues and Basic and Permanent Salaries'						} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'03'																	, ; //X5_CHAVE
	'Salarios e Remuneracoes por Funcoes ocasionais'						, ; //X5_DESCRI
	'Sueldos y Salarios por Funciones ocasionales'							, ; //X5_DESCSPA
	'Salaries and Compensation by Occasional Functions'						} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'04'																	, ; //X5_CHAVE
	'Incentivos e Premios Pagos ao Trabalhador'								, ; //X5_DESCRI
	'Incentivos y Premios Pagados al Trabajador'							, ; //X5_DESCSPA
	'Incentives and Awards Paid to Worker'									} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'05'																	, ; //X5_CHAVE
	'Pagamentos combinados'													, ; //X5_DESCRI
	'Pagos por trato'														, ; //X5_DESCSPA
	'Combined Payments'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'06'																	, ; //X5_CHAVE
	'Pagamentos por Horas Extras'											, ; //X5_DESCRI
	'Pagos por Horas Extraordinarias'										, ; //X5_DESCSPA
	'Payments by Extra Hours'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'07'																	, ; //X5_CHAVE
	'Comissoes pagas por Vendas'											, ; //X5_DESCRI
	'Comisiones pagadas por Ventas'											, ; //X5_DESCSPA
	'Comissions paid by Sales'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'08'																	, ; //X5_CHAVE
	'Reembolsos de gastos do Trabalhador por causa do trabal'				, ; //X5_DESCRI
	'Reembolsos de gastos del Trabajador por causa del traba'				, ; //X5_DESCSPA
	'Reimbursement of expenses of Worker due to work'						} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'09'																	, ; //X5_CHAVE
	'Participacoes, gratificacoes e pagamentos adicionais N'				, ; //X5_DESCRI
	'Participaciones, gratificaciones y pagos adicionales NO'				, ; //X5_DESCSPA
	'Participations, gratifications and additional payments'				} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'10'																	, ; //X5_CHAVE
	'Pagamentos em especie e gastos de moradia  trabalhador'				, ; //X5_DESCRI
	'Pagos en especies y gastos de vivienda del trabajador'					, ; //X5_DESCSPA
	"Payments in cash and worker' s living expenses"							} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'11'																	, ; //X5_CHAVE
	'PAGOS DIRECTOS AL TRABAJADOR DE SERVICIO DE BIENESTAR'					, ; //X5_DESCRI
	'Pagos directos al trabajador de Servicio de Bienestar'					, ; //X5_DESCSPA
	'PAGOS DIRECTOS AL TRABAJADOR DE SERVICIO DE BIENESTAR'					} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'12'																	, ; //X5_CHAVE
	'APORTES PATRONALES POR SEGUROS OBLIGATORIOS PARA SUS TR'				, ; //X5_DESCRI
	'Aportes Patronales por Seguros obligatorios para sus tr'				, ; //X5_DESCSPA
	'APORTES PATRONALES POR SEGUROS OBLIGATORIOS PARA SUS TR'				} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'13'																	, ; //X5_CHAVE
	'GASTOS DE LOS SERV. DE BIENESTAR Y DE CAPACITACION DEL'				, ; //X5_DESCRI
	'Gastos de los Serv. de bienestar y de capacitacion del'				, ; //X5_DESCSPA
	'GASTOS DE LOS SERV. DE BIENESTAR Y DE CAPACITACION DEL'				} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'14'																	, ; //X5_CHAVE
	'INDEMNIZACIONES POR TERMINO DE LA RELACION DE TRABAJO'					, ; //X5_DESCRI
	'Indemnizaciones por termino de la relacion de trabajo'					, ; //X5_DESCSPA
	'INDEMNIZACIONES POR TERMINO DE LA RELACION DE TRABAJO'					} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'15'																	, ; //X5_CHAVE
	'OTROS COSTOS DE LA MANO DE OBRA'										, ; //X5_DESCRI
	'Otros Costos de la Mano de Obra'										, ; //X5_DESCSPA
	'OTROS COSTOS DE LA MANO DE OBRA'										} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VV'																	, ; //X5_TABELA
	'16'																	, ; //X5_CHAVE
	'IMPOSICIONES PARA SALUD, FONDOS DE PENSIONES E IMPUESTO'				, ; //X5_DESCRI
	'Imposiciones para Salud, Fondos de Pensiones e Impuesto'				, ; //X5_DESCSPA
	'IMPOSICIONES PARA SALUD, FONDOS DE PENSIONES E IMPUESTO'				} ) //X5_DESCENG

//
// Tabela VW
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VW'																	, ; //X5_TABELA
	'01'																	, ; //X5_CHAVE
	'Directores y gerentes'													, ; //X5_DESCRI
	'Directores y gerentes'													, ; //X5_DESCSPA
	'DIRECTORES Y GERENTES'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VW'																	, ; //X5_TABELA
	'02'																	, ; //X5_CHAVE
	'Profesionales (incluye ejecutivo de ventas)'							, ; //X5_DESCRI
	'Profesionales (incluye ejecutivo de ventas)'							, ; //X5_DESCSPA
	'PROFESIONALES (INCLUYE EJECUTIVO DE VENTAS'							} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VW'																	, ; //X5_TABELA
	'03'																	, ; //X5_CHAVE
	'Tecnicos (incluye vendedor tecnico)'									, ; //X5_DESCRI
	'Tecnicos (incluye vendedor tecnico)'									, ; //X5_DESCSPA
	'TECNICOS (INCLUYE VENDEDOR TECNICO'									} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VW'																	, ; //X5_TABELA
	'04'																	, ; //X5_CHAVE
	'Trabajadores de apoyo administrativo'									, ; //X5_DESCRI
	'Trabajadores de apoyo administrativo'									, ; //X5_DESCSPA
	'TRABAJADORES DE APOYO ADMINISTRATIVO'									} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VW'																	, ; //X5_TABELA
	'07'																	, ; //X5_CHAVE
	'Operarios manuales y artesanos'										, ; //X5_DESCRI
	'Operarios manuales y artesanos'										, ; //X5_DESCSPA
	'OPERARIOS MANUALES Y ARTESANOS'										} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VW'																	, ; //X5_TABELA
	'08'																	, ; //X5_CHAVE
	'Operadores y montadores de instalaciones y maquinas'					, ; //X5_DESCRI
	'Operadores y montadores de instalaciones y maquinas'					, ; //X5_DESCSPA
	'OPERADORES Y MONTADORES DE INSTALACIONES Y MAQUINAS'					} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VW'																	, ; //X5_TABELA
	'09'																	, ; //X5_CHAVE
	'Trabajadores no especializados'										, ; //X5_DESCRI
	'Trabajadores no especializados'										, ; //X5_DESCSPA
	'TRABAJADORES NO ESPECIALIZADOS'										} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VW'																	, ; //X5_TABELA
	'51'																	, ; //X5_CHAVE
	'Trabajadores de servicios personales, proteccion y segu'				, ; //X5_DESCRI
	'Trabajadores de servicios personales, proteccion y segu'				, ; //X5_DESCSPA
	'TRABAJADORES DE SERVICIOS PERSONALES, PROTECCION Y SEGU'				} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'VW'																	, ; //X5_TABELA
	'52'																	, ; //X5_CHAVE
	'Vendedores, promotores y modelos'										, ; //X5_DESCRI
	'Vendedores, promotores y modelos'										, ; //X5_DESCSPA
	'Sellers, promoters and models'											} ) //X5_DESCENG

//
// Tabela XA
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'001'																	, ; //X5_CHAVE
	'CABILDO'																, ; //X5_DESCRI
	'CABILDO'																, ; //X5_DESCSPA
	'CABILDO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'002'																	, ; //X5_CHAVE
	'CABULCO'																, ; //X5_DESCRI
	'CABULCO'																, ; //X5_DESCSPA
	'CABULCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'003'																	, ; //X5_CHAVE
	'CABRERO'																, ; //X5_DESCRI
	'CABRERO'																, ; //X5_DESCSPA
	'CABRERO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'004'																	, ; //X5_CHAVE
	'CACHAGUA'																, ; //X5_DESCRI
	'CACHAGUA'																, ; //X5_DESCSPA
	'CACHAGUA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'005'																	, ; //X5_CHAVE
	'CACHIYUYO'																, ; //X5_DESCRI
	'CACHIYUYO'																, ; //X5_DESCSPA
	'CACHIYUYO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'006'																	, ; //X5_CHAVE
	'CADEUCO'																, ; //X5_DESCRI
	'CADEUCO'																, ; //X5_DESCSPA
	'CADEUCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'007'																	, ; //X5_CHAVE
	'CAHUACHI'																, ; //X5_DESCRI
	'CAHUACHI'																, ; //X5_DESCSPA
	'CAHUACHI'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'008'																	, ; //X5_CHAVE
	'CAICURA'																, ; //X5_DESCRI
	'CAICURA'																, ; //X5_DESCSPA
	'CAICURA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'009'																	, ; //X5_CHAVE
	'CALAMA'																, ; //X5_DESCRI
	'CALAMA'																, ; //X5_DESCSPA
	'CALAMA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'010'																	, ; //X5_CHAVE
	'CALBUCO'																, ; //X5_DESCRI
	'CALBUCO'																, ; //X5_DESCSPA
	'CALBUCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'011'																	, ; //X5_CHAVE
	'CALERA'																, ; //X5_DESCRI
	'CALERA'																, ; //X5_DESCSPA
	'CALERA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'012'																	, ; //X5_CHAVE
	'CALERA DE TANGO'														, ; //X5_DESCRI
	'CALERA DE TANGO'														, ; //X5_DESCSPA
	'CALERA DE TANGO'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'013'																	, ; //X5_CHAVE
	'CALETA HORCON'															, ; //X5_DESCRI
	'CALETA HORCON'															, ; //X5_DESCSPA
	'CALETA HORCON'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'014'																	, ; //X5_CHAVE
	'CALEU'																	, ; //X5_DESCRI
	'CALEU'																	, ; //X5_DESCSPA
	'CALEU'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'015'																	, ; //X5_CHAVE
	'CALLE-CALLE'															, ; //X5_DESCRI
	'CALLE-CALLE'															, ; //X5_DESCSPA
	'CALLE-CALLE'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'016'																	, ; //X5_CHAVE
	'CANCURA'																, ; //X5_DESCRI
	'CANCURA'																, ; //X5_DESCSPA
	'CANCURA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'017'																	, ; //X5_CHAVE
	'CANETE'																, ; //X5_DESCRI
	'CANETE'																, ; //X5_DESCSPA
	'CANETE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'018'																	, ; //X5_CHAVE
	'CARAHUE'																, ; //X5_DESCRI
	'CARAHUE'																, ; //X5_DESCSPA
	'CARAHUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'019'																	, ; //X5_CHAVE
	'CARTAGENA'																, ; //X5_DESCRI
	'CARTAGENA'																, ; //X5_DESCSPA
	'CARTAGENA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'020'																	, ; //X5_CHAVE
	'CASTRO'																, ; //X5_DESCRI
	'CASTRO'																, ; //X5_DESCSPA
	'CASTRO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'021'																	, ; //X5_CHAVE
	'CATEMU'																, ; //X5_DESCRI
	'CATEMU'																, ; //X5_DESCSPA
	'CATEMU'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'022'																	, ; //X5_CHAVE
	'CATAPILCO'																, ; //X5_DESCRI
	'CATAPILCO'																, ; //X5_DESCSPA
	'CATAPILCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'023'																	, ; //X5_CHAVE
	'CAUCAU'																, ; //X5_DESCRI
	'CAUCAU'																, ; //X5_DESCSPA
	'CAUCAU'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'024'																	, ; //X5_CHAVE
	'CAUQUENES'																, ; //X5_DESCRI
	'CAUQUENES'																, ; //X5_DESCSPA
	'CAUQUENES'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'025'																	, ; //X5_CHAVE
	'CHACAO'																, ; //X5_DESCRI
	'CHACAO'																, ; //X5_DESCSPA
	'CHACAO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'026'																	, ; //X5_CHAVE
	'CHAITEN'																, ; //X5_DESCRI
	'CHAITEN'																, ; //X5_DESCSPA
	'CHAITEN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'027'																	, ; //X5_CHAVE
	'CHANCO'																, ; //X5_DESCRI
	'CHANCO'																, ; //X5_DESCSPA
	'CHANCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'028'																	, ; //X5_CHAVE
	'CHANARAL'																, ; //X5_DESCRI
	'CHANARAL'																, ; //X5_DESCSPA
	'CHANARAL'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'029'																	, ; //X5_CHAVE
	'CHEPICA'																, ; //X5_DESCRI
	'CHEPICA'																, ; //X5_DESCSPA
	'CHEPICA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'030'																	, ; //X5_CHAVE
	'CHAGUAYANTE'															, ; //X5_DESCRI
	'CHAGUAYANTE'															, ; //X5_DESCSPA
	'CHAGUAYANTE'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'031'																	, ; //X5_CHAVE
	'CHILE CHICO'															, ; //X5_DESCRI
	'CHILE CHICO'															, ; //X5_DESCSPA
	'CHILE CHICO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'032'																	, ; //X5_CHAVE
	'CHILLAN'																, ; //X5_DESCRI
	'CHILLAN'																, ; //X5_DESCSPA
	'CHILLAN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'033'																	, ; //X5_CHAVE
	'CHILLAN VIEJO'															, ; //X5_DESCRI
	'CHILLAN VIEJO'															, ; //X5_DESCSPA
	'CHILLAN VIEJO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'034'																	, ; //X5_CHAVE
	'CHILOE'																, ; //X5_DESCRI
	'CHILOE'																, ; //X5_DESCSPA
	'CHILOE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'035'																	, ; //X5_CHAVE
	'CHMBARONGO'															, ; //X5_DESCRI
	'CHMBARONGO'															, ; //X5_DESCSPA
	'CHMBARONGO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'036'																	, ; //X5_CHAVE
	'CHIU-CHIU'																, ; //X5_DESCRI
	'CHIU-CHIU'																, ; //X5_DESCSPA
	'CHIU-CHIU'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'037'																	, ; //X5_CHAVE
	'CHONCHI'																, ; //X5_DESCRI
	'CHONCHI'																, ; //X5_DESCSPA
	'CHONCHI'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'038'																	, ; //X5_CHAVE
	'CHUQUICAMATA'															, ; //X5_DESCRI
	'CHUQUICAMATA'															, ; //X5_DESCSPA
	'CHUQUICAMATA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'039'																	, ; //X5_CHAVE
	'CISNES'																, ; //X5_DESCRI
	'CISNES'																, ; //X5_DESCSPA
	'CISNES'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'040'																	, ; //X5_CHAVE
	'COBIJA'																, ; //X5_DESCRI
	'COBIJA'																, ; //X5_DESCSPA
	'COBIJA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'041'																	, ; //X5_CHAVE
	'COBQUECURA'															, ; //X5_DESCRI
	'COBQUECURA'															, ; //X5_DESCSPA
	'COBQUECURA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'042'																	, ; //X5_CHAVE
	'COCHAMO'																, ; //X5_DESCRI
	'COCHAMO'																, ; //X5_DESCSPA
	'COCHAMO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'043'																	, ; //X5_CHAVE
	'COCHRANE'																, ; //X5_DESCRI
	'COCHRANE'																, ; //X5_DESCSPA
	'COCHRANE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'044'																	, ; //X5_CHAVE
	'CODEGUA'																, ; //X5_DESCRI
	'CODEGUA'																, ; //X5_DESCSPA
	'CODEGUA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'045'																	, ; //X5_CHAVE
	'COELEMU'																, ; //X5_DESCRI
	'COELEMU'																, ; //X5_DESCSPA
	'COELEMU'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'046'																	, ; //X5_CHAVE
	'COLBUN'																, ; //X5_DESCRI
	'COLBUN'																, ; //X5_DESCSPA
	'COLBUN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'047'																	, ; //X5_CHAVE
	'COLCHAGUA'																, ; //X5_DESCRI
	'COLCHAGUA'																, ; //X5_DESCSPA
	'COLCHAGUA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'048'																	, ; //X5_CHAVE
	'COLCHANE'																, ; //X5_DESCRI
	'COLCHANE'																, ; //X5_DESCSPA
	'COLCHANE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'049'																	, ; //X5_CHAVE
	'COLCURA'																, ; //X5_DESCRI
	'COLCURA'																, ; //X5_DESCSPA
	'COLCURA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'050'																	, ; //X5_CHAVE
	'COLINA'																, ; //X5_DESCRI
	'COLINA'																, ; //X5_DESCSPA
	'COLINA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'051'																	, ; //X5_CHAVE
	'COLLIGUAY'																, ; //X5_DESCRI
	'COLLIGUAY'																, ; //X5_DESCSPA
	'COLLIGUAY'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'052'																	, ; //X5_CHAVE
	'CULLIPULLI'															, ; //X5_DESCRI
	'CULLIPULLI'															, ; //X5_DESCSPA
	'CULLIPULLI'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'053'																	, ; //X5_CHAVE
	'COLTAUCO'																, ; //X5_DESCRI
	'COLTAUCO'																, ; //X5_DESCSPA
	'COLTAUCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'054'																	, ; //X5_CHAVE
	'COMBARMALA'															, ; //X5_DESCRI
	'COMBARMALA'															, ; //X5_DESCSPA
	'COMBARMALA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'055'																	, ; //X5_CHAVE
	'CONCEPCION'															, ; //X5_DESCRI
	'CONCEPCION'															, ; //X5_DESCSPA
	'CONCEPCION'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'056'																	, ; //X5_CHAVE
	'CONCON'																, ; //X5_DESCRI
	'CONCON'																, ; //X5_DESCSPA
	'CONCON'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'057'																	, ; //X5_CHAVE
	'CONSTITUCION'															, ; //X5_DESCRI
	'CONSTITUCION'															, ; //X5_DESCSPA
	'CONSTITUCION'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'058'																	, ; //X5_CHAVE
	'CONTULMO'																, ; //X5_DESCRI
	'CONTULMO'																, ; //X5_DESCSPA
	'CONTULMO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'059'																	, ; //X5_CHAVE
	'COÑARIPE'																, ; //X5_DESCRI
	'COÑARIPE'																, ; //X5_DESCSPA
	'COÑARIPE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'060'																	, ; //X5_CHAVE
	'COPIAPO'																, ; //X5_DESCRI
	'COPIAPO'																, ; //X5_DESCSPA
	'COPIAPO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'061'																	, ; //X5_CHAVE
	'COPIHUE'																, ; //X5_DESCRI
	'COPIHUE'																, ; //X5_DESCSPA
	'COPIHUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'062'																	, ; //X5_CHAVE
	'COQUIMBO'																, ; //X5_DESCRI
	'COQUIMBO'																, ; //X5_DESCSPA
	'COQUIMBO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'063'																	, ; //X5_CHAVE
	'CORONEL'																, ; //X5_DESCRI
	'CORONEL'																, ; //X5_DESCSPA
	'CORONEL'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'064'																	, ; //X5_CHAVE
	'CORRAL'																, ; //X5_DESCRI
	'CORRAL'																, ; //X5_DESCSPA
	'CORRAL'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'065'																	, ; //X5_CHAVE
	'COYHAIQUE'																, ; //X5_DESCRI
	'COYHAIQUE'																, ; //X5_DESCSPA
	'COYHAIQUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'066'																	, ; //X5_CHAVE
	'CUMPEO'																, ; //X5_DESCRI
	'CUMPEO'																, ; //X5_DESCSPA
	'CUMPEO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'067'																	, ; //X5_CHAVE
	'CUNCO'																	, ; //X5_DESCRI
	'CUNCO'																	, ; //X5_DESCSPA
	'CUNCO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'068'																	, ; //X5_CHAVE
	'CURACAUTIN'															, ; //X5_DESCRI
	'CURACAUTIN'															, ; //X5_DESCSPA
	'CURACAUTIN'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'069'																	, ; //X5_CHAVE
	'CURACAVI'																, ; //X5_DESCRI
	'CURACAVI'																, ; //X5_DESCSPA
	'CURACAVI'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'070'																	, ; //X5_CHAVE
	'CURACO DE VELEZ'														, ; //X5_DESCRI
	'CURACO DE VELEZ'														, ; //X5_DESCSPA
	'CURACO DE VELEZ'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'071'																	, ; //X5_CHAVE
	'CURANILAHUE'															, ; //X5_DESCRI
	'CURANILAHUE'															, ; //X5_DESCSPA
	'CURANILAHUE'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'072'																	, ; //X5_CHAVE
	'CURANIPE'																, ; //X5_DESCRI
	'CURANIPE'																, ; //X5_DESCSPA
	'CURANIPE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'073'																	, ; //X5_CHAVE
	'CURARREHUE'															, ; //X5_DESCRI
	'CURARREHUE'															, ; //X5_DESCSPA
	'CURARREHUE'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'074'																	, ; //X5_CHAVE
	'CUREPTO'																, ; //X5_DESCRI
	'CUREPTO'																, ; //X5_DESCSPA
	'CUREPTO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'075'																	, ; //X5_CHAVE
	'CURICO'																, ; //X5_DESCRI
	'CURICO'																, ; //X5_DESCSPA
	'CURICO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'076'																	, ; //X5_CHAVE
	'ABTAO, CHILOE'															, ; //X5_DESCRI
	'ABTAO, CHILOE'															, ; //X5_DESCSPA
	'ABTAO, CHILOE'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'077'																	, ; //X5_CHAVE
	'ACHAO'																	, ; //X5_DESCRI
	'ACHAO'																	, ; //X5_DESCSPA
	'ACHAO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'078'																	, ; //X5_CHAVE
	'ACULEO'																, ; //X5_DESCRI
	'ACULEO'																, ; //X5_DESCSPA
	'ACULEO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'079'																	, ; //X5_CHAVE
	'ACONCAGUA'																, ; //X5_DESCRI
	'ACONCAGUA'																, ; //X5_DESCSPA
	'ACONCAGUA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'080'																	, ; //X5_CHAVE
	'AISEN'																	, ; //X5_DESCRI
	'AISEN'																	, ; //X5_DESCSPA
	'AISEN'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'081'																	, ; //X5_CHAVE
	'ALGARROBO'																, ; //X5_DESCRI
	'ALGARROBO'																, ; //X5_DESCSPA
	'ALGARROBO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'082'																	, ; //X5_CHAVE
	'ALHUE'																	, ; //X5_DESCRI
	'ALHUE'																	, ; //X5_DESCSPA
	'ALHUE'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'083'																	, ; //X5_CHAVE
	'ALICO'																	, ; //X5_DESCRI
	'ALICO'																	, ; //X5_DESCSPA
	'ALICO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'084'																	, ; //X5_CHAVE
	'ALQUIHUE'																, ; //X5_DESCRI
	'ALQUIHUE'																, ; //X5_DESCSPA
	'ALQUIHUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'085'																	, ; //X5_CHAVE
	'ALTO DEL CARMEN'														, ; //X5_DESCRI
	'ALTO DEL CARMEN'														, ; //X5_DESCSPA
	'ALTO DEL CARMEN'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'086'																	, ; //X5_CHAVE
	'ANCUD'																	, ; //X5_DESCRI
	'ANCUD'																	, ; //X5_DESCSPA
	'ANCUD'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'087'																	, ; //X5_CHAVE
	'ANDACOLLO'																, ; //X5_DESCRI
	'ANDACOLLO'																, ; //X5_DESCSPA
	'ANDACOLLO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'088'																	, ; //X5_CHAVE
	'ANGELMO'																, ; //X5_DESCRI
	'ANGELMO'																, ; //X5_DESCSPA
	'ANGELMO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'089'																	, ; //X5_CHAVE
	'ANGOL'																	, ; //X5_DESCRI
	'ANGOL'																	, ; //X5_DESCSPA
	'ANGOL'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'090'																	, ; //X5_CHAVE
	'ANTOFAGASTA'															, ; //X5_DESCRI
	'ANTOFAGASTA'															, ; //X5_DESCSPA
	'ANTOFAGASTA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'091'																	, ; //X5_CHAVE
	'ANTUCO'																, ; //X5_DESCRI
	'ANTUCO'																, ; //X5_DESCSPA
	'ANTUCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'092'																	, ; //X5_CHAVE
	'ARAUCO'																, ; //X5_DESCRI
	'ARAUCO'																, ; //X5_DESCSPA
	'ARAUCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'093'																	, ; //X5_CHAVE
	'ARICA'																	, ; //X5_DESCRI
	'ARICA'																	, ; //X5_DESCSPA
	'ARICA'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'094'																	, ; //X5_CHAVE
	'AUCAYES'																, ; //X5_DESCRI
	'AUCAYES'																, ; //X5_DESCSPA
	'AUCAYES'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'095'																	, ; //X5_CHAVE
	'AUCO'																	, ; //X5_DESCRI
	'AUCO'																	, ; //X5_DESCSPA
	'AUCO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'096'																	, ; //X5_CHAVE
	'AYQUINA'																, ; //X5_DESCRI
	'AYQUINA'																, ; //X5_DESCSPA
	'AYQUINA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'097'																	, ; //X5_CHAVE
	'BUCHUPUREO'															, ; //X5_DESCRI
	'BUCHUPUREO'															, ; //X5_DESCSPA
	'BUCHUPUREO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'098'																	, ; //X5_CHAVE
	'BUIN'																	, ; //X5_DESCRI
	'BUIN'																	, ; //X5_DESCSPA
	'BUIN'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'099'																	, ; //X5_CHAVE
	'BULNES'																, ; //X5_DESCRI
	'BULNES'																, ; //X5_DESCSPA
	'BULNES'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'100'																	, ; //X5_CHAVE
	'DALCAHUE'																, ; //X5_DESCRI
	'DALCAHUE'																, ; //X5_DESCSPA
	'DALCAHUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'101'																	, ; //X5_CHAVE
	'DESIERTO FLORIDO'														, ; //X5_DESCRI
	'DESIERTO FLORIDO'														, ; //X5_DESCSPA
	'DESIERTO FLORIDO'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'102'																	, ; //X5_CHAVE
	'DICHATO'																, ; //X5_DESCRI
	'DICHATO'																, ; //X5_DESCSPA
	'DICHATO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'103'																	, ; //X5_CHAVE
	'DIEGO DE ALMAGRO'														, ; //X5_DESCRI
	'DIEGO DE ALMAGRO'														, ; //X5_DESCSPA
	'DIEGO DE ALMAGRO'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'104'																	, ; //X5_CHAVE
	'DUAO'																	, ; //X5_DESCRI
	'DUAO'																	, ; //X5_DESCSPA
	'DUAO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'105'																	, ; //X5_CHAVE
	'EL MONTE'																, ; //X5_DESCRI
	'EL MONTE'																, ; //X5_DESCSPA
	'EL MONTE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'106'																	, ; //X5_CHAVE
	'EL QUISCO'																, ; //X5_DESCRI
	'EL QUISCO'																, ; //X5_DESCSPA
	'EL QUISCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'107'																	, ; //X5_CHAVE
	'EL TABO'																, ; //X5_DESCRI
	'EL TABO'																, ; //X5_DESCSPA
	'EL TABO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'108'																	, ; //X5_CHAVE
	'EMPEDRADO'																, ; //X5_DESCRI
	'EMPEDRADO'																, ; //X5_DESCSPA
	'EMPEDRADO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'109'																	, ; //X5_CHAVE
	'ERCILLA'																, ; //X5_DESCRI
	'ERCILLA'																, ; //X5_DESCSPA
	'ERCILLA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'110'																	, ; //X5_CHAVE
	'FREIRE'																, ; //X5_DESCRI
	'FREIRE'																, ; //X5_DESCSPA
	'FREIRE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'111'																	, ; //X5_CHAVE
	'FREIRINA'																, ; //X5_DESCRI
	'FREIRINA'																, ; //X5_DESCSPA
	'FREIRINA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'112'																	, ; //X5_CHAVE
	'FRESIA'																, ; //X5_DESCRI
	'FRESIA'																, ; //X5_DESCSPA
	'FRESIA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'113'																	, ; //X5_CHAVE
	'FRUTILLAR'																, ; //X5_DESCRI
	'FRUTILLAR'																, ; //X5_DESCSPA
	'FRUTILLAR'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'114'																	, ; //X5_CHAVE
	'FUTALEUFU'																, ; //X5_DESCRI
	'FUTALEUFU'																, ; //X5_DESCSPA
	'FUTALEUFU'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'115'																	, ; //X5_CHAVE
	'FUTRONO'																, ; //X5_DESCRI
	'FUTRONO'																, ; //X5_DESCSPA
	'FUTRONO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'116'																	, ; //X5_CHAVE
	'GALVARINO'																, ; //X5_DESCRI
	'GALVARINO'																, ; //X5_DESCSPA
	'GALVARINO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'117'																	, ; //X5_CHAVE
	'GORBEA'																, ; //X5_DESCRI
	'GORBEA'																, ; //X5_DESCSPA
	'GORBEA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'118'																	, ; //X5_CHAVE
	'GRANEROS'																, ; //X5_DESCRI
	'GRANEROS'																, ; //X5_DESCSPA
	'GRANEROS'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'119'																	, ; //X5_CHAVE
	'GUAITECAS'																, ; //X5_DESCRI
	'GUAITECAS'																, ; //X5_DESCSPA
	'GUAITECAS'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'120'																	, ; //X5_CHAVE
	'GUARILIHUE'															, ; //X5_DESCRI
	'GUARILIHUE'															, ; //X5_DESCSPA
	'GUARILIHUE'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'121'																	, ; //X5_CHAVE
	'HIJUELAS'																, ; //X5_DESCRI
	'HIJUELAS'																, ; //X5_DESCSPA
	'HIJUELAS'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'122'																	, ; //X5_CHAVE
	'HORNOPIREN'															, ; //X5_DESCRI
	'HORNOPIREN'															, ; //X5_DESCSPA
	'HORNOPIREN'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'123'																	, ; //X5_CHAVE
	'HUALANE'																, ; //X5_DESCRI
	'HUALANE'																, ; //X5_DESCSPA
	'HUALANE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'124'																	, ; //X5_CHAVE
	'HUALQUI'																, ; //X5_DESCRI
	'HUALQUI'																, ; //X5_DESCSPA
	'HUALQUI'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'125'																	, ; //X5_CHAVE
	'HUARA'																	, ; //X5_DESCRI
	'HUARA'																	, ; //X5_DESCSPA
	'HUARA'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'126'																	, ; //X5_CHAVE
	'HUASCO'																, ; //X5_DESCRI
	'HUASCO'																, ; //X5_DESCSPA
	'HUASCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'127'																	, ; //X5_CHAVE
	'ICALMA'																, ; //X5_DESCRI
	'ICALMA'																, ; //X5_DESCSPA
	'ICALMA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'128'																	, ; //X5_CHAVE
	'ILLAPEL'																, ; //X5_DESCRI
	'ILLAPEL'																, ; //X5_DESCSPA
	'ILLAPEL'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'129'																	, ; //X5_CHAVE
	'ILOCA (iloca)'															, ; //X5_DESCRI
	'ILOCA (iloca)'															, ; //X5_DESCSPA
	'ILOCA (iloca)'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'130'																	, ; //X5_CHAVE
	'IMPERIAL'																, ; //X5_DESCRI
	'IMPERIAL'																, ; //X5_DESCSPA
	'IMPERIAL'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'131'																	, ; //X5_CHAVE
	'IQUIQUE'																, ; //X5_DESCRI
	'IQUIQUE'																, ; //X5_DESCSPA
	'IQUIQUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'132'																	, ; //X5_CHAVE
	'ISLA DE JUAN FERNANDEZ'												, ; //X5_DESCRI
	'ISLA DE JUAN FERNANDEZ'												, ; //X5_DESCSPA
	'ISLA DE JUAN FERNANDEZ'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'133'																	, ; //X5_CHAVE
	'ISLA HUAPI'															, ; //X5_DESCRI
	'ISLA HUAPI'															, ; //X5_DESCSPA
	'ISLA HUAPI'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'134'																	, ; //X5_CHAVE
	'ISLA MOCHA (English)'													, ; //X5_DESCRI
	'ISLA MOCHA (English)'													, ; //X5_DESCSPA
	'ISLA MOCHA (English)'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'135'																	, ; //X5_CHAVE
	'ISLA MAIPO'															, ; //X5_DESCRI
	'ISLA MAIPO'															, ; //X5_DESCSPA
	'ISLA MAIPO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'136'																	, ; //X5_CHAVE
	'ISLA NAVARINO'															, ; //X5_DESCRI
	'ISLA NAVARINO'															, ; //X5_DESCSPA
	'ISLA NAVARINO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'137'																	, ; //X5_CHAVE
	'ISLA NEGRA'															, ; //X5_DESCRI
	'ISLA NEGRA'															, ; //X5_DESCSPA
	'ISLA NEGRA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'138'																	, ; //X5_CHAVE
	'ISLA DE PASCUA (HANGA ROA)'											, ; //X5_DESCRI
	'ISLA DE PASCUA (HANGA ROA)'											, ; //X5_DESCSPA
	'ISLA DE PASCUA (HANGA ROA)'											} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'139'																	, ; //X5_CHAVE
	'LA CALERA'																, ; //X5_DESCRI
	'LA CALERA'																, ; //X5_DESCSPA
	'LA CALERA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'140'																	, ; //X5_CHAVE
	'LA HIGUERA'															, ; //X5_DESCRI
	'LA HIGUERA'															, ; //X5_DESCSPA
	'LA HIGUERA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'141'																	, ; //X5_CHAVE
	'LA LIGUA'																, ; //X5_DESCRI
	'LA LIGUA'																, ; //X5_DESCSPA
	'LA LIGUA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'142'																	, ; //X5_CHAVE
	'LA SERENA'																, ; //X5_DESCRI
	'LA SERENA'																, ; //X5_DESCSPA
	'LA SERENA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'143'																	, ; //X5_CHAVE
	'LA UNION'																, ; //X5_DESCRI
	'LA UNION'																, ; //X5_DESCSPA
	'LA UNION'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'144'																	, ; //X5_CHAVE
	'LAGO RANCO'															, ; //X5_DESCRI
	'LAGO RANCO'															, ; //X5_DESCSPA
	'LAGO RANCO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'145'																	, ; //X5_CHAVE
	'LAGO VERDE'															, ; //X5_DESCRI
	'LAGO VERDE'															, ; //X5_DESCSPA
	'LAGO VERDE'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'146'																	, ; //X5_CHAVE
	'LAJA'																	, ; //X5_DESCRI
	'LAJA'																	, ; //X5_DESCSPA
	'LAJA'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'147'																	, ; //X5_CHAVE
	'LAMPA'																	, ; //X5_DESCRI
	'LAMPA'																	, ; //X5_DESCSPA
	'LAMPA'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'148'																	, ; //X5_CHAVE
	'LANCO'																	, ; //X5_DESCRI
	'LANCO'																	, ; //X5_DESCSPA
	'LANCO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'149'																	, ; //X5_CHAVE
	'LAUTARO'																, ; //X5_DESCRI
	'LAUTARO'																, ; //X5_DESCSPA
	'LAUTARO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'150'																	, ; //X5_CHAVE
	'LEBU'																	, ; //X5_DESCRI
	'LEBU'																	, ; //X5_DESCSPA
	'LEBU'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'151'																	, ; //X5_CHAVE
	'LIMACHE'																, ; //X5_DESCRI
	'LIMACHE'																, ; //X5_DESCSPA
	'LIMACHE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'152'																	, ; //X5_CHAVE
	'LINARES'																, ; //X5_DESCRI
	'LINARES'																, ; //X5_DESCSPA
	'LINARES'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'153'																	, ; //X5_CHAVE
	'LINCAN RAY'															, ; //X5_DESCRI
	'LINCAN RAY'															, ; //X5_DESCSPA
	'LINCAN RAY'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'154'																	, ; //X5_CHAVE
	'LINCATEN'																, ; //X5_DESCRI
	'LINCATEN'																, ; //X5_DESCSPA
	'LINCATEN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'155'																	, ; //X5_CHAVE
	'LLANQUIHUE'															, ; //X5_DESCRI
	'LLANQUIHUE'															, ; //X5_DESCSPA
	'LLANQUIHUE'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'156'																	, ; //X5_CHAVE
	'LLAY-LLAY'																, ; //X5_DESCRI
	'LLAY-LLAY'																, ; //X5_DESCSPA
	'LLAY-LLAY'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'157'																	, ; //X5_CHAVE
	'LLICO (Lituco)'														, ; //X5_DESCRI
	'LLICO (Lituco)'														, ; //X5_DESCSPA
	'LLICO (Lituco)'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'158'																	, ; //X5_CHAVE
	'LLOLLEO'																, ; //X5_DESCRI
	'LLOLLEO'																, ; //X5_DESCSPA
	'LLOLLEO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'159'																	, ; //X5_CHAVE
	'LOLOL'																	, ; //X5_DESCRI
	'LOLOL'																	, ; //X5_DESCSPA
	'LOLOL'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'160'																	, ; //X5_CHAVE
	'LONCOCHE'																, ; //X5_DESCRI
	'LONCOCHE'																, ; //X5_DESCSPA
	'LONCOCHE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'161'																	, ; //X5_CHAVE
	'LONGAVI'																, ; //X5_DESCRI
	'LONGAVI'																, ; //X5_DESCSPA
	'LONGAVI'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'162'																	, ; //X5_CHAVE
	'LONQUIMAY'																, ; //X5_DESCRI
	'LONQUIMAY'																, ; //X5_DESCSPA
	'LONQUIMAY'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'163'																	, ; //X5_CHAVE
	'LOS ALAMOS'															, ; //X5_DESCRI
	'LOS ALAMOS'															, ; //X5_DESCSPA
	'LOS ALAMOS'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'164'																	, ; //X5_CHAVE
	'LOS ANDES'																, ; //X5_DESCRI
	'LOS ANDES'																, ; //X5_DESCSPA
	'LOS ANDES'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'165'																	, ; //X5_CHAVE
	'LOS ANGELES'															, ; //X5_DESCRI
	'LOS ANGELES'															, ; //X5_DESCSPA
	'LOS ANGELES'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'166'																	, ; //X5_CHAVE
	'LOS SAUCES'															, ; //X5_DESCRI
	'LOS SAUCES'															, ; //X5_DESCSPA
	'LOS SAUCES'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'167'																	, ; //X5_CHAVE
	'LOS VILOS'																, ; //X5_DESCRI
	'LOS VILOS'																, ; //X5_DESCSPA
	'LOS VILOS'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'168'																	, ; //X5_CHAVE
	'LOTA'																	, ; //X5_DESCRI
	'LOTA'																	, ; //X5_DESCSPA
	'LOTA'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'169'																	, ; //X5_CHAVE
	'LUMACO'																, ; //X5_DESCRI
	'LUMACO'																, ; //X5_DESCSPA
	'LUMACO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'170'																	, ; //X5_CHAVE
	'MACHALI'																, ; //X5_DESCRI
	'MACHALI'																, ; //X5_DESCSPA
	'MACHALI'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'171'																	, ; //X5_CHAVE
	'MAFIL'																	, ; //X5_DESCRI
	'MAFIL'																	, ; //X5_DESCSPA
	'MAFIL'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'172'																	, ; //X5_CHAVE
	'MALLOA'																, ; //X5_DESCRI
	'MALLOA'																, ; //X5_DESCSPA
	'MALLOA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'173'																	, ; //X5_CHAVE
	'MAMINA'																, ; //X5_DESCRI
	'MAMINA'																, ; //X5_DESCSPA
	'MAMINA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'174'																	, ; //X5_CHAVE
	'MARIQUINA'																, ; //X5_DESCRI
	'MARIQUINA'																, ; //X5_DESCSPA
	'MARIQUINA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'175'																	, ; //X5_CHAVE
	'MARIA PINTO'															, ; //X5_DESCRI
	'MARIA PINTO'															, ; //X5_DESCSPA
	'MARIA PINTO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'176'																	, ; //X5_CHAVE
	'MAULLIN'																, ; //X5_DESCRI
	'MAULLIN'																, ; //X5_DESCSPA
	'MAULLIN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'177'																	, ; //X5_CHAVE
	'MEJILLONES'															, ; //X5_DESCRI
	'MEJILLONES'															, ; //X5_DESCSPA
	'MEJILLONES'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'178'																	, ; //X5_CHAVE
	'MELIPEUCO'																, ; //X5_DESCRI
	'MELIPEUCO'																, ; //X5_DESCSPA
	'MELIPEUCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'179'																	, ; //X5_CHAVE
	'MELIPILLA'																, ; //X5_DESCRI
	'MELIPILLA'																, ; //X5_DESCSPA
	'MELIPILLA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'180'																	, ; //X5_CHAVE
	'MINCHA'																, ; //X5_DESCRI
	'MINCHA'																, ; //X5_DESCSPA
	'MINCHA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'181'																	, ; //X5_CHAVE
	'MOLINA'																, ; //X5_DESCRI
	'MOLINA'																, ; //X5_DESCSPA
	'MOLINA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'182'																	, ; //X5_CHAVE
	'MONTE PATRIA'															, ; //X5_DESCRI
	'MONTE PATRIA'															, ; //X5_DESCSPA
	'MONTE PATRIA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'183'																	, ; //X5_CHAVE
	'MULCHEN'																, ; //X5_DESCRI
	'MULCHEN'																, ; //X5_DESCSPA
	'MULCHEN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'184'																	, ; //X5_CHAVE
	'NACIMIENTO'															, ; //X5_DESCRI
	'NACIMIENTO'															, ; //X5_DESCSPA
	'NACIMIENTO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'185'																	, ; //X5_CHAVE
	'NIEBLA'																, ; //X5_DESCRI
	'NIEBLA'																, ; //X5_DESCSPA
	'NIEBLA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'186'																	, ; //X5_CHAVE
	'NINHUE'																, ; //X5_DESCRI
	'NINHUE'																, ; //X5_DESCSPA
	'NINHUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'187'																	, ; //X5_CHAVE
	'NOGALES'																, ; //X5_DESCRI
	'NOGALES'																, ; //X5_DESCSPA
	'NOGALES'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'188'																	, ; //X5_CHAVE
	'NUEVA IMPERIAL'														, ; //X5_DESCRI
	'NUEVA IMPERIAL'														, ; //X5_DESCSPA
	'NUEVA IMPERIAL'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'189'																	, ; //X5_CHAVE
	'OHIGGINS'																, ; //X5_DESCRI
	'OHIGGINS'																, ; //X5_DESCSPA
	'OHIGGINS'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'190'																	, ; //X5_CHAVE
	'OLMUE'																	, ; //X5_DESCRI
	'OLMUE'																	, ; //X5_DESCSPA
	'OLMUE'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'191'																	, ; //X5_CHAVE
	'OSORNO'																, ; //X5_DESCRI
	'OSORNO'																, ; //X5_DESCSPA
	'OSORNO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'192'																	, ; //X5_CHAVE
	'OVALLE'																, ; //X5_DESCRI
	'OVALLE'																, ; //X5_DESCSPA
	'OVALLE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'193'																	, ; //X5_CHAVE
	'PAIHUANO'																, ; //X5_DESCRI
	'PAIHUANO'																, ; //X5_DESCSPA
	'PAIHUANO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'194'																	, ; //X5_CHAVE
	'PADRE LAS CASAS'														, ; //X5_DESCRI
	'PADRE LAS CASAS'														, ; //X5_DESCSPA
	'PADRE LAS CASAS'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'195'																	, ; //X5_CHAVE
	'PAILLACO'																, ; //X5_DESCRI
	'PAILLACO'																, ; //X5_DESCSPA
	'PAILLACO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'196'																	, ; //X5_CHAVE
	'PAINE'																	, ; //X5_DESCRI
	'PAINE'																	, ; //X5_DESCSPA
	'PAINE'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'197'																	, ; //X5_CHAVE
	'PALENA'																, ; //X5_DESCRI
	'PALENA'																, ; //X5_DESCSPA
	'PALENA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'198'																	, ; //X5_CHAVE
	'PANGUIPULLI'															, ; //X5_DESCRI
	'PANGUIPULLI'															, ; //X5_DESCSPA
	'PANGUIPULLI'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'199'																	, ; //X5_CHAVE
	'PAPUDO'																, ; //X5_DESCRI
	'PAPUDO'																, ; //X5_DESCSPA
	'PAPUDO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'200'																	, ; //X5_CHAVE
	'PELARCO'																, ; //X5_DESCRI
	'PELARCO'																, ; //X5_DESCSPA
	'PELARCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'201'																	, ; //X5_CHAVE
	'PELLUHUE'																, ; //X5_DESCRI
	'PELLUHUE'																, ; //X5_DESCSPA
	'PELLUHUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'202'																	, ; //X5_CHAVE
	'PEMUCO'																, ; //X5_DESCRI
	'PEMUCO'																, ; //X5_DESCSPA
	'PEMUCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'203'																	, ; //X5_CHAVE
	'PENCAHUE'																, ; //X5_DESCRI
	'PENCAHUE'																, ; //X5_DESCSPA
	'PENCAHUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'204'																	, ; //X5_CHAVE
	'PENCO'																	, ; //X5_DESCRI
	'PENCO'																	, ; //X5_DESCSPA
	'PENCO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'205'																	, ; //X5_CHAVE
	'PENAFLOR'																, ; //X5_DESCRI
	'PENAFLOR'																, ; //X5_DESCSPA
	'PENAFLOR'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'206'																	, ; //X5_CHAVE
	'PERQUENCO'																, ; //X5_DESCRI
	'PERQUENCO'																, ; //X5_DESCSPA
	'PERQUENCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'207'																	, ; //X5_CHAVE
	'PETORCA'																, ; //X5_DESCRI
	'PETORCA'																, ; //X5_DESCSPA
	'PETORCA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'208'																	, ; //X5_CHAVE
	'PETROHUE'																, ; //X5_DESCRI
	'PETROHUE'																, ; //X5_DESCSPA
	'PETROHUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'209'																	, ; //X5_CHAVE
	'PICA'																	, ; //X5_DESCRI
	'PICA'																	, ; //X5_DESCSPA
	'PICA'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'210'																	, ; //X5_CHAVE
	'PICHICUY'																, ; //X5_DESCRI
	'PICHICUY'																, ; //X5_DESCSPA
	'PICHICUY'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'211'																	, ; //X5_CHAVE
	'PICHIDEGUA'															, ; //X5_DESCRI
	'PICHIDEGUA'															, ; //X5_DESCSPA
	'PICHIDEGUA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'212'																	, ; //X5_CHAVE
	'PICHILEMU'																, ; //X5_DESCRI
	'PICHILEMU'																, ; //X5_DESCSPA
	'PICHILEMU'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'213'																	, ; //X5_CHAVE
	'PIRQUE'																, ; //X5_DESCRI
	'PIRQUE'																, ; //X5_DESCSPA
	'PIRQUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'214'																	, ; //X5_CHAVE
	'PITRUFQUEN'															, ; //X5_DESCRI
	'PITRUFQUEN'															, ; //X5_DESCSPA
	'PITRUFQUEN'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'215'																	, ; //X5_CHAVE
	'PISAGUA'																, ; //X5_DESCRI
	'PISAGUA'																, ; //X5_DESCSPA
	'PISAGUA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'216'																	, ; //X5_CHAVE
	'PISCO ELQUI'															, ; //X5_DESCRI
	'PISCO ELQUI'															, ; //X5_DESCSPA
	'PISCO ELQUI'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'217'																	, ; //X5_CHAVE
	'PLAYA ANCHA'															, ; //X5_DESCRI
	'PLAYA ANCHA'															, ; //X5_DESCSPA
	'PLAYA ANCHA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'218'																	, ; //X5_CHAVE
	'POMAIRE'																, ; //X5_DESCRI
	'POMAIRE'																, ; //X5_DESCSPA
	'POMAIRE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'219'																	, ; //X5_CHAVE
	'PORVENIR'																, ; //X5_DESCRI
	'PORVENIR'																, ; //X5_DESCSPA
	'PORVENIR'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'220'																	, ; //X5_CHAVE
	'POTRERILLOS'															, ; //X5_DESCRI
	'POTRERILLOS'															, ; //X5_DESCSPA
	'POTRERILLOS'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'221'																	, ; //X5_CHAVE
	'POZO ALMONTE'															, ; //X5_DESCRI
	'POZO ALMONTE'															, ; //X5_DESCSPA
	'POZO ALMONTE'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'222'																	, ; //X5_CHAVE
	'PROVIDENCIA'															, ; //X5_DESCRI
	'PROVIDENCIA'															, ; //X5_DESCSPA
	'PROVIDENCIA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'223'																	, ; //X5_CHAVE
	'PUCON'																	, ; //X5_DESCRI
	'PUCON'																	, ; //X5_DESCSPA
	'PUCON'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'224'																	, ; //X5_CHAVE
	'PUCHUNCAVI'															, ; //X5_DESCRI
	'PUCHUNCAVI'															, ; //X5_DESCSPA
	'PUCHUNCAVI'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'225'																	, ; //X5_CHAVE
	'PUERTO CISNES'															, ; //X5_DESCRI
	'PUERTO CISNES'															, ; //X5_DESCSPA
	'PUERTO CISNES'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'226'																	, ; //X5_CHAVE
	'PUERTO MONTT'															, ; //X5_DESCRI
	'PUERTO MONTT'															, ; //X5_DESCSPA
	'PUERTO MONTT'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'227'																	, ; //X5_CHAVE
	'PUERTO NATALES'														, ; //X5_DESCRI
	'PUERTO NATALES'														, ; //X5_DESCSPA
	'PUERTO NATALES'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'228'																	, ; //X5_CHAVE
	'PUERTO OCTAY'															, ; //X5_DESCRI
	'PUERTO OCTAY'															, ; //X5_DESCSPA
	'PUERTO OCTAY'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'229'																	, ; //X5_CHAVE
	'PUERTO SAAVEDRA'														, ; //X5_DESCRI
	'PUERTO SAAVEDRA'														, ; //X5_DESCSPA
	'PUERTO SAAVEDRA'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'230'																	, ; //X5_CHAVE
	'PUERTO VARAS'															, ; //X5_DESCRI
	'PUERTO VARAS'															, ; //X5_DESCSPA
	'PUERTO VARAS'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'231'																	, ; //X5_CHAVE
	'PUERTO WILLIAMS'														, ; //X5_DESCRI
	'PUERTO WILLIAMS'														, ; //X5_DESCSPA
	'PUERTO WILLIAMS'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'232'																	, ; //X5_CHAVE
	'PUMANQUE'																, ; //X5_DESCRI
	'PUMANQUE'																, ; //X5_DESCSPA
	'PUMANQUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'233'																	, ; //X5_CHAVE
	'PUNTA ARENAS'															, ; //X5_DESCRI
	'PUNTA ARENAS'															, ; //X5_DESCSPA
	'PUNTA ARENAS'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'234'																	, ; //X5_CHAVE
	'PUREN'																	, ; //X5_DESCRI
	'PUREN'																	, ; //X5_DESCSPA
	'PUREN'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'235'																	, ; //X5_CHAVE
	'PURRANQUE'																, ; //X5_DESCRI
	'PURRANQUE'																, ; //X5_DESCSPA
	'PURRANQUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'236'																	, ; //X5_CHAVE
	'PUTAENDO'																, ; //X5_DESCRI
	'PUTAENDO'																, ; //X5_DESCSPA
	'PUTAENDO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'237'																	, ; //X5_CHAVE
	'PUTRE'																	, ; //X5_DESCRI
	'PUTRE'																	, ; //X5_DESCSPA
	'PUTRE'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'238'																	, ; //X5_CHAVE
	'PUTU'																	, ; //X5_DESCRI
	'PUTU'																	, ; //X5_DESCSPA
	'PUTU'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'239'																	, ; //X5_CHAVE
	'PUYEHUE'																, ; //X5_DESCRI
	'PUYEHUE'																, ; //X5_DESCSPA
	'PUYEHUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'240'																	, ; //X5_CHAVE
	'QUEILEN'																, ; //X5_DESCRI
	'QUEILEN'																, ; //X5_DESCSPA
	'QUEILEN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'241'																	, ; //X5_CHAVE
	'QUELLON'																, ; //X5_DESCRI
	'QUELLON'																, ; //X5_DESCSPA
	'QUELLON'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'242'																	, ; //X5_CHAVE
	'QUEULE'																, ; //X5_DESCRI
	'QUEULE'																, ; //X5_DESCSPA
	'QUEULE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'243'																	, ; //X5_CHAVE
	'QUILICURA'																, ; //X5_DESCRI
	'QUILICURA'																, ; //X5_DESCSPA
	'QUILICURA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'244'																	, ; //X5_CHAVE
	'QUILLAGUA'																, ; //X5_DESCRI
	'QUILLAGUA'																, ; //X5_DESCSPA
	'QUILLAGUA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'245'																	, ; //X5_CHAVE
	'QUILLECO'																, ; //X5_DESCRI
	'QUILLECO'																, ; //X5_DESCSPA
	'QUILLECO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'246'																	, ; //X5_CHAVE
	'QUILLON'																, ; //X5_DESCRI
	'QUILLON'																, ; //X5_DESCSPA
	'QUILLON'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'247'																	, ; //X5_CHAVE
	'QUILLOTA'																, ; //X5_DESCRI
	'QUILLOTA'																, ; //X5_DESCSPA
	'QUILLOTA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'248'																	, ; //X5_CHAVE
	'QUILPUE'																, ; //X5_DESCRI
	'QUILPUE'																, ; //X5_DESCSPA
	'QUILPUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'249'																	, ; //X5_CHAVE
	'QUINCHAO'																, ; //X5_DESCRI
	'QUINCHAO'																, ; //X5_DESCSPA
	'QUINCHAO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'250'																	, ; //X5_CHAVE
	'QUINTAY'																, ; //X5_DESCRI
	'QUINTAY'																, ; //X5_DESCSPA
	'QUINTAY'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'251'																	, ; //X5_CHAVE
	'QUINTERO'																, ; //X5_DESCRI
	'QUINTERO'																, ; //X5_DESCSPA
	'QUINTERO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'252'																	, ; //X5_CHAVE
	'QUIRIHUE'																, ; //X5_DESCRI
	'QUIRIHUE'																, ; //X5_DESCSPA
	'QUIRIHUE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'253'																	, ; //X5_CHAVE
	'RANCAGUA'																, ; //X5_DESCRI
	'RANCAGUA'																, ; //X5_DESCSPA
	'RANCAGUA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'254'																	, ; //X5_CHAVE
	'RANCO'																	, ; //X5_DESCRI
	'RANCO'																	, ; //X5_DESCSPA
	'RANCO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'255'																	, ; //X5_CHAVE
	'RAPA NUI'																, ; //X5_DESCRI
	'RAPA NUI'																, ; //X5_DESCSPA
	'RAPA NUI'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'256'																	, ; //X5_CHAVE
	'RAUCO'																	, ; //X5_DESCRI
	'RAUCO'																	, ; //X5_DESCSPA
	'RAUCO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'257'																	, ; //X5_CHAVE
	'RECOLETA'																, ; //X5_DESCRI
	'RECOLETA'																, ; //X5_DESCSPA
	'RECOLETA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'258'																	, ; //X5_CHAVE
	'RENAICO'																, ; //X5_DESCRI
	'RENAICO'																, ; //X5_DESCSPA
	'RENAICO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'259'																	, ; //X5_CHAVE
	'RENGO'																	, ; //X5_DESCRI
	'RENGO'																	, ; //X5_DESCSPA
	'RENGO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'260'																	, ; //X5_CHAVE
	'RENACA'																, ; //X5_DESCRI
	'RENACA'																, ; //X5_DESCSPA
	'RENACA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'261'																	, ; //X5_CHAVE
	'RIO BUENO'																, ; //X5_DESCRI
	'RIO BUENO'																, ; //X5_DESCSPA
	'RIO BUENO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'262'																	, ; //X5_CHAVE
	'RIO IBANEZ'															, ; //X5_DESCRI
	'RIO IBANEZ'															, ; //X5_DESCSPA
	'RIO IBANEZ'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'263'																	, ; //X5_CHAVE
	'ROMERAL'																, ; //X5_DESCRI
	'ROMERAL'																, ; //X5_DESCSPA
	'ROMERAL'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'264'																	, ; //X5_CHAVE
	'SAGRADA FAMILIA'														, ; //X5_DESCRI
	'SAGRADA FAMILIA'														, ; //X5_DESCSPA
	'SAGRADA FAMILIA'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'265'																	, ; //X5_CHAVE
	'SALAMANCA'																, ; //X5_DESCRI
	'SALAMANCA'																, ; //X5_DESCSPA
	'SALAMANCA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'266'																	, ; //X5_CHAVE
	'SAN ANTONIO'															, ; //X5_DESCRI
	'SAN ANTONIO'															, ; //X5_DESCSPA
	'SAN ANTONIO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'267'																	, ; //X5_CHAVE
	'SAN BERNARDO'															, ; //X5_DESCRI
	'SAN BERNARDO'															, ; //X5_DESCSPA
	'SAN BERNARDO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'268'																	, ; //X5_CHAVE
	'SAN CARLOS DE ITIHUE'													, ; //X5_DESCRI
	'SAN CARLOS DE ITIHUE'													, ; //X5_DESCSPA
	'SAN CARLOS DE ITIHUE'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'269'																	, ; //X5_CHAVE
	'SAN FABIAN'															, ; //X5_DESCRI
	'SAN FABIAN'															, ; //X5_DESCSPA
	'SAN FABIAN'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'270'																	, ; //X5_CHAVE
	'SAN FELIPE DE ACONCAGUA'												, ; //X5_DESCRI
	'SAN FELIPE DE ACONCAGUA'												, ; //X5_DESCSPA
	'SAN FELIPE DE ACONCAGUA'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'271'																	, ; //X5_CHAVE
	'SAN FERNANDO'															, ; //X5_DESCRI
	'SAN FERNANDO'															, ; //X5_DESCSPA
	'SAN FERNANDO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'272'																	, ; //X5_CHAVE
	'SAN JAVIER'															, ; //X5_DESCRI
	'SAN JAVIER'															, ; //X5_DESCSPA
	'SAN JAVIER'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'273'																	, ; //X5_CHAVE
	'SAN JOSE DE MAIPO'														, ; //X5_DESCRI
	'SAN JOSE DE MAIPO'														, ; //X5_DESCSPA
	'SAN JOSE DE MAIPO'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'274'																	, ; //X5_CHAVE
	'SAN JUAN DE LA COSTA'													, ; //X5_DESCRI
	'SAN JUAN DE LA COSTA'													, ; //X5_DESCSPA
	'SAN JUAN DE LA COSTA'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'275'																	, ; //X5_CHAVE
	'SANTA JUANA'															, ; //X5_DESCRI
	'SANTA JUANA'															, ; //X5_DESCSPA
	'SANTA JUANA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'276'																	, ; //X5_CHAVE
	'SAN JULIAN'															, ; //X5_DESCRI
	'SAN JULIAN'															, ; //X5_DESCSPA
	'SAN JULIAN'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'277'																	, ; //X5_CHAVE
	'SAN PEDRO DE ATACAMA'													, ; //X5_DESCRI
	'SAN PEDRO DE ATACAMA'													, ; //X5_DESCSPA
	'SAN PEDRO DE ATACAMA'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'278'																	, ; //X5_CHAVE
	'SAN PEDRO DE LA PAZ'													, ; //X5_DESCRI
	'SAN PEDRO DE LA PAZ'													, ; //X5_DESCSPA
	'SAN PEDRO DE LA PAZ'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'279'																	, ; //X5_CHAVE
	'SAN PEDRO DE MELIPILLA'												, ; //X5_DESCRI
	'SAN PEDRO DE MELIPILLA'												, ; //X5_DESCSPA
	'SAN PEDRO DE MELIPILLA'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'280'																	, ; //X5_CHAVE
	'SANTA BARBARA'															, ; //X5_DESCRI
	'SANTA BARBARA'															, ; //X5_DESCSPA
	'SANTA BARBARA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'281'																	, ; //X5_CHAVE
	'SANTA CRUZ'															, ; //X5_DESCRI
	'SANTA CRUZ'															, ; //X5_DESCSPA
	'SANTA CRUZ'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'282'																	, ; //X5_CHAVE
	'SANTA LAURA'															, ; //X5_DESCRI
	'SANTA LAURA'															, ; //X5_DESCSPA
	'SANTA LAURA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'283'																	, ; //X5_CHAVE
	'SANTIAGO'																, ; //X5_DESCRI
	'SANTIAGO'																, ; //X5_DESCSPA
	'SANTIAGO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'284'																	, ; //X5_CHAVE
	'SOTAQUI'																, ; //X5_DESCRI
	'SOTAQUI'																, ; //X5_DESCSPA
	'SOTAQUI'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'285'																	, ; //X5_CHAVE
	'TALAGANTE'																, ; //X5_DESCRI
	'TALAGANTE'																, ; //X5_DESCSPA
	'TALAGANTE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'286'																	, ; //X5_CHAVE
	'TALCA'																	, ; //X5_DESCRI
	'TALCA'																	, ; //X5_DESCSPA
	'TALCA'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'287'																	, ; //X5_CHAVE
	'TALCAHUANO'															, ; //X5_DESCRI
	'TALCAHUANO'															, ; //X5_DESCSPA
	'TALCAHUANO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'288'																	, ; //X5_CHAVE
	'TALTAL'																, ; //X5_DESCRI
	'TALTAL'																, ; //X5_DESCSPA
	'TALTAL'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'289'																	, ; //X5_CHAVE
	'TEMUCO'																, ; //X5_DESCRI
	'TEMUCO'																, ; //X5_DESCSPA
	'TEMUCO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'290'																	, ; //X5_CHAVE
	'TENO'																	, ; //X5_DESCRI
	'TENO'																	, ; //X5_DESCSPA
	'TENO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'291'																	, ; //X5_CHAVE
	'TIL-TIL'																, ; //X5_DESCRI
	'TIL-TIL'																, ; //X5_DESCSPA
	'TIL-TIL'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'292'																	, ; //X5_CHAVE
	'TIRUA'																	, ; //X5_DESCRI
	'TIRUA'																	, ; //X5_DESCSPA
	'TIRUA'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'293'																	, ; //X5_CHAVE
	'TOCONAO'																, ; //X5_DESCRI
	'TOCONAO'																, ; //X5_DESCSPA
	'TOCONAO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'294'																	, ; //X5_CHAVE
	'TOCOPILLA'																, ; //X5_DESCRI
	'TOCOPILLA'																, ; //X5_DESCSPA
	'TOCOPILLA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'295'																	, ; //X5_CHAVE
	'TOLTEN'																, ; //X5_DESCRI
	'TOLTEN'																, ; //X5_DESCSPA
	'TOLTEN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'296'																	, ; //X5_CHAVE
	'TOME'																	, ; //X5_DESCRI
	'TOME'																	, ; //X5_DESCSPA
	'TOME'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'297'																	, ; //X5_CHAVE
	'TONGOY'																, ; //X5_DESCRI
	'TONGOY'																, ; //X5_DESCSPA
	'TONGOY'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'298'																	, ; //X5_CHAVE
	'TORTEL'																, ; //X5_DESCRI
	'TORTEL'																, ; //X5_DESCSPA
	'TORTEL'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'299'																	, ; //X5_CHAVE
	'TRAIGUEN'																, ; //X5_DESCRI
	'TRAIGUEN'																, ; //X5_DESCSPA
	'TRAIGUEN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'300'																	, ; //X5_CHAVE
	'TUCAPEL'																, ; //X5_DESCRI
	'TUCAPEL'																, ; //X5_DESCSPA
	'TUCAPEL'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'301'																	, ; //X5_CHAVE
	'VALDIVIA'																, ; //X5_DESCRI
	'VALDIVIA'																, ; //X5_DESCSPA
	'VALDIVIA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'302'																	, ; //X5_CHAVE
	'VALLE DEL ENCANTO'														, ; //X5_DESCRI
	'VALLE DEL ENCANTO'														, ; //X5_DESCSPA
	'VALLE DEL ENCANTO'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'303'																	, ; //X5_CHAVE
	'VALLE DEL ELQUI'														, ; //X5_DESCRI
	'VALLE DEL ELQUI'														, ; //X5_DESCSPA
	'VALLE DEL ELQUI'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'304'																	, ; //X5_CHAVE
	'VALLENAR'																, ; //X5_DESCRI
	'VALLENAR'																, ; //X5_DESCSPA
	'VALLENAR'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'305'																	, ; //X5_CHAVE
	'VALPARAISO'															, ; //X5_DESCRI
	'VALPARAISO'															, ; //X5_DESCSPA
	'VALPARAISO'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'306'																	, ; //X5_CHAVE
	'VICHUQUEN'																, ; //X5_DESCRI
	'VICHUQUEN'																, ; //X5_DESCSPA
	'VICHUQUEN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'307'																	, ; //X5_CHAVE
	'VICTORIA'																, ; //X5_DESCRI
	'VICTORIA'																, ; //X5_DESCSPA
	'VICTORIA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'308'																	, ; //X5_CHAVE
	'VICUNA'																, ; //X5_DESCRI
	'VICUNA'																, ; //X5_DESCSPA
	'VICUNA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'309'																	, ; //X5_CHAVE
	'VILCUN'																, ; //X5_DESCRI
	'VILCUN'																, ; //X5_DESCSPA
	'VILCUN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'310'																	, ; //X5_CHAVE
	'VILLARICA'																, ; //X5_DESCRI
	'VILLARICA'																, ; //X5_DESCSPA
	'VILLARICA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'311'																	, ; //X5_CHAVE
	'VILLA ALEMANA'															, ; //X5_DESCRI
	'VILLA ALEMANA'															, ; //X5_DESCSPA
	'VILLA ALEMANA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'312'																	, ; //X5_CHAVE
	'VINA DEL MAR'															, ; //X5_DESCRI
	'VINA DEL MAR'															, ; //X5_DESCSPA
	'VINA DEL MAR'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'313'																	, ; //X5_CHAVE
	'VITACURA'																, ; //X5_DESCRI
	'VITACURA'																, ; //X5_DESCSPA
	'VITACURA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XA'																	, ; //X5_TABELA
	'314'																	, ; //X5_CHAVE
	'ZAPALLAR'																, ; //X5_DESCRI
	'ZAPALLAR'																, ; //X5_DESCSPA
	'ZAPALLAR'																} ) //X5_DESCENG

//
// Tabela XB
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'01'																	, ; //X5_CHAVE
	'Arica'													, ; //X5_DESCRI
	'Arica'													, ; //X5_DESCSPA
	'Arica'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'02'																	, ; //X5_CHAVE
	'Parinacota'																, ; //X5_DESCRI
	'Parinacota'																, ; //X5_DESCSPA
	'Parinacota'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'03'																	, ; //X5_CHAVE
	'Iquique'															, ; //X5_DESCRI
	'Iquique'															, ; //X5_DESCSPA
	'Iquique'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'04'																	, ; //X5_CHAVE
	'Tamarugal'																, ; //X5_DESCRI
	'Tamarugal'																, ; //X5_DESCSPA
	'Tamarugal'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'05'																	, ; //X5_CHAVE
	'Antofagasta'																, ; //X5_DESCRI
	'Antofagasta'																, ; //X5_DESCSPA
	'Antofagasta'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'06'																	, ; //X5_CHAVE
	'El Loa'															, ; //X5_DESCRI
	'El Loa'															, ; //X5_DESCSPA
	'El Loa'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'07'																	, ; //X5_CHAVE
	'Tocopilla'								, ; //X5_DESCRI
	'DTocopilla'								, ; //X5_DESCSPA
	'Tocopilla'								} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'08'																	, ; //X5_CHAVE
	'Copiapó'																, ; //X5_DESCRI
	'Copiapó'																, ; //X5_DESCSPA
	'Copiapó'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'09'																	, ; //X5_CHAVE
	'Chañaral'															, ; //X5_DESCRI
	'Chañaral'															, ; //X5_DESCSPA
	'Chañaral'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'10'																	, ; //X5_CHAVE
	'Huasco'														, ; //X5_DESCRI
	'Huasco'														, ; //X5_DESCSPA
	'Huasco'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'11'																	, ; //X5_CHAVE
	'Elqui'															, ; //X5_DESCRI
	'Elqui'															, ; //X5_DESCSPA
	'Elqui'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'12'																	, ; //X5_CHAVE
	'Choapa'															, ; //X5_DESCRI
	'Choapa'															, ; //X5_DESCSPA
	'Choapa'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'13'																	, ; //X5_CHAVE
	'Limarí'								, ; //X5_DESCRI
	'Limarí'								, ; //X5_DESCSPA
	'Limarí'								} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'14'																	, ; //X5_CHAVE
	'Valparaíso'									, ; //X5_DESCRI
	'Valparaíso'									, ; //X5_DESCSPA
	'Valparaíso'									} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'15'																	, ; //X5_CHAVE
	'Isla de Pascua'												, ; //X5_DESCRI
	'Isla de Pascua'												, ; //X5_DESCSPA
	'Isla de Pascua'												} ) //X5_DESCENG


aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'16'																	, ; //X5_CHAVE
	'Los Andes'													, ; //X5_DESCRI
	'Los Andes'													, ; //X5_DESCSPA
	'Los Andes'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'17'																	, ; //X5_CHAVE
	'Petorca'																, ; //X5_DESCRI
	'Petorca'																, ; //X5_DESCSPA
	'Petorca'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'18'																	, ; //X5_CHAVE
	'Quillota'															, ; //X5_DESCRI
	'Quillota'															, ; //X5_DESCSPA
	'Quillota'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'19'																	, ; //X5_CHAVE
	'San Antonio'																, ; //X5_DESCRI
	'San Antonio'																, ; //X5_DESCSPA
	'San Antonio'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'20'																	, ; //X5_CHAVE
	'San Felipe de Aconcagua'																, ; //X5_DESCRI
	'San Felipe de Aconcagua'																, ; //X5_DESCSPA
	'San Felipe de Aconcagua'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'21'																	, ; //X5_CHAVE
	'Marga Marga'															, ; //X5_DESCRI
	'Marga Marga'															, ; //X5_DESCSPA
	'Marga Marga'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'22'																	, ; //X5_CHAVE
	'Cachapoal'								, ; //X5_DESCRI
	'Cachapoal'								, ; //X5_DESCSPA
	'Cachapoal'								} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'23'																	, ; //X5_CHAVE
	'Cardenal Caro'																, ; //X5_DESCRI
	'Cardenal Caro'																, ; //X5_DESCSPA
	'Cardenal Caro'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'24'																	, ; //X5_CHAVE
	'Colchagua'															, ; //X5_DESCRI
	'Colchagua'															, ; //X5_DESCSPA
	'Colchagua'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'25'																	, ; //X5_CHAVE
	'Talca'														, ; //X5_DESCRI
	'Talca'														, ; //X5_DESCSPA
	'Talca'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'26'																	, ; //X5_CHAVE
	'Cauquenes'															, ; //X5_DESCRI
	'Cauquenes'															, ; //X5_DESCSPA
	'Cauquenes'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'27'																	, ; //X5_CHAVE
	'Curicó'															, ; //X5_DESCRI
	'Curicó'															, ; //X5_DESCSPA
	'Curicó'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'28'																	, ; //X5_CHAVE
	'Linares'								, ; //X5_DESCRI
	'Linares'								, ; //X5_DESCSPA
	'Linares'								} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'29'																	, ; //X5_CHAVE
	'Concepción'									, ; //X5_DESCRI
	'Concepcióno'									, ; //X5_DESCSPA
	'Concepción'									} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'30'																	, ; //X5_CHAVE
	'Arauco'												, ; //X5_DESCRI
	'Arauco'												, ; //X5_DESCSPA
	'Arauco'												} ) //X5_DESCENG



aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'31'																	, ; //X5_CHAVE
	'Biobío'													, ; //X5_DESCRI
	'Biobío'													, ; //X5_DESCSPA
	'Biobío'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'32'																	, ; //X5_CHAVE
	'Ñuble'																, ; //X5_DESCRI
	'Ñuble'																, ; //X5_DESCSPA
	'Ñuble'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'33'																	, ; //X5_CHAVE
	'Cautín'															, ; //X5_DESCRI
	'Cautín'															, ; //X5_DESCSPA
	'Cautín'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'34'																	, ; //X5_CHAVE
	'Malleco'																, ; //X5_DESCRI
	'Malleco'															, ; //X5_DESCSPA
	'Malleco'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'35'																	, ; //X5_CHAVE
	'Valdivia'																, ; //X5_DESCRI
	'Valdivia'																, ; //X5_DESCSPA
	'Valdivia'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'36'																	, ; //X5_CHAVE
	'Ranco'															, ; //X5_DESCRI
	'Ranco'															, ; //X5_DESCSPA
	'Ranco'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'37'																	, ; //X5_CHAVE
	'Llanquihue'								, ; //X5_DESCRI
	'Llanquihue'								, ; //X5_DESCSPA
	'Llanquihue'								} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'38'																	, ; //X5_CHAVE
	'Chiloé'																, ; //X5_DESCRI
	'Chiloé'																, ; //X5_DESCSPA
	'Chiloé'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'39'																	, ; //X5_CHAVE
	'Osorno'															, ; //X5_DESCRI
	'Osorno'															, ; //X5_DESCSPA
	'Osorno'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'40'																	, ; //X5_CHAVE
	'Palena'														, ; //X5_DESCRI
	'Palena'														, ; //X5_DESCSPA
	'Palena'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'41'																	, ; //X5_CHAVE
	'Coihaique'															, ; //X5_DESCRI
	'Coihaique'															, ; //X5_DESCSPA
	'Coihaique'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'42'																	, ; //X5_CHAVE
	'Aisén'															, ; //X5_DESCRI
	'Aisén'															, ; //X5_DESCSPA
	'Aisén'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'43'																	, ; //X5_CHAVE
	'Capitán Prat'								, ; //X5_DESCRI
	'Capitán Prat'								, ; //X5_DESCSPA
	'Capitán Prat'								} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'44'																	, ; //X5_CHAVE
	'General Carrera'									, ; //X5_DESCRI
	'General Carrera'									, ; //X5_DESCSPA
	'General Carrera'									} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'45'																	, ; //X5_CHAVE
	'Magallanes'												, ; //X5_DESCRI
	'Magallanes'												, ; //X5_DESCSPA
	'Magallanes'												} ) //X5_DESCENG
      
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'46'																	, ; //X5_CHAVE
	'Antártica Chilena'													, ; //X5_DESCRI
	'Antártica Chilena'													, ; //X5_DESCSPA
	'Antártica Chilena'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'47'																	, ; //X5_CHAVE
	'Tierra del Fuego'																, ; //X5_DESCRI
	'Tierra del Fuego'																, ; //X5_DESCSPA
	'Tierra del Fuego'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'48'																	, ; //X5_CHAVE
	'Ultima Esperanza'															, ; //X5_DESCRI
	'Ultima Esperanza'															, ; //X5_DESCSPA
	'Ultima Esperanza'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'49'																	, ; //X5_CHAVE
	'Santiago'																, ; //X5_DESCRI
	'Santiago'																, ; //X5_DESCSPA
	'Santiago'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'50'																	, ; //X5_CHAVE
	'CORDILLERA'																, ; //X5_DESCRI
	'CORDILLERA'																, ; //X5_DESCSPA
	'CORDILLERAa'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'51'																	, ; //X5_CHAVE
	'Chacabuco'															, ; //X5_DESCRI
	'Chacabuco'															, ; //X5_DESCSPA
	'Chacabuco'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'52'																	, ; //X5_CHAVE
	'Maipo'								, ; //X5_DESCRI
	'Maipo'								, ; //X5_DESCSPA
	'Maipo'								} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'53'																	, ; //X5_CHAVE
	'Melipilla'																, ; //X5_DESCRI
	'Melipilla'																, ; //X5_DESCSPA
	'Melipilla'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'XB'																	, ; //X5_TABELA
	'54'																	, ; //X5_CHAVE
	'Talagante'															, ; //X5_DESCRI
	'Talagante'															, ; //X5_DESCSPA
	'Talagante'															} ) //X5_DESCENG


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX5 ) )     

//Borra la tabal SX5 antes de incluirla

dbSelectArea( "SX5" )
SX5->( dbSetOrder( 1 ) )
For nI := 1 To Len( aSX5 )

	If SX5->( dbSeek( PadR( aSX5[nI][1], nTamFil ) + aSX5[nI][2] + aSX5[nI][3] ) )
	    reclock("SX5",.F.)
	    SX5->(DBDELETE())
	    MsUnLock()

	endif
NEXT

//Ingres las tablas
For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( "Atualizando tabelas..." )

	If !SX5->( dbSeek( PadR( aSX5[nI][1], nTamFil ) + aSX5[nI][2] + aSX5[nI][3] ) )
		cTexto += "Item da tabela criado. Tabela " + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF 
		RecLock( "SX5", .T. )
	Else
		cTexto += "Item da tabela alterado. Tabela " + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF 
		RecLock( "SX5", .F. )
	EndIf

	For nJ := 1 To Len( aSX5[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX5[nI][nJ] )
		EndIf
	Next nJ

	MsUnLock()

	aAdd( aArqUpd, aSX5[nI][1] )

	If !( aSX5[nI][1] $ cAlias )
		cAlias += aSX5[nI][1] + "/"
	EndIf

Next nI

cTexto += CRLF + "Final da Atualização" + " SX5" + CRLF + Replicate( "-", 128 ) + CRLF 

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX1(CTEXTO)
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )

cTexto += "Ínicio da Atualização " + cAlias + CRLF 

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"  }


//
// Perguntas GPER047CHI
//

aAdd( aSX1, { ;
	'GPER047CHI'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'¿Rango Sucursales?'													, ; //X1_PERGUNT
	'¿Rango Sucursales?'													, ; //X1_PERSPA
	'¿Rango Sucursales?'													, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RCV_FILIAL'															, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER047CHI1.'																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER047CHI'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'¿Rango Empleados?'														, ; //X1_PERGUNT
	'¿Rango Empleados?'														, ; //X1_PERSPA
	'¿Rango Empleados?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RCV_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER047CHI2.'																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER047CHI'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'¿RUT Declarante?'														, ; //X1_PERGUNT
	'¿RUT Declarante?'														, ; //X1_PERSPA
	'¿RUT Declarante?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	9																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio()'															, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM002'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER047CHI13.'																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER047CHI'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'¿Ano Base?'															, ; //X1_PERGUNT
	'¿Ano Base?'															, ; //X1_PERSPA
	'¿Ano Base?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	4																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio()'															, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'2015'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER047CHI4.'																		, ; //X1_HELP
	'9999'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER047CHI'															, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'¿Fecha de Emision?'													, ; //X1_PERGUNT
	'¿Fecha de Emision?'													, ; //X1_PERSPA
	'¿Fecha de Emision?'													, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio()'															, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																    	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER047CHI5.'																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER047CHI'															, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'¿Orden?'																, ; //X1_PERGUNT
	'¿Orden?'																, ; //X1_PERSPA
	'¿Orden?'																, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	4																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	'NaoVazio()'															, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	'Filial+Matric'															, ; //X1_DEF01
	'Filial+Matric'															, ; //X1_DEFSPA1
	'Filial+Matric'															, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Matricula'																, ; //X1_DEF02
	'Matricula'																, ; //X1_DEFSPA2
	'Matricula'																, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Filial+Nombre'															, ; //X1_DEF03
	'Filial+Nombre'															, ; //X1_DEFSPA3
	'Filial+Nombre'															, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'Nombre'																, ; //X1_DEF04
	'Nombre'																, ; //X1_DEFSPA4
	'Nombre'																, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER047CHI6.'																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL



//
// Perguntas GPER048CHI
//
aAdd( aSX1, { ;
	'GPER048CHI'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Filiais ?'																, ; //X1_PERGUNT
	'¿Rango Sucursales?'															, ; //X1_PERSPA
	'Branches ?'															, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RCV_FILIAL'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER048CHI1.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																			} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER048CHI'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Matrículas ?'															, ; //X1_PERGUNT
	'¿Rango Empleados?'															, ; //X1_PERSPA
	'Registration ?'														, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RCV_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER048CHI2.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER048CHI'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'¿RUT Declarante?'												, ; //X1_PERGUNT
	'¿RUT Declarante?'											, ; //X1_PERSPA
	'¿RUT Declarante?'												, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	9																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio()'																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM002'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER048CHI3.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER048CHI'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Ano base ?'															, ; //X1_PERGUNT
	'¿Ano Base ?'															, ; //X1_PERSPA
	'Base Year ?'															, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	4																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NAOVAZIO()'															, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER048CHI4.'														, ; //X1_HELP
	'9999'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER048CHI'															, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Orden?'															, ; //X1_PERGUNT
	'Orden?'															, ; //X1_PERSPA
	'Orden?'															, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	'NAOVAZIO()'															, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	'Filial+Matric'																		, ; //X1_DEF01
	'Filial+Matric'														, ; //X1_DEFSPA1
	'Filial+Matric'																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Matricula'														   , ; //X1_DEF02
	'Matricula'															, ; //X1_DEFSPA2
	'Matricula'															, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Filial+Nombre'																		, ; //X1_DEF03
	'Filial+Nombre'																		, ; //X1_DEFSPA3
	'Filial+Nombre'																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'Nombre'																		, ; //X1_DEF04
	'Nombre'															   , ; //X1_DEFSPA4
	'Nombre'																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER048CHI5.'														, ; //X1_HELP
	''																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL


//
// Perguntas GPEM045CHI
//
aAdd( aSX1, { ;
	'GPEM045CHI'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Filiais ?'																, ; //X1_PERGUNT
	'¿Rango Sucursales?'															, ; //X1_PERSPA
	'Branches ?'															, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RCV_FILIAL'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPEM045CHI01.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																			} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEM045CHI'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Matrículas ?'															, ; //X1_PERGUNT
	'¿Rango Empleados?'															, ; //X1_PERSPA
	'Registration ?'														, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RCV_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPEM045CHI02.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEM045CHI'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'¿RUT Declarante?'												, ; //X1_PERGUNT
	'¿RUT Declarante?'											, ; //X1_PERSPA
	'¿RUT Declarante?'												, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	9																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio()'																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM002'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPEM045CHI03.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEM045CHI'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Ano base ?'															, ; //X1_PERGUNT
	'¿Ano Base ?'															, ; //X1_PERSPA
	'Base Year ?'															, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	4																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NAOVAZIO()'															, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPEM045CHI04.'														, ; //X1_HELP
	'9999'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEM045CHI'															, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'¿Ubicación del Archivo?  '															, ; //X1_PERGUNT
	'¿Ubicación del Archivo?  '															, ; //X1_PERSPA
	'¿Ubicación del Archivo?  '															, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NAOVAZIO()'															, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DIR'																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPEM045CHI05.'														, ; //X1_HELP
	''																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL


//
// Perguntas GPEM872CHI
//

aAdd( aSX1, { ;
	'GPEM872CHI'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Filiais ?'																, ; //X1_PERGUNT
	'¿Sucursales ?'															, ; //X1_PERSPA
	'Branches ?'															, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_FILIAL'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''														, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPEM872CHI01.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEM872CHI'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Matrículas ?'															, ; //X1_PERGUNT
	'¿Matriculas ?'															, ; //X1_PERSPA
	'Registration ?'														, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''														, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPEM872CHI02.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEM872CHI'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Centralizar em filial ?'												, ; //X1_PERGUNT
	'¿Centralizar en Sucursal ?'											, ; //X1_PERSPA
	'Centralize in Branch ?'												, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPEM872CHI03.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEM872CHI'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Ano base ?'															, ; //X1_PERGUNT
	'¿Ano Base ?'															, ; //X1_PERSPA
	'Base Year ?'															, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	4																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NAOVAZIO()'															, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPEM872CHI04.'														, ; //X1_HELP
	'9999'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
aAdd( aSX1, { ;
	'GPEM872CHI'															, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'¿ Respeta Ajustes Usuario ?'											, ; //X1_PERGUNT
	'¿ Respeta Ajustes Usuario ?'											, ; //X1_PERSPA
	'¿ Respeta Ajustes Usuario ?'											, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	'NO'																	, ; //X1_DEF01
	'NO'																	, ; //X1_DEFSPA1
	'NO'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'SI'																	, ; //X1_DEF02
	'SI'																	, ; //X1_DEFSPA2
	'SI'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GPE020R
//

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Roteiro ?'																, ; //X1_PERGUNT
	'¿Procedimiento ?'														, ; //X1_PERSPA
	'Proceedings ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	30																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fRoteiro(,,{"EXT - Valores Extras"})'									, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHROTEIR.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Roteiro ?'																, ; //X1_PERGUNT
	'¿Procedimiento ?'														, ; //X1_PERSPA
	'Proceedings ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	30																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fRoteiro(,,{"EXT - Valores Extras"})'									, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHROTEIR.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Roteiro ?'																, ; //X1_PERGUNT
	'¿Procedimiento ?'														, ; //X1_PERSPA
	'Proceedings ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	30																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fRoteiro(,,{"EXT - Valores Extras"})'									, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''										, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHROTEIR.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Qto. a Cta.Corrente ?'													, ; //X1_PERGUNT
	'¿Con respecto a la Cta. Cte. ?'										, ; //X1_PERSPA
	'How about Check.Account ?'												, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	3																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	'Com'																	, ; //X1_DEF01
	'Con'																	, ; //X1_DEFSPA1
	'With'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Sem'																	, ; //X1_DEF02
	'Sin'																	, ; //X1_DEFSPA2
	'Without'																, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Ambos'																	, ; //X1_DEF03
	'Ambos'																	, ; //X1_DEFSPA3
	'Both'																	, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHCTACO.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Filial ?'																, ; //X1_PERGUNT
	'¿Sucursal ?'															, ; //X1_PERSPA
	'Branch ?'																, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_FILIAL'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''														, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'XM0'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHFILIAL.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Centro de Custo ?'														, ; //X1_PERGUNT
	'¿Centro de Costo ?'													, ; //X1_PERSPA
	'Cost Center ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	9																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_CC'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'CTT'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'004'																	, ; //X1_GRPSXG
	'.RHCCUSTO.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Banco/Agencia ?'														, ; //X1_PERGUNT
	'¿Banco/Agencia ?'														, ; //X1_PERSPA
	'Bank/Branch ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_BCDEPSA'															, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'BA1'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Matricula ?'															, ; //X1_PERGUNT
	'¿Matricula ?'															, ; //X1_PERSPA
	'Registration ?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHMATRIC.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Nome ?'																, ; //X1_PERGUNT
	'¿Nombre ?'																, ; //X1_PERSPA
	'Name ?'																, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR09'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_NOME'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHNOME.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Conta Corrente ?'														, ; //X1_PERGUNT
	'¿Cuenta Corriente ?'													, ; //X1_PERSPA
	'Checking Account ?'													, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR10'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_CTDEPSA'															, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'Situações ?'															, ; //X1_PERGUNT
	'¿Situaciones ?'														, ; //X1_PERSPA
	'Status ?'																, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fSituacao'																, ; //X1_VALID
	'MV_PAR11'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHSITUA.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'12'																	, ; //X1_ORDEM
	'Totaliza Por Filial/UN/Emp ?'											, ; //X1_PERGUNT
	'¿Totaliza Por Suc/UN/Emp ?'											, ; //X1_PERSPA
	'Total per Branch/UN/Comp ?'											, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR12'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Não'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'13'																	, ; //X1_ORDEM
	'Filial/UN/Emp em Outra Pag ?'											, ; //X1_PERGUNT
	'¿Suc/UN/Emp en Otra Pag ?'												, ; //X1_PERSPA
	'Branch/UN/Comp on Anot. Page ?'										, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR13'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Não'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'14'																	, ; //X1_ORDEM
	'Nomes Funcionarios ?'													, ; //X1_PERGUNT
	'¿Nombres Empleados ?'													, ; //X1_PERSPA
	'Employee Names ?'														, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR14'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Não'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'15'																	, ; //X1_ORDEM
	'Data de Pagto De ?'													, ; //X1_PERGUNT
	'¿De Fecha de Pago ?'													, ; //X1_PERSPA
	'From Payment Date ?'													, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Naovazio'																, ; //X1_VALID
	'MV_PAR15'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'16'																	, ; //X1_ORDEM
	'Data de Pagto Ate ?'													, ; //X1_PERGUNT
	'¿A Fecha de Pago ?'													, ; //X1_PERSPA
	'To Payment Date ?'														, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Naovazio'																, ; //X1_VALID
	'MV_PAR16'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'17'																	, ; //X1_ORDEM
	'Agencia Outra Pag. ?'													, ; //X1_PERGUNT
	'¿Agencia Otra Pag. ?'													, ; //X1_PERSPA
	'Bank Office in Other Page ?'											, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR17'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Não'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'18'																	, ; //X1_ORDEM
	'Totaliza por agencia ?'												, ; //X1_PERGUNT
	'¿Totaliza por agencia ?'												, ; //X1_PERSPA
	'Total by Bank Office ?'												, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR18'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Não'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'19'																	, ; //X1_ORDEM
	'Tipo de Relacao ?'														, ; //X1_PERGUNT
	'¿Tipo de Relacion ?'													, ; //X1_PERSPA
	'Type of List ?'														, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR19'																, ; //X1_VAR01
	'Analítica'																, ; //X1_DEF01
	'Analitica'																, ; //X1_DEFSPA1
	'Detailed'																, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Sintética'																, ; //X1_DEF02
	'Sintetica'																, ; //X1_DEFSPA2
	'Summarized'															, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHTPREL.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'20'																	, ; //X1_ORDEM
	'Imprimir ?'															, ; //X1_PERGUNT
	'¿Imprimir ?'															, ; //X1_PERSPA
	'Print ?'																, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	'Naovazio'																, ; //X1_VALID
	'MV_PAR20'																, ; //X1_VAR01
	'Funcionarios'															, ; //X1_DEF01
	'Empleados'																, ; //X1_DEFSPA1
	'Employees'																, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Beneficiários'															, ; //X1_DEF02
	'Retencion Judic'														, ; //X1_DEFSPA2
	'Beneficiaries'															, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Ambos'																	, ; //X1_DEF03
	'Ambos'																	, ; //X1_DEFSPA3
	'Both'																	, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'21'																	, ; //X1_ORDEM
	'Categorias ?'															, ; //X1_PERGUNT
	'¿Categorias ?'															, ; //X1_PERSPA
	'Categories ?'															, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fCategoria'															, ; //X1_VALID
	'MV_PAR21'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''															, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHCATEG.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'22'																	, ; //X1_ORDEM
	'Selecao de Processos ?'												, ; //X1_PERGUNT
	'¿Seleccion de Procesos ?'												, ; //X1_PERSPA
	'Process Selection ?'													, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	90																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fListProc(NIL,NIL,18) .And. NaoVazio()'								, ; //X1_VALID
	'MV_PAR22'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER02028.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'23'																	, ; //X1_ORDEM
	'Selecao de Processos ?'												, ; //X1_PERGUNT
	'¿Seleccion de Procesos ?'												, ; //X1_PERSPA
	'Process Selection ?'													, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	90																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fListProc(NIL,NIL,18)'													, ; //X1_VALID
	'MV_PAR23'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER02028.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPE020R'																, ; //X1_GRUPO
	'24'																	, ; //X1_ORDEM
	'Selecao de Processos ?'												, ; //X1_PERGUNT
	'¿Seleccion de Procesos ?'												, ; //X1_PERSPA
	'Process Selection ?'													, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	90																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fListProc(NIL,NIL,18)'													, ; //X1_VALID
	'MV_PAR24'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER02028.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL




//
// Perguntas GPER012COL
//

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'¿Filial ?'																, ; //X1_PERGUNT
	'¿Sucursal ?'															, ; //X1_PERSPA
	'Branch ?'																, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_FILIAL'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'XM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL01.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'¿Matrícula ?'															, ; //X1_PERGUNT
	'¿Matricula ?'															, ; //X1_PERSPA
	'Registration ?'														, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL02.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'¿Centro de Trabalho ?'													, ; //X1_PERGUNT
	'¿Centro de trabajo ?'													, ; //X1_PERSPA
	'Work Center ?'															, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_KEYLOC'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RGC'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL03.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'¿Centro de Custos ?'													, ; //X1_PERGUNT
	'¿Centro de costos ?'													, ; //X1_PERSPA
	'Cost Center ?'															, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_CC'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'CTT'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL04.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'¿Seleção do Processo ?'												, ; //X1_PERGUNT
	'¿Seleccion del proceso ?'												, ; //X1_PERSPA
	'Process Selection ?'													, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fListProc()'															, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL05.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'¿Procedimento ?'														, ; //X1_PERGUNT
	'¿Procedimiento ?'														, ; //X1_PERSPA
	'Procedure ?'															, ; //X1_PERENG
	'MV_CH6'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RC_ROTEIR'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRY'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL06.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'¿Período ?'															, ; //X1_PERGUNT
	'¿Periodo ?'															, ; //X1_PERSPA
	'Period ?'																, ; //X1_PERENG
	'MV_CH7'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'FPeriodo(mv_par07)'													, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCH'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL07.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'¿Número de Pagamento ?'												, ; //X1_PERGUNT
	'¿Numero de pago ?'														, ; //X1_PERSPA
	'Payment Number ?'														, ; //X1_PERENG
	'MV_CH8'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCH01'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL08.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'¿Situações ?'															, ; //X1_PERGUNT
	'¿Situaciones ?'														, ; //X1_PERSPA
	'Statuses ?'															, ; //X1_PERENG
	'MV_CH9'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fSituacao()'															, ; //X1_VALID
	'MV_PAR09'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL09.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'¿Todas as verbas ?'													, ; //X1_PERGUNT
	'¿Todos los conceptos ?'												, ; //X1_PERSPA
	'All Payroll Items ?'													, ; //X1_PERENG
	'MV_CHA'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR10'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Nao'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL10.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'¿Campos ?'																, ; //X1_PERGUNT
	'¿Campos ?'																, ; //X1_PERSPA
	'Fields ?'																, ; //X1_PERENG
	'MV_CHB'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR11'																, ; //X1_VAR01
	'Horas'																	, ; //X1_DEF01
	'Horas'																	, ; //X1_DEFSPA1
	'Hours'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Valor'																	, ; //X1_DEF02
	'Valor'																	, ; //X1_DEFSPA2
	'Amount'																, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Ambos'																	, ; //X1_DEF03
	'Ambos'																	, ; //X1_DEFSPA3
	'Both'																	, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL11.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'12'																	, ; //X1_ORDEM
	'¿Verbas a Listar ?'													, ; //X1_PERGUNT
	'¿Conceptos por listar ?'												, ; //X1_PERSPA
	'Payroll Items to List ?'												, ; //X1_PERENG
	'MV_CHC'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR12'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RC_PD'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRV'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL12.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GPER025CHI
//

aAdd( aSX1, { ;
	'GPER025CHI'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Filial ?'																, ; //X1_PERGUNT
	'¿Sucursal ?'															, ; //X1_PERSPA
	'Branch ?'																, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'R8_FILIAL'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''														, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER025CHI01.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER025CHI'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Processo ?'															, ; //X1_PERGUNT
	'¿Proceso ?'															, ; //X1_PERSPA
	'Process ?'																, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'R8_PROCES'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCJ'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER025CHI02.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER025CHI'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Funcionários ?'														, ; //X1_PERGUNT
	'¿Empleados ?'															, ; //X1_PERSPA
	'Employees ?'															, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'R8_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER025CHI03.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
aAdd( aSX1, { ;
	'GPER025CHI'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Fecha De?'														, ; //X1_PERGUNT
	'¿Fecha De?'															, ; //X1_PERSPA
	'Fecha de?'															, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
aAdd( aSX1, { ;
	'GPER025CHI'															, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Fecha A?'														, ; //X1_PERGUNT
	'¿Fecha A?'															, ; //X1_PERSPA
	'Fecha A?'															, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GPER026CHI
//

aAdd( aSX1, { ;
	'GPER026CHI'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Filial ?'																, ; //X1_PERGUNT
	'¿Sucursal ?'															, ; //X1_PERSPA
	'Branch ?'																, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RF_FILIAL'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''														, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER026CHI01.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER026CHI'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Processo ?'															, ; //X1_PERGUNT
	'¿Proceso ?'															, ; //X1_PERSPA
	'Process ?'																, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_PROCES'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																	, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCJ'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER026CHI02.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER026CHI'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Funcionários ?'														, ; //X1_PERGUNT
	'¿Empleados ?'															, ; //X1_PERSPA
	'Employees ?'															, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RF_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER026CHI03.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
aAdd( aSX1, { ;
	'GPER026CHI'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Situacion ?'														, ; //X1_PERGUNT
	'¿Situacion?'															, ; //X1_PERSPA
	'Situation ?'															, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	'Activos'																		, ; //X1_DEF01
	'Activos'																		, ; //X1_DEFSPA1
	'Activos'																		, ; //X1_DEFENG1
	'RF_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Inactivos'																		, ; //X1_DEF02
	'Inactivos'																		, ; //X1_DEFSPA2
	'Inactivos'																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Ambo'																		, ; //X1_DEF03
	'Ambo'																		, ; //X1_DEFSPA3
	'Ambo'																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GPER027CHI
//

aAdd( aSX1, { ;
	'GPER027CHI'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Processo ?'															, ; //X1_PERGUNT
	'¿Proceso ?'															, ; //X1_PERSPA
	'Process ?'																, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01)'													, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCJ'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHPROCES.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER027CHI'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Tipo de Folha de Pagamento ?'										, ; //X1_PERGUNT
	'¿Procedimiento Calc?'											, ; //X1_PERSPA
	'Type of Payroll ?'													, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Roteiro()'														, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRYNOM'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHROTEIR.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER027CHI'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Período ?'																, ; //X1_PERGUNT
	'¿Periodo ?'															, ; //X1_PERSPA
	'Period ?'																, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01 + mv_par02 + mv_par03)'							, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCHPER'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHPERPAG.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER027CHI'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Número Pagamento ?'													, ; //X1_PERGUNT
	'¿Numero Pago ?'														, ; //X1_PERSPA
	'Payment Number ?'														, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01 + mv_par02 + mv_par03 + mv_par04)'				, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCHPAG'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHNUMPAG.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER027CHI'															, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Sucursal ?'															, ; //X1_PERGUNT
	'¿Sucursal ?'															, ; //X1_PERSPA
	'Branch ?'																, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_FILIAL'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'XM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHFILIAL.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER027CHI'															, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Centro de Custo ?'														, ; //X1_PERGUNT
	'¿Centro de Costo ?'													, ; //X1_PERSPA
	'Cost Center ?'															, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_CC'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'CTT'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHCCUSTO.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER027CHI'															, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Departamento ?'														, ; //X1_PERGUNT
	'¿Departamento ?'														, ; //X1_PERSPA
	'Department ?'															, ; //X1_PERENG
	'MV_CH6'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_DEPTO'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SQB'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHDEPTO.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER027CHI'															, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Matrícula ?'															, ; //X1_PERGUNT
	'¿Matricula ?'															, ; //X1_PERSPA
	'Register ?'															, ; //X1_PERENG
	'MV_CH7'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''														, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHMATRIC.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER027CHI'															, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Verbas por listar ?'													, ; //X1_PERGUNT
	'¿Conceptos a listar ?'													, ; //X1_PERSPA
	'Income by list ?'														, ; //X1_PERENG
	'MV_CH8'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	30																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fVerbas(NIL,MV_PAR10)'													, ; //X1_VALID
	'MV_PAR09'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHVERBA.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER027CHI'															, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Cont. Verbas por listar ?'												, ; //X1_PERGUNT
	'¿Cont. Conceptos a listar ?'											, ; //X1_PERSPA
	'Cont. income by List ?'												, ; //X1_PERENG
	'MV_CH9'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	30																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fVerbas(NIL,MV_PAR09)'													, ; //X1_VALID
	'MV_PAR10'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHVERBA.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER027CHI'															, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'Todas as verbas ?'														, ; //X1_PERGUNT
	'¿Todos los conceptos ?'												, ; //X1_PERSPA
	'All Income ?'															, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	'NaoVazio()'															, ; //X1_VALID
	'MV_PAR11'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Não'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER027CHI11.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GPER028CHI
//

aAdd( aSX1, { ;
	'GPER028CHI'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Processo ?'															, ; //X1_PERGUNT
	'¿Poceso ?'																, ; //X1_PERSPA
	'Process ?'																, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01) .And. NAOVAZIO()'								, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCJ'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER028CHI01.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER028CHI'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Tipo de Nomina?'														, ; //X1_PERGUNT
	'Procedimiento Calc?'														, ; //X1_PERSPA
	'Tipo de Nomina?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Roteiro() .And. NAOVAZIO()'										, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRYPAG'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'GPER028CHI02.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL


aAdd( aSX1, { ;
	'GPER028CHI'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Período ?'																, ; //X1_PERGUNT
	'¿Periodo ?'															, ; //X1_PERSPA
	'Period ?'																, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01 + mv_par02 + mv_par03) .And. NAOVAZIO()'			, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCH'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER028CHI03.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER028CHI'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Núm. de Pagamento ?'													, ; //X1_PERGUNT
	'¿No. de Pago ?'														, ; //X1_PERSPA
	'Payment No. ?'															, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01 + mv_par02 + mv_par03+mv_par04)'					, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCH01'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER028CHI04.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER028CHI'															, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Matrícula ?'															, ; //X1_PERGUNT
	'¿Matricula ?'															, ; //X1_PERSPA
	'Registration ?'														, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''														, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER028CHI05.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER028CHI'															, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Arquivo de Saída ?'													, ; //X1_PERGUNT
	'¿Archivo de Salida ?'													, ; //X1_PERSPA
	'Outflow File ?'														, ; //X1_PERENG
	'MV_CH6'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	30																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fDir() .And. NAOVAZIO()'												, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'e:\temporal\previred.txt'												, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER028CHI06.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GPER029CHI
//

aAdd( aSX1, { ;
	'GPER029CHI'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Processo ?'															, ; //X1_PERGUNT
	'¿Poceso ?'																, ; //X1_PERSPA
	'Process ?'																, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01)'													, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCJ'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER029CHI01.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER029CHI'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Tipo de Folha de Pagamento ?'											, ; //X1_PERGUNT
	'¿Procedimiento Calc?'														, ; //X1_PERSPA
	'Payroll Type ?'														, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'GPER029ACT()'															, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRY'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER029CHI02.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER029CHI'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Período Atual ?'														, ; //X1_PERGUNT
	'¿Periodo Actual ?'														, ; //X1_PERSPA
	'Current Period ?'														, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01 + mv_par02 + mv_par03)'							, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCHAC1'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER029CHI03.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER029CHI'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Núm. de Pagamento Atual ?'												, ; //X1_PERGUNT
	'¿No. de Pago Actual ?'													, ; //X1_PERSPA
	'Current Payment No. ?'													, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01 + mv_par02 + mv_par03 + mv_par04)'				, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCHAC2'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER029CHI04.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER029CHI'															, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Período a Comparar ?'													, ; //X1_PERGUNT
	'¿Periodo a Comparar ?'													, ; //X1_PERSPA
	'Period to Compare ?'													, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01 + mv_par02 + mv_par05)'							, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCH10'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER029CHI05.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER029CHI'															, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Núm de Pagamento a Comparar ?'											, ; //X1_PERGUNT
	'¿No. Pago a Comparar ?'												, ; //X1_PERSPA
	'No. of Payment to Compare ?'											, ; //X1_PERENG
	'MV_CH6'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01 + mv_par02 + mv_par05 + mv_par06)'				, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCHCE2'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER029CHI06.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER029CHI'															, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Tipo de Relatório ?'													, ; //X1_PERGUNT
	'¿Tipo de Informe ?'													, ; //X1_PERSPA
	'Report Type ?'															, ; //X1_PERENG
	'MV_CH7'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	2																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	'NaoVazio()'															, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	'Analítico'																, ; //X1_DEF01
	'Analítico'																, ; //X1_DEFSPA1
	'Detailed'																, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Sintético'																, ; //X1_DEF02
	'Sintético'																, ; //X1_DEFSPA2
	'Summarized'															, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER029CHI07.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER029CHI'															, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Centro de Custos ?'													, ; //X1_PERGUNT
	'¿Centro de Costos ?'													, ; //X1_PERSPA
	'Cost Center ?'															, ; //X1_PERENG
	'MV_CH8'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RC_CC'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'CTT'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER029CHI08.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER029CHI'															, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Verbas para Listar ?'													, ; //X1_PERGUNT
	'¿Conceptos a Listar ?'													, ; //X1_PERSPA
	'Payroll Items to List ?'												, ; //X1_PERENG
	'MV_CH9'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	30																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fVerbas(NIL,MV_PAR10)'													, ; //X1_VALID
	'MV_PAR09'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER029CHI09.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER029CHI'															, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Cont. Verbas para Listar ?'											, ; //X1_PERGUNT
	'¿Cont. Conceptos a Listar ?'											, ; //X1_PERSPA
	'Payroll Items to list ?'												, ; //X1_PERENG
	'MV_CHA'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	30																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fVerbas(NIL,MV_PAR09)'													, ; //X1_VALID
	'MV_PAR10'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER029CHI10.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER029CHI'															, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'Todas as Verbas ?'														, ; //X1_PERGUNT
	'¿Todos los Conceptos ?'												, ; //X1_PERSPA
	'All Payroll Items ?'													, ; //X1_PERENG
	'MV_CHB'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	'NaoVazio()'															, ; //X1_VALID
	'MV_PAR11'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Não'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER029CHI11.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GPER046CHI
//

aAdd( aSX1, { ;
	'GPER046CHI'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Filial ?'																, ; //X1_PERGUNT
	'¿Sucursal ?'															, ; //X1_PERSPA
	'Branch ?'																, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_FILIAL'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'XM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER046CHI01.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER046CHI'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Ano ?'																	, ; //X1_PERGUNT
	'¿Año ?'																, ; //X1_PERSPA
	'Year ?'																, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	4																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .and. &(ReadVar())>0'										, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER046CHI02.'														, ; //X1_HELP
	'9999'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER046CHI'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Mês ?'																	, ; //X1_PERGUNT
	'¿Mes ?'																, ; //X1_PERSPA
	'Month ?'																, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .and. &(ReadVar())>0 .AND. &(ReadVar())<13'					, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER046CHI03.'														, ; //X1_HELP
	'99'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER046CHI'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Tipo de Relatório ?'													, ; //X1_PERGUNT
	'¿Tipo de Informe ?'													, ; //X1_PERSPA
	'Report Type ?'															, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	'Seção III, IV'															, ; //X1_DEF01
	'Seccion III, IV'														, ; //X1_DEFSPA1
	'Section III, IV'														, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Seção V'																, ; //X1_DEF02
	'Seccion V'																, ; //X1_DEFSPA2
	'Section V'																, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER046CHI04.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GPER044CHI
//

aAdd( aSX1, { ;
	'GPER044CHI'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Faixa de Processos ?'													, ; //X1_PERGUNT
	'¿Rango de Procesos ?'													, ; //X1_PERSPA
	'Range of Processes ?'													, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01)'													, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RD_PROCES'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																	, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCJ'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHPROCES.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER044CHI'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Tipo de Folha de Pagamento ?'											, ; //X1_PERGUNT
	'¿Procedimiento Calc?'														, ; //X1_PERSPA
	'Payroll Type ?'														, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Roteiro()'														, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRY'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHROTEIR.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER044CHI'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Ano ?'																	, ; //X1_PERGUNT
	'¿Año ?'																, ; //X1_PERSPA
	'Year ?'																, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	4																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .and. &(ReadVar())>0'										, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER044CHI03.'														, ; //X1_HELP
	'9999'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER044CHI'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Mês ?'																	, ; //X1_PERGUNT
	'¿Mes ?'																, ; //X1_PERSPA
	'Month ?'																, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .and. &(ReadVar())>0 .AND. &(ReadVar())<13'					, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER044CHI04.'														, ; //X1_HELP
	'99'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER044CHI'															, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Tipo de Relatório ?'													, ; //X1_PERGUNT
	'¿Tipo de Informe ?'													, ; //X1_PERSPA
	'Report Type ?'															, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	'NaoVazio()'															, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	'Total Geral I'															, ; //X1_DEF01
	'Total General I'														, ; //X1_DEFSPA1
	'General Total I'														, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Detalhe por INS'														, ; //X1_DEF02
	'Detalle por Ins'														, ; //X1_DEFSPA2
	'Detail by INS'															, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Inst, Empr, Con'														, ; //X1_DEF03
	'Inst, Empl, Con'														, ; //X1_DEFSPA3
	'Inst, Comp, Con'														, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER044CHI05.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER044CHI'															, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Tipo de Instituição ?'													, ; //X1_PERGUNT
	'¿Tipo de Institucion ?'												, ; //X1_PERSPA
	'Institution Type ?'													, ; //X1_PERENG
	'MV_CH6'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	3																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	'NaoVazio()'															, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	'AFP'																	, ; //X1_DEF01
	'AFP'																	, ; //X1_DEFSPA1
	'AFP'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'ISAPRE'																, ; //X1_DEF02
	'ISAPRE'																, ; //X1_DEFSPA2
	'ISAPRE'																, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'INP'																	, ; //X1_DEF03
	'INP'																	, ; //X1_DEFSPA3
	'INP'																	, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'MÚTUO'																	, ; //X1_DEF04
	'MUTUAL'																, ; //X1_DEFSPA4
	'MUTUAL'																, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	'CCAF'																	, ; //X1_DEF05
	'CCAF'																	, ; //X1_DEFSPA5
	'CCAF'																	, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER044CHI06.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
	aAdd( aSX1, { ;
	'GPER044CHI'															, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Todas las Instituciones?'													, ; //X1_PERGUNT
	'¿Todas las Instituciones?'												, ; //X1_PERSPA
	'¿Todas las Instituciones?'													, ; //X1_PERENG
	'MV_CH7'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	2																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	'NaoVazio()'															, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	'No'																	, ; //X1_DEF01
	'No'																	, ; //X1_DEFSPA1
	'No'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Si'																, ; //X1_DEF02
	'Si'																, ; //X1_DEFSPA2
	'Si'																, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																	, ; //X1_DEF03
	''																	, ; //X1_DEFSPA3
	''																	, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																	, ; //X1_DEF04
	''																, ; //X1_DEFSPA4
	''																, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																	, ; //X1_DEF05
	''																	, ; //X1_DEFSPA5
	''																	, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER044CHI07.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GPR032CHI
//

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Processo ?'															, ; //X1_PERGUNT
	'¿Proceso ?'															, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01)'													, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCJ'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Tipo de procedimento ?'												, ; //X1_PERGUNT
	'¿Tipo Procedimiento ?'													, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Roteiro()'														, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRY'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Periodo ?'																, ; //X1_PERGUNT
	'¿Periodo ?'															, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01 + mv_par02 + mv_par03)'							, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCH'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'No. Pagamento ?'														, ; //X1_PERGUNT
	'¿No. Pago ?'															, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpr040Valid(mv_par01 + mv_par02 + mv_par03)'							, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCH01'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'De filial ?'															, ; //X1_PERGUNT
	'¿De Sucursal ?'														, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'033'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Até filial ?'															, ; //X1_PERGUNT
	'¿A Sucursal ?'															, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'033'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'De centro de custo ?'													, ; //X1_PERGUNT
	'¿De Centro de Costo ?'													, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	9																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SI3'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'004'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Até centro de custo ?'													, ; //X1_PERGUNT
	'¿A Centro de Costo ?'													, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	9																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SI3'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'004'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'De matrícula ?'														, ; //X1_PERGUNT
	'¿De Matricula ?'														, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR09'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Até matrícula ?'														, ; //X1_PERGUNT
	'¿A Matricula ?'														, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR10'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'De nome ?'																, ; //X1_PERGUNT
	'¿De Nombre ?'															, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	30																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR11'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''										, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'12'																	, ; //X1_ORDEM
	'Até nome ?'															, ; //X1_PERGUNT
	'¿A Nombre ?'															, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	30																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR12'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''											, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'13'																	, ; //X1_ORDEM
	'De chapa ?'															, ; //X1_PERGUNT
	'¿De Chapa ?'															, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR13'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'14'																	, ; //X1_ORDEM
	'Até chapa ?'															, ; //X1_PERGUNT
	'¿A Chapa ?'															, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR14'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'15'																	, ; //X1_ORDEM
	'Situações a imp. ?'													, ; //X1_PERGUNT
	'¿Situaciones a Imp. ?'													, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fSituacao'																, ; //X1_VALID
	'MV_PAR15'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'16'																	, ; //X1_ORDEM
	'Categorias a imp. ?'													, ; //X1_PERGUNT
	'¿Categorias a Imp. ?'													, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fCategoria'															, ; //X1_VALID
	'MV_PAR16'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''															, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'17'																	, ; //X1_ORDEM
	'Imp. detalhe cabeçalho ?'												, ; //X1_PERGUNT
	'¿Tipo Total? ?'												, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR17'																, ; //X1_VAR01
	'Vertical'																, ; //X1_DEF01
	'Vertical'																, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Horizontal'																	, ; //X1_DEF02
	'Horizontal'																	, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
aAdd( aSX1, { ;
	'GPR032CHI'																, ; //X1_GRUPO
	'18'																	, ; //X1_ORDEM
	'Versión a Imprimir?'												, ; //X1_PERGUNT
	'¿Versión a Imprimir?'												, ; //X1_PERSPA
	'Versión a Imprimir?'																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR18'																, ; //X1_VAR01
	'11.3 o superior'																, ; //X1_DEF01
	'11.3 o superior'																, ; //X1_DEFSPA1
	'11.3 o superior'																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Anterior a 11.3'																	, ; //X1_DEF02
	'Anterior a 11.3'																	, ; //X1_DEFSPA2
	'Anterior a 11.3'																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GPEA210
//

aAdd( aSX1, { ;
	'GPA210'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Archivo'																, ; //X1_PERGUNT
	'Archivo'																, ; //X1_PERSPA
	'Archivo'																, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DIR'																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
aAdd( aSX1, { ;
	'GPEA210'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Codigo ?'																, ; //X1_PERGUNT
	'¿Codigo ?'																, ; //X1_PERSPA
	'Code ?'																, ; //X1_PERENG
	'mv_ch2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'CHKX02(MV_PAR02)'														, ; //X1_VALID
	'mv_par02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'X02'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEA210'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Totaliza Lancamentos ?'												, ; //X1_PERGUNT
	'¿Totaliza Asientos ?'													, ; //X1_PERSPA
	'Total Entries ?'														, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	2																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par03'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Nao'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEA210'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Situações ?'															, ; //X1_PERGUNT
	'¿Situaciones ?'														, ; //X1_PERSPA
	'Statuses ?'															, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fSituacao'																, ; //X1_VALID
	'mv_par04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHSITUA.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEA210'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Processo ?'															, ; //X1_PERGUNT
	'¿Proceso ?'															, ; //X1_PERSPA
	'Process ?'																, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpem020VldPrc() .and. Gpm020SetVar()'									, ; //X1_VALID
	'mv_par05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCJ'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHPRO.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEA210'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Periodo ?'																, ; //X1_PERGUNT
	'¿Periodo ?'															, ; //X1_PERSPA
	'Period ?'																, ; //X1_PERENG
	'MV_CH6'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .and. Gpem020Per(1, MV_PAR06,,"CPERIODO")'			, ; //X1_VALID
	'mv_par06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCH'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHPER.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEA210'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Nro. Pagamento ?'														, ; //X1_PERGUNT
	'¿Nro. Pago ?'															, ; //X1_PERSPA
	'Payment number ?'														, ; //X1_PERENG
	'MV_CH7'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpem020Per(2, MV_PAR06,MV_PAR07,"MV_PAR08")'							, ; //X1_VALID
	'mv_par07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCH01'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHNPA.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPEA210'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Roteiro Calculo ?'														, ; //X1_PERGUNT
	'¿Proced. de Calculo ?'													, ; //X1_PERSPA
	'Calculation procedure ?'												, ; //X1_PERENG
	'MV_CH8'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Gpem020Rot(MV_PAR05, MV_PAR06,MV_PAR07,"MV_PAR08")'					, ; //X1_VALID
	'mv_par08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRY'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHROT.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL


//
// Perguntas GPWORD
//

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Filial De ?'															, ; //X1_PERGUNT
	'¿De Sucursal ?'														, ; //X1_PERSPA
	'From Branch ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'XM0'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'033'																	, ; //X1_GRPSXG
	'.RHFILDE.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Filial Ate ?'															, ; //X1_PERGUNT
	'¿A Sucursal ?'															, ; //X1_PERSPA
	'To Branch ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'XM0'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'033'																	, ; //X1_GRPSXG
	'.RHFILAT.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Centro de Custo De ?'													, ; //X1_PERGUNT
	'¿De Centro de Costo ?'													, ; //X1_PERSPA
	'From Cost Center ?'													, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	9																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'CTT'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'004'																	, ; //X1_GRPSXG
	'.RHCCDE.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Centro de Custo Ate ?'													, ; //X1_PERGUNT
	'¿A Centro de Costo ?'													, ; //X1_PERSPA
	'To Cost Center ?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	9																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'CTT'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'004'																	, ; //X1_GRPSXG
	'.RHCCAT.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Matricula De ?'														, ; //X1_PERGUNT
	'¿De Matricula ?'														, ; //X1_PERSPA
	'From Registration ?'													, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHMATD.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Matricula Ate ?'														, ; //X1_PERGUNT
	'¿A Matricula ?'														, ; //X1_PERSPA
	'To Registration ?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHMATA.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Nome De ?'																, ; //X1_PERGUNT
	'¿De Nombre ?'															, ; //X1_PERSPA
	'From Name ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	40																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHNOMED.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Nome Ate ?'															, ; //X1_PERGUNT
	'¿A Nombre ?'															, ; //X1_PERSPA
	'Name To ?'																, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	40																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''								, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHNOMEA.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Turno De ?'															, ; //X1_PERGUNT
	'¿De Turno ?'															, ; //X1_PERSPA
	'From Shift ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR09'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SR6'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHTURDE.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Turno Ate ?'															, ; //X1_PERGUNT
	'¿A Turno ?'															, ; //X1_PERSPA
	'To Shift ?'															, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR10'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SR6'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHTURAT.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'Funçao De ?'															, ; //X1_PERGUNT
	'¿De Funcion ?'															, ; //X1_PERSPA
	'From Position ?'														, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR11'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRJ'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHFUNCD.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'12'																	, ; //X1_ORDEM
	'Funçao Ate ?'															, ; //X1_PERGUNT
	'¿A Funcion ?'															, ; //X1_PERSPA
	'To Position ?'															, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR12'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRJ'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHFUNCA.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'13'																	, ; //X1_ORDEM
	'Sindicato De ?'														, ; //X1_PERGUNT
	'¿De Sindicato ?'														, ; //X1_PERSPA
	'From Union ?'															, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR13'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCE'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHSINDID.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'14'																	, ; //X1_ORDEM
	'Sindicato Ate ?'														, ; //X1_PERGUNT
	'¿A Sindicato ?'														, ; //X1_PERSPA
	'To Union ?'															, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR14'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCE'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHSINDIA.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'15'																	, ; //X1_ORDEM
	'Admissao De ?'															, ; //X1_PERGUNT
	'¿De Admision ?'														, ; //X1_PERSPA
	'From Adimission ?'														, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR15'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'16'																	, ; //X1_ORDEM
	'Admissao Ate ?'														, ; //X1_PERGUNT
	'¿A Admision ?'															, ; //X1_PERSPA
	'To Admission ?'														, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR16'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'17'																	, ; //X1_ORDEM
	'Situações  a Impr. ?'													, ; //X1_PERGUNT
	'¿Situaciones a Impr ?'													, ; //X1_PERSPA
	'Status to Print ?'														, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fSituacao'																, ; //X1_VALID
	'MV_PAR17'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHSITUA.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'18'																	, ; //X1_ORDEM
	'Categorias a Impr. ?'													, ; //X1_PERGUNT
	'¿Categorias a Impr. ?'													, ; //X1_PERSPA
	'Categories to Print ?'													, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fCategoria'															, ; //X1_VALID
	'MV_PAR18'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''															, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHCATEG.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'19'																	, ; //X1_ORDEM
	'Texto Livre 01 ?'														, ; //X1_PERGUNT
	'¿Texto Libre 01 ?'														, ; //X1_PERSPA
	'Free Text 01 ?'														, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	40																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR19'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'< Texto Livre 01 >'													, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'20'																	, ; //X1_ORDEM
	'Texto Livre 02 ?'														, ; //X1_PERGUNT
	'¿Texto Libre 02 ?'														, ; //X1_PERSPA
	'Free Text 02 ?'														, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	40																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR20'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'< Texto Livre 02 >'													, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'21'																	, ; //X1_ORDEM
	'Texto Livre 03 ?'														, ; //X1_PERGUNT
	'¿Texto Libre 03 ?'														, ; //X1_PERSPA
	'Free Text 03 ?'														, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	40																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR21'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'< Texto Livre 03 >'													, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'22'																	, ; //X1_ORDEM
	'Texto Livre 04 ?'														, ; //X1_PERGUNT
	'¿Texto Libre 04 ?'														, ; //X1_PERSPA
	'Free Text 04 ?'														, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	40																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR22'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'< Texto Livre 04 >'													, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'23'																	, ; //X1_ORDEM
	'Nro. Copias ?'															, ; //X1_PERGUNT
	'¿Numero Copias ?'														, ; //X1_PERSPA
	'CopyNumber ?'															, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'naovazio'																, ; //X1_VALID
	'MV_PAR23'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'24'																	, ; //X1_ORDEM
	'Ordem de Impressao ?'													, ; //X1_PERGUNT
	'¿Orden de Impresion ?'													, ; //X1_PERSPA
	'Printing Order ?'														, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR24'																, ; //X1_VAR01
	'Matricula'																, ; //X1_DEF01
	'Matricula'																, ; //X1_DEFSPA1
	'Registration'															, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Centro de Custo'														, ; //X1_DEF02
	'Centro de Costo'														, ; //X1_DEFSPA2
	'Cost Center'															, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Nome'																	, ; //X1_DEF03
	'Nombre'																, ; //X1_DEFSPA3
	'Name'																	, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'Turno'																	, ; //X1_DEF04
	'Turno'																	, ; //X1_DEFSPA4
	'Shift'																	, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	'Admissao'																, ; //X1_DEF05
	'Admision'																, ; //X1_DEFSPA5
	'Admission'																, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'25'																	, ; //X1_ORDEM
	'Arquivo do Word ?'														, ; //X1_PERGUNT
	'¿Archivo de Word ?'													, ; //X1_PERSPA
	'Word File ?'															, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	75																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fOpen_Word()'															, ; //X1_VALID
	'MV_PAR25'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'd:\gpetersf.dot'														, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'26'																	, ; //X1_ORDEM
	'Verific.Carga Familiar?'												, ; //X1_PERGUNT
	'¿Verific.Carga Familiar?'												, ; //X1_PERSPA
	'Verific.Carga Familiar?'												, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	2																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR26'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Nao'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'27'																	, ; //X1_ORDEM
	'Tipo de Carga Familiar?'												, ; //X1_PERGUNT
	'¿Tipo de Carga Familiar?'												, ; //X1_PERSPA
	'Tipo de Carga Familiar?'												, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'if(MV_PAR26==1,NAOVAZIO(),.T.)'										, ; //X1_VALID
	'MV_PAR27'																, ; //X1_VAR01
	'Simple'																, ; //X1_DEF01
	'Simple'																, ; //X1_DEFSPA1
	'Simple'																, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Maternal'																, ; //X1_DEF02
	'Maternal'																, ; //X1_DEFSPA2
	'Maternal'																, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Invalidez'																, ; //X1_DEF03
	'Invalidez'																, ; //X1_DEFSPA3
	'Invalidez'																, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'No Carga'																, ; //X1_DEF04
	'No Carga'																, ; //X1_DEFSPA4
	'No Carga'																, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	'Solo cargas'															, ; //X1_DEF05
	'Solo cargas'															, ; //X1_DEFSPA5
	'Solo carga'															, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'XC'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'28'																	, ; //X1_ORDEM
	'Impressao ?'															, ; //X1_PERGUNT
	'¿Impresion ?'															, ; //X1_PERSPA
	'Printing ?'															, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	2																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR28'																, ; //X1_VAR01
	'Impressora'															, ; //X1_DEF01
	'Impresora'																, ; //X1_DEFSPA1
	'Printer'																, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Arquivo'																, ; //X1_DEF02
	'Archivo'																, ; //X1_DEFSPA2
	'File'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPWORD'																, ; //X1_GRUPO
	'29'																	, ; //X1_ORDEM
	'Arquivo Saida ?'														, ; //X1_PERGUNT
	'¿Archivo Salida ?'														, ; //X1_PERSPA
	'Output File ?'															, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	40																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR29'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'C:\dependientes.docx'													, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DIR'																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GP190RF4
//

aAdd( aSX1, { ;
	'GP190RF4'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Filial ?'																, ; //X1_PERGUNT
	'¿Sucursal ?'															, ; //X1_PERSPA
	'Branch ?'																, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_FILIAL'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''														, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'XM0'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHFILIAL.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GP190RF4'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Centro de Custo ?'														, ; //X1_PERGUNT
	'¿Centro de Costo ?'													, ; //X1_PERSPA
	'Cost Center ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	9																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_CC'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'CTT'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'004'																	, ; //X1_GRPSXG
	'.RHCCUSTO.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GP190RF4'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Matrícula ?'															, ; //X1_PERGUNT
	'¿Matricula ?'															, ; //X1_PERSPA
	'Enrollment ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''														, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHMATRIC.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GP190RF4'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Nome ?'																, ; //X1_PERGUNT
	'¿Nombre ?'																, ; //X1_PERSPA
	'Name ?'																, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_NOME'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHNOME.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GP190RF4'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'C.C. em Outra Pag. ?'													, ; //X1_PERGUNT
	'¿C.C. en Otra Pag. ?'													, ; //X1_PERSPA
	'CC in other paym. ?'													, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	'NaoVazio()'															, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Não'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHBRKCC.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GP190RF4'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Período De ?'															, ; //X1_PERGUNT
	'¿De Periodo ?'															, ; //X1_PERSPA
	'Period from ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GP190R06.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GP190RF4'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Período Até ?'															, ; //X1_PERGUNT
	'¿A Periodo ?'															, ; //X1_PERSPA
	'Period to ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio()'															, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GP190R07.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GP190RF4'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Tipo de Relatório ?'													, ; //X1_PERGUNT
	'¿Tipo de Informe ?'													, ; //X1_PERSPA
	'Tp of report ?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	'Exame Médico'															, ; //X1_DEF01
	'Examen Medico'															, ; //X1_DEFSPA1
	'Medical Exam'															, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Vencto Contrato'														, ; //X1_DEF02
	'Vencto Contrato'														, ; //X1_DEFSPA2
	'Vencto Contrato'														, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GP190R08.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GP190RF4'																, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Situações ?'															, ; //X1_PERGUNT
	'¿Situaciones ?'														, ; //X1_PERSPA
	'Situations ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fSituacao()'															, ; //X1_VALID
	'MV_PAR09'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHSITUA.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GP190RF4'																, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Categorias ?'															, ; //X1_PERGUNT
	'¿Categorias ?'															, ; //X1_PERSPA
	'Categories ?'															, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fCategoria()'															, ; //X1_VALID
	'MV_PAR10'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''															, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.RHCATEG.'																, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GP190RF4'																, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'Selecao de Processos ?'												, ; //X1_PERGUNT
	'¿Seleccion de Procesos ?'												, ; //X1_PERSPA
	'Selection of the processes ?'											, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	50																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fListProc()'															, ; //X1_VALID
	'MV_PAR11'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GP190R11.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Atualizando dicionário
//

nPosPerg:= aScan( aEstrut, "X1_GRUPO"   )
nPosOrd := aScan( aEstrut, "X1_ORDEM"   )
nPosTam := aScan( aEstrut, "X1_TAMANHO" )
nPosSXG := aScan( aEstrut, "X1_GRPSXG"  )

oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX1[nI][nPosSXG]  )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX1[nI][nPosSXG] ) )
			If aSX1[nI][nPosTam] <> SXG->XG_SIZE
				aSX1[nI][nPosTam] := SXG->XG_SIZE
				cTexto += "O tamanho da pergunta " + aSX1[nI][nPosPerg] + " / " + aSX1[nI][nPosOrd] + " NÃO atualizado e foi mantido em [" + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				"   por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF 
			EndIf
		EndIf
	EndIf

	oProcess:IncRegua2( "Atualizando perguntas..." )

	If !SX1->( dbSeek( PadR( aSX1[nI][nPosPerg], nTam1 ) + PadR( aSX1[nI][nPosOrd], nTam2 ) ) )
		cTexto += "Pergunta Criada. Grupo/Ordem " + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] + CRLF 
		RecLock( "SX1", .T. )
	Else
		cTexto += "Pergunta Alterada. Grupo/Ordem " + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] + CRLF 
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

cTexto += CRLF + "Final da Atualização" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF 

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  15/04/2015
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp(CTEXTO)
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto += "Ínicio da Atualização" + " " + "Helps de Campos" + CRLF 


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )


aHlpSpa:={}
aadd(aHlpSpa,"Informe la cantidad de dias habiles del")
aadd(aHlpSpa,"periodo.                               ")
PutHelp("PRCH_DIAUTI",aHlpSpa,aHlpSpa,aHlpSpa,.t.)
cTexto+= "Atualizado o Help do campo "+"RCH_DIAUTI" 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el Periodo de Reliquidación    ")
aadd(aHlpSpa," principal al que pertenece este.      ")
PutHelp("PRCH_PERREL",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCH_PERREL" 
aHlpSpa:={}
aadd(aHlpSpa,"Indicar el criterio para el pago de la ")
aadd(aHlpSpa," Gratificación Legal, 1=ConTope, aplica el ") 
aadd(aHlpSpa," Tope Legal ; 2=Sin Tope Aplica el % sin tope;")
aadd(aHlpSpa," 3=Tope Fijo Todos a todo el personal paga el tope legal;")
aadd(aHlpSpa," 4=Anual, no se paga mensualmente, se paga en una nomina anual.")
PutSX1Help("PRCJ_TOPEGR",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_TIPOGR" 
aHlpSpa:={}
aadd(aHlpSpa,"Porcentaje a pagar de Gratificación Legal en cada periodo (25%) ")
PutHelp("PRCJ_PORCGR",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_PORCGR" 
aHlpSpa:={}
aadd(aHlpSpa,"Tope Legal Gratificación Legal ")
PutHelp("PRCJ_TOPEGR",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_TOPEGR" 
aHlpSpa:={}
aadd(aHlpSpa,"Tope Imponible Legal para concepto de Salud ")
PutHelp("PRCJ_TISAPR",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_TISAPR" 
aHlpSpa:={}
aadd(aHlpSpa,"Tope Imponible Legal para AFP ")
PutHelp("PRCJ_TPEAFP",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_TPEAFP" 
aHlpSpa:={}
aadd(aHlpSpa,"Indicar si la empresa paga los 3 días de la ")
aadd(aHlpSpa," Licencia que no paga la institución.    ")
PutHelp("PRCJ_SUBIEG",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_SUBIEG" 
aHlpSpa:={}
aadd(aHlpSpa,"Los días de vacaciones serán separados ")
aadd(aHlpSpa," del concepto de Sueldo, S=Si o N=No")
PutHelp("PRCJ_SEPVAC",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_SEPVAC"
aHlpSpa:={}
aadd(aHlpSpa,"Indica el numero de dias de cada       ")
aadd(aHlpSpa,"periodoque abarca el sueldo ordinario. ")
aadd(aHlpSpa,"Por     ejemplo, 7 dias para la semana,")
aadd(aHlpSpa,"10 dias para la decena, 15 dias para la")
aadd(aHlpSpa,"quincenay 30 dias para el mes.         ")
PutHelp("PRCJ_DIAPRO",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_DIAPRO" 
aHlpSpa:={}
aadd(aHlpSpa,"Tope APV para disminuir base tributable ")
PutHelp("PRCJ_TPEAPV",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_TPEAPV" 
aHlpSpa:={}
aadd(aHlpSpa,"Tope Imponible Legal para SIS ")
PutHelp("PRCJ_TPESIS",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_TPESIS" 
aHlpSpa:={}
aadd(aHlpSpa,"Tope Imponible Legal para Regimen Antiguo ")
PutHelp("PRCJ_TRGANT",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_TRGANT" 
aHlpSpa:={}
aadd(aHlpSpa,"Informe la clave de Mutual de la empresa ")
PutHelp("PRCJ_CCAF",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_CCAF" 
aHlpSpa:={}
aadd(aHlpSpa,"Informe la clave de Mutual de la empresa ")
PutHelp("PRCJ_MUTUAL",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_MUTUAL" 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el Codigo Movimiento Previred:    	")
aadd(aHlpSpa," 00=Sin Movimiento       ")
aadd(aHlpSpa," 04=Permiso Sin Goce     ")
aadd(aHlpSpa," 06=Accidente de trabajo ")
aadd(aHlpSpa," 11=Otros Ausentismos    ")
PutHelp("PRCM_TPIMSS",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCM_TPIMSS "  
aHlpSpa:={}
aadd(aHlpSpa,"Informe el numero de Contrato de las   ")
aadd(aHlpSpa," Aportaciones Voluntarias. ")
PutHelp("PRG1_CONTRA",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RG1_CONTRA" 
aHlpSpa:={}
aadd(aHlpSpa,"Obligatorio si el trabajador cotiza en ")
aadd(aHlpSpa," APVI, 1=Directo; 2=Indiceto Ver Tabla 12 Previred. ")
PutHelp("PRG1_FORPAG",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RG1_FORPAG" 
aHlpSpa:={}
aadd(aHlpSpa,"Indica el monto que no fue aplicado en el período")
aadd(aHlpSpa," anteror por no tener suficiente líquido de pago.")
PutHelp("PRG1_VNAOAP",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RG1_VNAOAP " 
aHlpSpa:={}
aadd(aHlpSpa,"En este campo debe ser tipeado:        ")
aadd(aHlpSpa,"Nombre completo del dependiente.       ")
PutHelp("PRB_NOME   ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RB_NOME   " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe la fecha en la que inicia la Carga Familiar")
PutHelp("PRB_FECINI ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RB_FECINI " 
aHlpSpa:={}
aadd(aHlpSpa,"En este campo debe ser tipeado:        ")
aadd(aHlpSpa,"Fecha de nacimiento del dependiente.   ")
PutHelp("PRB_DTNASC ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RB_DTNASC " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe la fecha de vencimiento de la carga.")
PutHelp("PRB_DTBAIXA",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RB_DTBAIXA " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe relación con los Grupos     ")
aadd(aHlpSpa," ocupacionales  para el Informe INE ")
PutHelp("PRJ_CVEINE ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RJ_CVEINE " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el nombre de la persona que    ")
aadd(aHlpSpa,"obtendra el beneficio.                 ")
PutHelp("PRQ_NOME   ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RQ_NOME   " 
aHlpSpa:={}
aadd(aHlpSpa,"Indicar el Banco donde se deposita al  ")
aadd(aHlpSpa,"empleado de acuerdo al código definido ")
aadd(aHlpSpa,"por la Superintendencia de Bancos e    ")
aadd(aHlpSpa,"Instituciones Financieras Chile.       ")
PutHelp("PRQ_BCODEPO",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RQ_BCODEPO" 
aHlpSpa:={}
aadd(aHlpSpa,"Indicar el Tipo de cuenta del Banco  ")
aadd(aHlpSpa,"donde se deposita al beneficiario.   ")
PutHelp("PRQ_TPCTADE",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RQ_TPCTADE" 
aHlpSpa:={}
aadd(aHlpSpa,"Informe la clave que le corresponde   ")
aadd(aHlpSpa," para el Informe para el INE          ")
PutHelp("PRV_CVEINE ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_CVEINE " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe S Si el concepto es afecto al ")
aadd(aHlpSpa," pago de Gratificación, N cuando No.  ")
PutHelp("PRV_GRALEG ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_GRALEG " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe:                               ")
aadd(aHlpSpa,"- S si el valor que consta en este     ")
aadd(aHlpSpa,"concepto formara parte del montaje de  ")
aadd(aHlpSpa,"labase de cálculo del I.R.             ")
aadd(aHlpSpa,"- N si el valor no se considera.       ")
PutHelp("PRV_IR     ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_IR     " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe:                               ")
aadd(aHlpSpa,"- S, si el valor constante en este    ")
aadd(aHlpSpa,"concepto ayudara a montar la base de   ")
aadd(aHlpSpa,"calculo del INSS                       ")
aadd(aHlpSpa,"- N, si no debera considerarse el     ")
aadd(aHlpSpa,"valor.                                 ")
PutHelp("PRV_INSS   ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_INSS   " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe S Si el concepto es afecto    ")
aadd(aHlpSpa,"a Cesantía, N cuando No.              ")
PutHelp("PRV_BSECES   ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_BSECES   " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe S Si el concepto es afecto a  ")
aadd(aHlpSpa," Seguro de Invalidez y Sobrevivencia, N cuando No.")
PutHelp("PRV_BSESIS   ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_BSESIS   "
aHlpSpa:={}
aadd(aHlpSpa,"Informe el tipo de concepto para el cálculo ")
aadd(aHlpSpa," de vacaciones en el Finiquito, 1 si es Fijo,")
aadd(aHlpSpa," 2 si es Variable o 3 si no forma parte del sueldo.")
PutHelp("PRV_TPOVAC   ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_TPOVAC   " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el tipo de concepto para el  ") 
aadd(aHlpSpa," cálculo Sueldo para Indemnización,  ") 
aadd(aHlpSpa," 1 si es Fijo, 2 si es Variable      ")
aadd(aHlpSpa," o 3 si no forma parte del sueldo.     ")
PutHelp("PRV_TPOFIN   ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_TPOFIN   "   
aHlpSpa:={}
aadd(aHlpSpa,"Informe el tipo de Institución,        ")
aadd(aHlpSpa," AFP, ISAPRE, INP, Mutual, CCAF        ")
PutHelp("PRV_TPOINS   ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_TPOINS   "
aHlpSpa:={}
aadd(aHlpSpa,"Informe el tipo de Institución,        ")
aadd(aHlpSpa," AFP, ISAPRE, INP, Mutual, CCAF        ")
PutHelp("PRV_OPEINS   ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_OPEINS   "
aHlpSpa:={}
aadd(aHlpSpa,"En este campo debe ser tipeado:        ")
aadd(aHlpSpa," S si el código que está siendo        ")
aadd(aHlpSpa,"creadose refiere a hora extra, N para  ")
aadd(aHlpSpa,"los   códigos que no son de hora extra.")
PutHelp("PRV_HE     ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_HE     " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe S Si el concepto es afecto     ")
aadd(aHlpSpa," a Semana Corrida, N cuando No.        ")
PutHelp("PRV_SEMCOR     ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_SEMCOR     " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe si el concepto se paga        ")
aadd(aHlpSpa," proporcional a los días trabajados o ")
aadd(aHlpSpa," se paga completo: S = Porporcional ; ")
aadd(aHlpSpa, " N = Se paga completo ")
PutHelp("PRV_PROPOR     ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_PROPOR     " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el tipo de concepto para el      ")
aadd(aHlpSpa," cálculo de pago Subsidio, 1 si es Fijo, ")
aadd(aHlpSpa," 2 si es Variable o 3 si no forma        ")
aadd(aHlpSpa," parte del sueldo.                       ")
PutHelp("PRV_TPOVAR     ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_TPOVAR     " 
aHlpSpa:={}
aadd(aHlpSpa,"Indique si el concepto forma base para  ")
aadd(aHlpSpa," el cálculo de sueldo para el pago de   ")
aadd(aHlpSpa," subsidio en una incapacidad.           ")
PutHelp("PRV_BSESDO ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_BSESDO " 

aHlpSpa:={}
aadd(aHlpSpa,"Informe el Tipo de Pago según Previred: ")
aadd(aHlpSpa,"01 Remuneraciones del mes;             ")
aadd(aHlpSpa," 02 Gratificaciones;                   ")
aadd(aHlpSpa,"03 Bono Ley de Modernización Empresas Públicas")
PutHelp("PRY_TPOPAGO   ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RY_TPOPAGO   " 
 

aHlpSpa:={}
aadd(aHlpSpa,"Digite el estado de la Localidad.      ")
PutHelp("PRGC_ESTADO",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RGC_ESTADO" 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el Barrio de la localidad.     ")
PutHelp("PRGC_BAIRRO",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RGC_BAIRRO" 
aHlpSpa:={}
aadd(aHlpSpa,"Seleccione  la Region del trabajador, ")
aadd(aHlpSpa," de acuerdo con la tabla 12 del SX5.")
PutHelp("PRGC_REGION ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RGC_REGION " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el factor de rebaja tributable ")
aadd(aHlpSpa," en el caso que la localidad se encuentre ")
aadd(aHlpSpa," en una Zona Extrema. Este factor tambien ")
aadd(aHlpSpa," indica a Vacacione que el trabajador se  ")
aadd(aHlpSpa," encuentra en Zona Extrema")
PutHelp("PRGC_PORCEN ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RGC_PORCEN " 
aHlpSpa:={}
aadd(aHlpSpa,"Indique la clave del centro de trabajo ")
aadd(aHlpSpa," donde está asignado el trabajdor      ")
PutHelp("PRA_KEYLOC ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_KEYLOC " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el tipo de trabajador según tabla 4 ")
aadd(aHlpSpa," de Equivalencias: 0=Activo (No Pensionado); ") 
aadd(aHlpSpa," 1=Pensionado y cotiza; 2 Pensionado y no cotiza;")
aadd(aHlpSpa,"  3 Activo > 65 años (nunca pensionado)     ")
PutHelp("PRA_TPOTRAB ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_TPOTRAB " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe la clave del Regimen Previsional ")
aadd(aHlpSpa," del trabajador:                         ")
aadd(aHlpSpa," 1=AFP;2=IPS (ExINP);                    ")
aadd(aHlpSpa," 3=Sin Institución Previsional           ")
PutHelp("PRA_REGIME ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_REGIME " 
aHlpSpa:={}
aadd(aHlpSpa,"Seleccione la Ciudad del trabajador ")
PutHelp("PRA_BAIRRO ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_BARRIO " 
aHlpSpa:={}
aadd(aHlpSpa,"Seleccione la Provincia del trajador, ")
aadd(aHlpSpa," de acuerdo a la tabla de Provincias  ")
PutHelp("PRA_ESTADO ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_ESTADO " 
aHlpSpa:={}
aadd(aHlpSpa,"Seleccione  la Region del trabajador")
PutHelp("PRA_REGION ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_REGION " 
aHlpSpa:={}
aadd(aHlpSpa,"Seleccione la Comuna del trabajador")
PutHelp("PRA_MUNICIP ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_MUNICIP " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe la Fecha de contratación Indefinida")
PutHelp("PRA_FECCONT ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_FECCONT " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe la fecha para la antigüedad para Vacaciones")
PutHelp("PRA_FECVAC ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_FECVAC " 
aHlpSpa:={}
aadd(aHlpSpa,"Indique el Tramo Familiar del trabajador ")
PutHelp("PRA_TRAMFAM ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_TRAMFAM " 
aHlpSpa:={}
aadd(aHlpSpa,"Indique el tipo de cuenta bancaria del trabajador ")
PutHelp("PRA_TPOCTA",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_TPOCTA " 
aHlpSpa:={}
aadd(aHlpSpa,"Indique la clave para indicar que el ")
aadd(aHlpSpa," deposito es mismo banco u otros bancos. ")
PutHelp("PRA_TDEPOC",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_TDEPOC " 
aHlpSpa:={}
aadd(aHlpSpa,"Modo de Cuenta Deposito.              ")
PutHelp("PRA_MDCTADE",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_MDCTADE"

aHlpSpa:={}
aadd(aHlpSpa,"Informe la AFP del empleado            ")
PutHelp("PRA_AFP    ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_AFP    " 
aHlpSpa:={}
aadd(aHlpSpa,"Obra social del empleado               ")
PutHelp("PRA_OBRASOC",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_OBRASOC" 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el plan pactado:             ")
aadd(aHlpSpa," 1. Solo Legal, 2. Legal + Adiciona, 3. Valor Total")
PutHelp("PRA_PLAN",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_PLAN" 

aHlpSpa:={}
aadd(aHlpSpa,"Informe el valor en pesos .          ")
aadd(aHlpSpa," del plan pactado o el porcentaje     ")
PutHelp("PRA_ISAVAL ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_ISAVAL " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el numero de contrato si está en  Isapre")
PutHelp("PRA_NUMFUN ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_NUMFUN " 
aHlpSpa:={}
aadd(aHlpSpa,"Informar el tipo de Seguro de Cesantia ")
aadd(aHlpSpa,"1 - Si                                 ")
aadd(aHlpSpa,"2 - Plazo Fijo                         ")
aadd(aHlpSpa,"3 - No                                 ")
PutHelp("PRA_SEGCESA",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_SEGCESA"  
aHlpSpa:={}
aadd(aHlpSpa,"Informe si el empleado recibe Semana Corrida o No. ")
PutHelp("PRA_SEMCOR",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_SEMCOR" 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el monto para Colación de acuerdo al criterio ")
PutHelp("PRA_COLACI",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_COLACI" 
aHlpSpa:={}
aadd(aHlpSpa,"Informe su es efecto a Seguro de Invalidez ")
aadd(aHlpSpa," y Sobrevivencia: S=Si, N=No            ")          
PutHelp("PRA_BSESIS",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_BSESIS"
aHlpSpa:={}
aadd(aHlpSpa,"Informe el monto para Colación de acuerdo al criterio ")  
PutHelp("PRA_MOVILI",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_MOVILI"
aHlpSpa:={}
aadd(aHlpSpa,"Informe el critero para pagar Movilización: ")
aadd(aHlpSpa," 1=Proporcional a los días trabajados;      ") 
aadd(aHlpSpa," 2=Monto diario por días hablies;           ")
aadd(aHlpSpa," 3=Monto Fijo;                              ") 
aadd(aHlpSpa," 4=Incidencia                          " )       
PutHelp("PRA_CRIMOVI",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_CRIMOVI"
aHlpSpa:={}
aadd(aHlpSpa,"Informe el critero para pagar Colación:  ")
aadd(aHlpSpa," 1=Proporcional a los días trabajados;  ")
aadd(aHlpSpa," 2=Monto diario por días hablies;       ")
aadd(aHlpSpa," 3=Monto Fijo;                          ")  
aadd(aHlpSpa," 4=Incidencia                          " )   
PutHelp("PRA_CRICOLA",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_CRICOLA"  
aHlpSpa:={}
aadd(aHlpSpa,"Indicar el Banco donde se deposita    ") 
aadd(aHlpSpa,"al empleado, de acuerdo al código     ")
aadd(aHlpSpa,"definido por la Superintendencia de   ") 
aadd(aHlpSpa,"Bancos e Instituciones Financieras    ")
aadd(aHlpSpa,"Chile.                                ")
PutHelp("PRA_BCOEMPL",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_BCOEMPL" 
aHlpSpa:={}
aadd(aHlpSpa,"Informe las UF del plan pactado       ")
aadd(aHlpSpa," cuando el plan es en UF               ")
PutHelp("PRA_ISAUF",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_ISAUF"
aHlpSpa:={}
aadd(aHlpSpa,"Informe El Correo de la Entidad que Declarante ")
PutHelp("PRCV_EMAIL",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCV_EMAIL" 
aHlpSpa:={}
aadd(aHlpSpa,"En este campo debe ser tipeado: Nombre ")
aadd(aHlpSpa,"del declarante.                 ")
PutHelp("PRCV_NOMFON",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCV_NOMFON" 
aHlpSpa:={}
aadd(aHlpSpa,"En este campo debe ser tipeado: El ")
aadd(aHlpSpa,"Rut del declarante.                   ")
PutHelp("PRCV_RFCFON",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCV_RFCFON" 
aHlpSpa:={}
aadd(aHlpSpa,"En este campo debe ser tipeado: el     ")
aadd(aHlpSpa,"Rut del que recibe la renta            ")
PutHelp("PRCV_RFC   ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCV_RFC   " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el Rut del representante legal.")
PutHelp("PRCV_RFCREP",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCV_RFCREP"  

aHlpSpa:={}
aadd(aHlpSpa,"Indicar si el concepto forma parte de  ")
aadd(aHlpSpa,"la base de sueldo para calculo de  ")
aadd(aHlpSpa,"la provisión de vacaciones. ")
PutHelp("PRV_REFFER ",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_REFFER "
aHlpSpa:={}
aadd(aHlpSpa,"Seleccione si el empleado cuenta    ")
aadd(aHlpSpa,"con Gratificación Legal             ")
PutHelp("PRA_GRALEG",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RA_GRALEG " 
aHlpSpa:={}
aadd(aHlpSpa,"Informe el tipo del valor de la retención ")
aadd(aHlpSpa," judicial, en Pesos o en UF                ")
PutHelp("PRQ_TPOVALR",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RQ_TPOVALR "  
aHlpSpa:={}
aadd(aHlpSpa,"Indique el tope de Indemnización en UFs    ")
PutHelp("PRCJ_TPINDE",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_TPINDE " 
aHlpSpa:={}
aadd(aHlpSpa,"Indique el tope de Años de servicio para   ")
aadd(aHlpSpa," el cálculo de la Indemnizaón.             ")
PutHelp("PRCJ_TPSERV",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_TPSERV "  
aHlpSpa:={}
aadd(aHlpSpa,"Indique el porcentaje de aumento que   	 ")
aadd(aHlpSpa," tendrán los trabajadores en la ejecución  ")
aadd(aHlpSpa," del Aumento por Porcentaje de Sueldo.     ")
PutHelp("PRCJ_PORAUM",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_PORAUM " 
aHlpSpa:={}
aadd(aHlpSpa,"Indique el tratamiento para los recibos donde ")
aadd(aHlpSpa," los descuentos sobrepasan el limite o generan ")
aadd(aHlpSpa," Neto negativo. 1 = Genera Concepto de Sobregiro ")
aadd(aHlpSpa," ó 2 = No Aplica el descuento y lo reserva para ")
aadd(aHlpSpa," el periodo siguiente.   ")
PutHelp("PRCJ_SOBNOA",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_SOBNOA "      
aHlpSpa:={}
aadd(aHlpSpa,"Indique monto mínimo del neto que pueden   ")
aadd(aHlpSpa," recibir los trabajadores.                 ")
PutHelp("PRCJ_NETO",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_NETO "  
aHlpSpa:={}
aadd(aHlpSpa,"Indique el porcentaje máximo de deducciones no ")
aadd(aHlpSpa," legales que se le pueden descontar al trabajador")
PutHelp("PRCJ_PORDED",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RCJ_PORDED "       
aHlpSpa:={}
aadd(aHlpSpa,"Indica si el campo es afecto al cálclo de días ")
aadd(aHlpSpa," pagados o no.")
PutHelp("PRV_REFPAG",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RV_REFPAG " 
aHlpSpa:={}
aadd(aHlpSpa,"Indica el monto que no fue aplicado en el período ")
aadd(aHlpSpa," anteror por no tener suficiente líquido de pago. ")
PutHelp("PRK_VNAOAPL",aHlpSpa,aHlpSpa,aHlpSpa,.t.) 
cTexto+= "Atualizado o Help do campo "+"RK_VNAOAPL " 
         
cTexto += CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF 
Return {}


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlpX1
Função de processamento da gravação dos Helps de Perguntas

@author TOTVS Protheus
@since  15/04/2015
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlpX1(CTEXTO)
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto += "Ínicio da Atualização" + " " + "Helps de Perguntas" + CRLF 


oProcess:IncRegua2( "Atualizando Helps de Perguntas ..." )

//
// Helps Perguntas GPA210
//
aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite el nombre del archivo que desea' )
aAdd( aHlpSpa, 'importar para los Asientos Mensuales.' )

PutHelp( "P.GPA21001.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPA21001" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe o Seleccione el codigo de la' )
aAdd( aHlpSpa, 'tabla de Importacion deseada, conforme' )
aAdd( aHlpSpa, 'lo definido en el Parametro 02.' )

PutHelp( "P.GPA21002.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPA21002" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione "Si", si desea sumar los' )
aAdd( aHlpSpa, 'valores en la importacion de variables' )
aAdd( aHlpSpa, 'yefectuar un asiento unico en el' )
aAdd( aHlpSpa, 'Movimiento Mensual, Aguinaldo o Valores' )
aAdd( aHlpSpa, 'Extras. Utilizado para casos en que' )
aAdd( aHlpSpa, 'hayamas de un asiento para una misma' )
aAdd( aHlpSpa, 'Matricula, Centro de costo y Recurso' )
aAdd( aHlpSpa, 'delmismo movimiento.' )
aAdd( aHlpSpa, 'Seleccione "No", si desea que no se' )
aAdd( aHlpSpa, 'totalicen los valores.' )

PutHelp( "P.GPA21003.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPA21003" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione "Si", si desea sumar los' )
aAdd( aHlpSpa, 'valores de la importacion a los' )
aAdd( aHlpSpa, 'asientosque ya existen.' )
aAdd( aHlpSpa, 'Seleccione "No", si no desea que' )
aAdd( aHlpSpa, 'se     sumen.' )

PutHelp( "P.GPA21004.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPA21004" 

//
// Helps Perguntas GPE020R
//
aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si totaliza por Sucursal /' )
aAdd( aHlpSpa, 'Unidadde Negocio / Empresa.' )

PutHelp( "P.GPE020R12.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPE020R12" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si desea imprimir Sucursal' )
aAdd( aHlpSpa, '/Unidad de Negocio / Empresa en otra' )
aAdd( aHlpSpa, 'pagina.' )

PutHelp( "P.GPE020R13.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPE020R13" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si desea imprimir el nombre de' )
aAdd( aHlpSpa, 'los empleados.' )

PutHelp( "P.GPE020R14.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPE020R14" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha de pago inicial.' )

PutHelp( "P.GPE020R15.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPE020R15" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha de pago final.' )

PutHelp( "P.GPE020R16.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPE020R16" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si desea imprimir Agencia en' )
aAdd( aHlpSpa, 'otra pagina.' )

PutHelp( "P.GPE020R17.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPE020R17" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si totaliza por Agencia - esa' )
aAdd( aHlpSpa, 'opcion solo sera valida cuando la' )
aAdd( aHlpSpa, 'impresion sea por Empleados.' )

PutHelp( "P.GPE020R18.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPE020R18" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si desea imprimir unicamente' )
aAdd( aHlpSpa, 'Empleados o solamente Beneficiarios o' )
aAdd( aHlpSpa, 'ambos.' )

PutHelp( "P.GPE020R20.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPE020R20" 

//
// Helps Perguntas GPER012COL
//
aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Indique el intervalo de sucursales de' )
aAdd( aHlpSpa, 'las que se genera el informe. Si esta' )
aAdd( aHlpSpa, 'enblanco, todos se generaran.' )

PutHelp( "P.GPER012COL01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER012COL01" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Indique el intervalo de matriculas de' )
aAdd( aHlpSpa, 'las que se genera el informe. Si esta' )
aAdd( aHlpSpa, 'enblanco, todos se generaran.' )

PutHelp( "P.GPER012COL02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER012COL02" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Indique el intervalo de centros de' )
aAdd( aHlpSpa, 'trabajo los que se genera el informe.' )
aAdd( aHlpSpa, 'Siesta en blanco, todos se generaran.' )

PutHelp( "P.GPER012COL03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER012COL03" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Indique el intervalo de centros de' )
aAdd( aHlpSpa, 'trabajo los que se genera el informe.' )
aAdd( aHlpSpa, 'Siesta en blanco, todos se generaran.' )

PutHelp( "P.GPER012COL04.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER012COL04" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Indique los procesos con los que el' )
aAdd( aHlpSpa, 'informe se generara. Si esta en blanco,' )
aAdd( aHlpSpa, 'se generara con todos los procesos.' )

PutHelp( "P.GPER012COL05.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER012COL05" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Indique el intervalo de procedimiento' )
aAdd( aHlpSpa, 'decalculo del que se genera el informe.' )

PutHelp( "P.GPER012COL06.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER012COL06" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Indique el periodo del que el informe' )
aAdd( aHlpSpa, 'segenerara.' )

PutHelp( "P.GPER012COL07.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER012COL07" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Indique el numero de pago del que el' )
aAdd( aHlpSpa, 'informe se generara. Si esta en blanco,' )
aAdd( aHlpSpa, 'se consideraran todos los numeros de' )
aAdd( aHlpSpa, 'pago.' )

PutHelp( "P.GPER012COL08.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER012COL08" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Indique las situaciones de las que el' )
aAdd( aHlpSpa, 'informe se generara.' )

PutHelp( "P.GPER012COL09.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER012COL09" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Indique si el informe se genera con' )
aAdd( aHlpSpa, 'todos los conceptos. En caso negativo' )
aAdd( aHlpSpa, 'significa que los conceptos que se' )
aAdd( aHlpSpa, 'deseaimprimir seran capturados.' )

PutHelp( "P.GPER012COL10.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER012COL10" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Indique si solo se imprimira el campo' )
aAdd( aHlpSpa, 'dehoras para cada concepto, el campo de' )
aAdd( aHlpSpa, 'valor o ambos.' )

PutHelp( "P.GPER012COL11.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER012COL11" 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Si no desea imprimir todos los' )
aAdd( aHlpSpa, 'conceptos, indique la lista de' )
aAdd( aHlpSpa, 'conceptosque imprimira.' )

PutHelp( "P.GPER012COL12.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER012COL12" 
//
// Helps Perguntas GPER025CHI
//
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el rango de Suscursales' )
PutHelp( "P.GPER025CHI01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER025CHI01" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el rango de Procesos  ' )
PutHelp( "P.GPER025CHI02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER025CHI02" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el ranto de matriculas a ' )
aAdd( aHlpSpa, 'incluir en el reporte.           ' )         
PutHelp( "P.GPER025CHI03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER025CHI03" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha de inicio para ' )
aAdd( aHlpSpa, 'el rango de fechas para generar ' ) 
aAdd( aHlpSpa, 'el Comprobante de Feriado.      ' )         
PutHelp( "P.GPER025CHI04.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER025CHI04" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha de fin para el ' )
aAdd( aHlpSpa, 'rango de fechas para generar el ' ) 
aAdd( aHlpSpa, 'Comprobante de Feriado.         ' )         
PutHelp( "P.GPER025CHI05.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER025CHI05" 
//
// Helps Perguntas GPER026CHI
//
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el rango de Suscursales' )
PutHelp( "P.GPER026CHI01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + ".GPER026CHI01." 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el rango de Procesos  ' )
PutHelp( "P.GPER026CHI02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER026CHI02" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el ranto de matriculas a ' )
aAdd( aHlpSpa, 'incluir en el reporte.           ' )         
PutHelp( "P.GPER026CHI03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER026CHI03" 
//
// Helps Perguntas GPER027CHI
//
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si desea considerar todos los  ' )
aAdd( aHlpSpa, 'conceptos para impresion del informe.  ' ) 
aAdd( aHlpSpa, 'Si se informa Si en esta opcion, se    ' )
aAdd( aHlpSpa, 'ignoraran automaticamente los conceptos' )  
aAdd( aHlpSpa, 'seleccionados en la pregunta anterior. ' )  
PutHelp( "P.GPER027CHI11.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + ".GPER027CHI11." 
//
// Helps Perguntas GPER028CHI
//
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Proceso            ' )
PutHelp( "P.GPER028CHI01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER028CHI01" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Tipo de Nómina     ' )
PutHelp( "P.GPER028CHI02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER028CHI02" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Periodo            ' )
PutHelp( "P.GPER028CHI03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER028CHI03" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el No. de Pago        ' )
PutHelp( "P.GPER028CHI04.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER028CHI04" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Rango de Matriculas' )
PutHelp( "P.GPER028CHI05.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER028CHI05" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la ubicación         ' )
aAdd( aHlpSpa, 'y el archivo a procesar      ' )
PutHelp( "P.GPER028CHI06.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER028CHI06" 
//
// Helps Perguntas GPER029CHI
//
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Proceso            ' )
PutHelp( "P.GPER029CHI01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER029CHI01" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Tipo de Nómina     ' )
PutHelp( "P.GPER029CHI02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER029CHI02" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Periodo Actual      ' )
PutHelp( "P.GPER029CHI03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER029CHI03" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el No. de Pago Actual  ' )
PutHelp( "P.GPER029CHI04.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER029CHI04"
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe Periodo a Comparar  ' )
PutHelp( "P.GPER029CHI05.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER029CHI05"
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el No. de Pago a Comparar  ' )
PutHelp( "P.GPER029CHI06.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER029CHI06"  
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Tipo de Informe.  ' )
PutHelp( "P.GPER029CHI07.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER029CHI07"  
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Centro de Costos.  ' )
PutHelp( "P.GPER029CHI08.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER029CHI08"
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe los Conceptos a Listar.  ' )
PutHelp( "P.GPER029CHI09.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER029CHI09"
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe los Cont. Conceptos a Listar  ' )
aAdd( aHlpSpa, 'Solo se utiliza si el Tipo de Informe ' )
aAdd( aHlpSpa, 'es AnalÍtico  ' )
PutHelp( "P.GPER029CHI10.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER029CHI10" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la Opción             ' )
aAdd( aHlpSpa, 'SI = Todos los conceptos      ' )
aAdd( aHlpSpa, 'No = Se concideran los conceptos indicados' )
aAdd( aHlpSpa, 'Solo se utiliza si el Tipo de ' )
aAdd( aHlpSpa, 'Informe es AnalÍtico          ' )
PutHelp( "P.GPER029CHI11.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER029CHI11"         
//
// Helps Perguntas GPER044CHI
//
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el año de proceso      ' )
PutHelp( "P.GPER044CHI03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER044CHI03" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el mes de proceso       ' )
PutHelp( "P.GPER044CHI04.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER044CHI04" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el tipo de informe      ' )
PutHelp( "P.GPER044CHI05.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER044CHI05"                      
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el tipo de Institucion  ' )
PutHelp( "P.GPER044CHI06.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER044CHI06"    
//
// Helps Perguntas GPER046CHI
//
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el rango de Suscursales    ' )
PutHelp( "P.GPER046CHI01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER046CHI01"
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Año de proceso          ' )
PutHelp( "P.GPER046CHI02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER046CHI02" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Mes de proceso          ' )
PutHelp( "P.GPER046CHI03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER046CHI03" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Tipo de Reporte,      ' )
aAdd( aHlpSpa, 'Secciones III y IV o  Sección V. ' )
PutHelp( "P.GPER046CHI04.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER046CHI04"    
//
// Helps Perguntas GPR032CHI
//
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Proceso            ' )
PutHelp( "P.GPR032CHI01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI01"
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Tipo de Procedimiento ' )
PutHelp( "P.GPR032CHI02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI02"   
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Periodo      ' )
PutHelp( "P.GPR032CHI03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI03" 
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el No. de Pago   ' )
PutHelp( "P.GPR032CHI04.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI04"
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la Suscursal Inicial    ' )
PutHelp( "P.GPR032CHI05.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI05"
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la Suscursal Final    ' )
PutHelp( "P.GPR032CHI06.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI06"
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la Centro de Costo Inical    ' )
PutHelp( "P.GPR032CHI07.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI07"
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la Centro de Costo Final  ' )
PutHelp( "P.GPR032CHI08.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI08"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Informe la Matricula Inicial      ' )
PutHelp( "P.GPR032CHI09.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI09"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Informe la Matricula Final      ' )
PutHelp( "P.GPR032CHI10.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI10"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Informe el Nombre Inicial      ' )
PutHelp( "P.GPR032CHI11.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI11"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Informe el Nombre Final        ' )
PutHelp( "P.GPR032CHI12.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI12"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Informe la Chapa Inicial      ' )
PutHelp( "P.GPR032CHI13.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI13"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Informe la Chapa Final        ' )
PutHelp( "P.GPR032CHI14.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI14"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Indique las situaciones con las que ' )
aAdd( aHlpSpa, 'el informe se generara.' )
PutHelp( "P.GPR032CHI15.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI15"
aHlpSpa := {}  
aadd(aHlpSpa,"Informe el codigo de la categoria del  ")
aadd(aHlpSpa,"trabajador                             ")
PutHelp( "P.GPR032CHI16.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI16"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Informe si desea imprimir       ' )
aAdd( aHlpSpa, 'el encabezado del Reporte       ' )
PutHelp( "P.GPR032CHI17.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPR032CHI17"


//Help de Preguntas GPER047CHI
aHlpSpa := {}  
aAdd( aHlpSpa, 'Se captura el rango de Sucursales    ' )
aAdd( aHlpSpa, ' que se deben incluir en el proceso. ' )
PutHelp( "P.GPER047CHI1.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER047CHI1"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Se captura el rango de Empleados     ' )
aAdd( aHlpSpa, ' que se deben incluir en el proceso. ' )
PutHelp( "P.GPER047CHI2.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER047CHI2"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Se captura el RUT del Declarante     ' )
aAdd( aHlpSpa, ' del que se generaran los Certificados. ' )
PutHelp( "P.GPER047CHI3.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER047CHI3"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Se digita el Año Base.                  ' )
aAdd( aHlpSpa, ' del que se generaran los Certificados. ' )
PutHelp( "P.GPER047CHI4.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER047CHI4"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Se digita la fecha que aparece en el certificado.' )
PutHelp( "P.GPER047CHI5.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER047CHI5"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Seleccionar el Orden.               ' )
PutHelp( "P.GPER047CHI6.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER047CHI6"

//Help de Preguntas GPER048CHI
aHlpSpa := {}  
aAdd( aHlpSpa, 'Se captura el rango de Sucursales    ' )
aAdd( aHlpSpa, ' que se deben incluir en el proceso. ' )
PutHelp( "P.GPER048CHI1.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER048CHI1"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Se captura el rango de Empleados     ' )
aAdd( aHlpSpa, ' que se deben incluir en el proceso. ' )
PutHelp( "P.GPER048CHI2.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER048CHI2"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Se captura el RUT del Declarante     ' )
aAdd( aHlpSpa, ' del que se generaran los Certificados. ' )
PutHelp( "P.GPER048CHI3.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER048CHI3"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Se digita el Año Base.                  ' )
aAdd( aHlpSpa, ' del que se generaran los Certificados. ' )
PutHelp( "P.GPER048CHI4.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER048CHI4"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Seleccionar el Orden.               ' )
PutHelp( "P.GPER048CHI5.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPER048CHI5"

//Help de Preguntas GPEM045CHI
aHlpSpa := {}  
aAdd( aHlpSpa, 'Informe el rango de Sucursales' )
PutHelp( "P.GPEM045CHI01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPEM045CHI01"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Informe el rango de Empleados' )
PutHelp( "P.GPEM045CHI02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPEM045CHI02"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Informe el RUT del Declarante' )
PutHelp( "P.GPEM045CHI03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPEM045CHI03"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Informe el Año Base           ' )
PutHelp( "P.GPEM045CHI04.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPEM045CHI04"
aHlpSpa := {}  
aAdd( aHlpSpa, 'Informe Ubicación del Archivo a Generar' )
PutHelp( "P.GPEM045CHI05.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GPEM045CHI05"

cTexto += CRLF + "Final da Atualização" + " " + "Helps de Perguntas" + CRLF + Replicate( "-", 128 ) + CRLF 

Return {}

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author TOTVS Protheus
@since  16/02/2015
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX9()
Local aEstrut   := {}
Local aSX9      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

AutoGrLog( "Ínicio da Atualização" + " SX9" + CRLF )

aEstrut := { "X9_DOM"    , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM" , "X9_EXPCDOM", "X9_PROPRI" , "X9_LIGDOM" , ;
             "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL" , "X9_VINFIL" , "X9_CHVFOR" , "X9_ENABLE" }


//
// Domínio CC2
//
aAdd( aSX9, { ;
	'CC2'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'B44'																	, ; //X9_CDOM
	'CC2_EST+CC2_CODMUN'													, ; //X9_EXPDOM
	'B44_MUNATE'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CC2'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'DA4'																	, ; //X9_CDOM
	'CC2_EST+CC2_CODMUN'													, ; //X9_EXPDOM
	'DA4_EST+DA4_CODMUN'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CC2'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'DX8'																	, ; //X9_CDOM
	'CC2_CODMUN'															, ; //X9_EXPDOM
	'DX8_COD_MU'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CC2'																	, ; //X9_DOM
	'014'																	, ; //X9_IDENT
	'NSZ'																	, ; //X9_CDOM
	'CC2_CODMUN'															, ; //X9_EXPDOM
	'NSZ_CMUNIC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CC2'																	, ; //X9_DOM
	'012'																	, ; //X9_IDENT
	'NUQ'																	, ; //X9_CDOM
	'CC2_CODMUN'															, ; //X9_EXPDOM
	'NUQ_CMUNIC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CC2'																	, ; //X9_DOM
	'013'																	, ; //X9_IDENT
	'NWU'																	, ; //X9_CDOM
	'CC2_CODMUN'															, ; //X9_EXPDOM
	'NWU_CMUNIC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CC2'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'NXH'																	, ; //X9_CDOM
	'CC2_CODMUN'															, ; //X9_EXPDOM
	'NXH_CODCID'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CC2'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'RCE'																	, ; //X9_CDOM
	'CC2_CODMUN'															, ; //X9_EXPDOM
	'RCE_MUNIC'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'N'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CC2'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'RGC'																	, ; //X9_CDOM
	'CC2_CODMUN'															, ; //X9_EXPDOM
	'RGC_MUNIC'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CC2'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'SA1'																	, ; //X9_CDOM
	'CC2_CODMUN'															, ; //X9_EXPDOM
	'A1_COD_MUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CC2'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'SC5'																	, ; //X9_CDOM
	'CC2_CODMUN'															, ; //X9_EXPDOM
	'C5_MUNPRES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CC2'																	, ; //X9_DOM
	'011'																	, ; //X9_IDENT
	'SRA'																	, ; //X9_CDOM
	'CC2_CODMUN'															, ; //X9_EXPDOM
	'RA_MUNICIP'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio RC2
//
aAdd( aSX9, { ;
	'RC2'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RC3'																	, ; //X9_CDOM
	'RC2_CODIGO'															, ; //X9_EXPDOM
	'RC3_CODIGO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RC3_SEQPAI<>'      ' AND #RC3_SEQPAI<>'000000'"						, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RC2'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'SRM'																	, ; //X9_CDOM
	'RC2_CODIGO'															, ; //X9_EXPDOM
	'RM_CODFOR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RC2'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'SRV'																	, ; //X9_CDOM
	'RC2_CODIGO'															, ; //X9_EXPDOM
	'RV_CODFOR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio RCA
//
aAdd( aSX9, { ;
	'RCA'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RC2'																	, ; //X9_CDOM
	'RCA_MNEMON'															, ; //X9_EXPDOM
	'RC2_RETURN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio RCB
//
aAdd( aSX9, { ;
	'RCB'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RCC'																	, ; //X9_CDOM
	'RCB_CODIGO'															, ; //X9_EXPDOM
	'RCC_CODIGO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCB'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'RI1'																	, ; //X9_CDOM
	'RCB_CODIGO'															, ; //X9_EXPDOM
	'RI1_TABELA'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCB'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RG1'																	, ; //X9_CDOM
	'RCB_CODIGO'															, ; //X9_EXPDOM
	'RG1_CODTAB'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio RCH
//
aAdd( aSX9, { ;
	'RCH'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RCI'																	, ; //X9_CDOM
	'RCH_PROCES+RCH_PER+RCH_NUMPAG+RCH_ROTEIR'								, ; //X9_EXPDOM
	'RCI_PROCES+RCI_PER+RCI_NUMPAG+RCI_ROTEIR'								, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCH'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'RCF'																	, ; //X9_CDOM
	'RCH_PER+RCH_PROCES+RCH_ROTEIR+RCH_MES+RCH_ANO'							, ; //X9_EXPDOM
	'RCF_PER+RCF_PROCES+RCF_ROTEIR+RCF_MES+RCF_ANO'							, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCH'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'SPN'																	, ; //X9_CDOM
	'RCH_PER'																, ; //X9_EXPDOM
	'PN_PERIODO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCH'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'SPL'																	, ; //X9_CDOM
	'RCH_PER'																, ; //X9_EXPDOM
	'PL_PERIODO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCH'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'SPI'																	, ; //X9_CDOM
	'RCH_PER'																, ; //X9_EXPDOM
	'PI_PERIODO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCH'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'SPB'																	, ; //X9_CDOM
	'RCH_PER'																, ; //X9_EXPDOM
	'PB_PERIODO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCH'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'SP8'																	, ; //X9_CDOM
	'RCH_PER'																, ; //X9_EXPDOM
	'P8_PERIODO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCH'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'SP5'																	, ; //X9_CDOM
	'RCH_PER'																, ; //X9_EXPDOM
	'P5_PERIODO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE
//
// Domínio RCE
//
aAdd( aSX9, { ;
	'RCE'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'RE0'																	, ; //X9_CDOM
	'RCE_CODIGO'															, ; //X9_EXPDOM
	'RE0_CODSIN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCE'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'RE0'																	, ; //X9_CDOM
	'RCE_CODIGO'															, ; //X9_EXPDOM
	'RE0_CODSIN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCE'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'RCT'																	, ; //X9_CDOM
	'RCE_CODIGO'															, ; //X9_EXPDOM
	'RCT_SIND'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCE'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'SRA'																	, ; //X9_CDOM
	'RCE_CODIGO'															, ; //X9_EXPDOM
	'RA_SINDICA'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio RCJ
//
aAdd( aSX9, { ;
	'RCJ'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RBT'																	, ; //X9_CDOM
	'RCJ_CODIGO'															, ; //X9_EXPDOM
	'RBT_PROCES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCJ'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'SP5'																	, ; //X9_CDOM
	'RCJ_CODIGO'															, ; //X9_EXPDOM
	'P5_PROCES'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCJ'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'SP8'																	, ; //X9_CDOM
	'RCJ_CODIGO'															, ; //X9_EXPDOM
	'P8_PROCES'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCJ'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'SPB'																	, ; //X9_CDOM
	'RCJ_CODIGO'															, ; //X9_EXPDOM
	'PB_PROCES'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCJ'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'SPC'																	, ; //X9_CDOM
	'RCJ_CODIGO'															, ; //X9_EXPDOM
	'PC_PROCES'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCJ'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'SPI'																	, ; //X9_CDOM
	'RCJ_CODIGO'															, ; //X9_EXPDOM
	'PI_PROCES'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCJ'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'SPL'																	, ; //X9_CDOM
	'RCJ_CODIGO'															, ; //X9_EXPDOM
	'PL_PROCES'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCJ'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'SPN'																	, ; //X9_CDOM
	'RCJ_CODIGO'															, ; //X9_EXPDOM
	'PN_PROCES'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCJ'																	, ; //X9_DOM
	'009'																	, ; //X9_IDENT
	'SRA'																	, ; //X9_CDOM
	'RCJ_CODIGO'															, ; //X9_EXPDOM
	'RA_PROCES'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RCJ'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RGB'																	, ; //X9_CDOM
	'RCJ_CODIGO'															, ; //X9_EXPDOM
	'RGB_PROCES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio RCM
//
aAdd( aSX9, { ;
	'RCM'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'SR8'																	, ; //X9_CDOM
	'RCM_TIPO'																, ; //X9_EXPDOM
	'R8_TIPOAFA'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio RF3
//
aAdd( aSX9, { ;
	'RF3'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RF4'																	, ; //X9_CDOM
	'RF3_JORN'																, ; //X9_EXPDOM
	'RF4_JORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RF4_JORN  <>'   '"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RF3'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'RF6'																	, ; //X9_CDOM
	'RF3_JORN'																, ; //X9_EXPDOM
	'RF6_JORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RF6_JORN  <>'   '"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio RF8
//
aAdd( aSX9, { ;
	'RF8'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RF4'																	, ; //X9_CDOM
	'RF8_HOR'																, ; //X9_EXPDOM
	'RF4_HOR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RF8'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'RF2'																	, ; //X9_CDOM
	'RF8_HOR'																, ; //X9_EXPDOM
	'RF2_HOR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RF2_HOR   <>'   '"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio RF9
//
aAdd( aSX9, { ;
	'RF9'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RF2'																	, ; //X9_CDOM
	'RF9_TIPO'																, ; //X9_EXPDOM
	'RF2_TIPOD'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RF2_TIPOD <>'   '"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'RF9'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'RF5'																	, ; //X9_CDOM
	'RF9_TIPO'																, ; //X9_EXPDOM
	'RF5_TIPO'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio RGC
//
aAdd( aSX9, { ;
	'RGC'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'SRA'																	, ; //X9_CDOM
	'RGC_KEYLOC'															, ; //X9_EXPDOM
	'RA_KEYLOC'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio SR8
//
aAdd( aSX9, { ;
	'SR8'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RCM'																	, ; //X9_CDOM
	'R8_TIPOAFA'															, ; //X9_EXPDOM
	'RCM_PD'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio SRA
//
aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'AE8'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'AE8_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'DA4'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'DA4_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'JAU'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JAU_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'JAJ'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JAJ_CODCOO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'JMO'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JMO_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'JDN'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JDN_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'JD9'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JD9_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'JD7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JD7_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'009'																	, ; //X9_IDENT
	'JCJ'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JCJ_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'010'																	, ; //X9_IDENT
	'JCN'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JCN_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'011'																	, ; //X9_IDENT
	'JCV'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JCV_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'012'																	, ; //X9_IDENT
	'JCY'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JCY_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'013'																	, ; //X9_IDENT
	'JCX'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JCX_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'014'																	, ; //X9_IDENT
	'JBW'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBW_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'015'																	, ; //X9_IDENT
	'JC7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JC7_CODPR2'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'016'																	, ; //X9_IDENT
	'JC7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JC7_CODPR3'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'017'																	, ; //X9_IDENT
	'JC7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JC7_CODPR4'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'018'																	, ; //X9_IDENT
	'JC7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JC7_CODPR5'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'019'																	, ; //X9_IDENT
	'JC7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JC7_CODPR6'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'020'																	, ; //X9_IDENT
	'JC7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JC7_CODPR7'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'021'																	, ; //X9_IDENT
	'JC7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JC7_CODPR8'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'022'																	, ; //X9_IDENT
	'JC7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JC7_CODPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'023'																	, ; //X9_IDENT
	'JBR'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBR_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'024'																	, ; //X9_IDENT
	'JBS'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBS_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'025'																	, ; //X9_IDENT
	'JBL'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBL_MATPR2'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'026'																	, ; //X9_IDENT
	'JBL'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBL_MATPR3'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'027'																	, ; //X9_IDENT
	'JBL'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBL_MATPR4'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'028'																	, ; //X9_IDENT
	'JBL'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBL_MATPR5'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'029'																	, ; //X9_IDENT
	'JBL'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBL_MATPR6'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'030'																	, ; //X9_IDENT
	'JBL'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBL_MATPR7'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'031'																	, ; //X9_IDENT
	'JBL'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBL_MATPR8'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'032'																	, ; //X9_IDENT
	'JBL'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBL_MATPRF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'033'																	, ; //X9_IDENT
	'JBH'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBH_CODIDE'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#JBH_TIPSOL='1'"														, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'034'																	, ; //X9_IDENT
	'JBJ'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'JBJ_MATRES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'035'																	, ; //X9_IDENT
	'N22'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'N22_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'036'																	, ; //X9_IDENT
	'RF6'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RF6_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RF6_MAT   <>'      '"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'037'																	, ; //X9_IDENT
	'RF0'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RF0_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'038'																	, ; //X9_IDENT
	'RF7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RF7_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RF7_MAT   <>'      '"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'039'																	, ; //X9_IDENT
	'RH3'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RH3_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'040'																	, ; //X9_IDENT
	'SA3'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'A3_NUMRA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'041'																	, ; //X9_IDENT
	'RC9'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RC9_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'042'																	, ; //X9_IDENT
	'RCL'																	, ; //X9_CDOM
	'RA_POSTO'																, ; //X9_EXPDOM
	'RCL_POSTO'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'043'																	, ; //X9_IDENT
	'RC1'																	, ; //X9_CDOM
	'RA_FILIAL+RA_MAT'														, ; //X9_EXPDOM
	'RC1_FILTIT+RC1_MAT'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'044'																	, ; //X9_IDENT
	'RC6'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RC6_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'045'																	, ; //X9_IDENT
	'RC7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RC7_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'046'																	, ; //X9_IDENT
	'RC8'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RC8_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'047'																	, ; //X9_IDENT
	'RB7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RB7_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'048'																	, ; //X9_IDENT
	'RBI'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RBI_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RBI_MAT   <>'      '"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'049'																	, ; //X9_IDENT
	'RAJ'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RAJ_MATAVA'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'050'																	, ; //X9_IDENT
	'RAI'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RAI_MATAVA'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'051'																	, ; //X9_IDENT
	'RAF'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RAF_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'052'																	, ; //X9_IDENT
	'RAQ'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RAQ_CODMAT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'053'																	, ; //X9_IDENT
	'RA7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RA7_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'054'																	, ; //X9_IDENT
	'RAA'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RAA_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'055'																	, ; //X9_IDENT
	'RA8'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RA8_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'056'																	, ; //X9_IDENT
	'RAC'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RAC_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'057'																	, ; //X9_IDENT
	'RA3'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RA3_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'058'																	, ; //X9_IDENT
	'RA4'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RA4_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'059'																	, ; //X9_IDENT
	'RCU'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RCU_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'060'																	, ; //X9_IDENT
	'SR2'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'R2_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'061'																	, ; //X9_IDENT
	'SR1'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'R1_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'062'																	, ; //X9_IDENT
	'SR0'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'R0_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'063'																	, ; //X9_IDENT
	'SR7'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'R7_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'064'																	, ; //X9_IDENT
	'SR8'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'R8_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'065'																	, ; //X9_IDENT
	'SR9'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'R9_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'066'																	, ; //X9_IDENT
	'SQR'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'QR_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'067'																	, ; //X9_IDENT
	'SQC'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'QC_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'068'																	, ; //X9_IDENT
	'SRD'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RD_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'069'																	, ; //X9_IDENT
	'SRK'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RK_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'070'																	, ; //X9_IDENT
	'SRB'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RB_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'071'																	, ; //X9_IDENT
	'SRB'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RB_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'072'																	, ; //X9_IDENT
	'SRF'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RF_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'073'																	, ; //X9_IDENT
	'SRG'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RG_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'074'																	, ; //X9_IDENT
	'SRH'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RH_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'075'																	, ; //X9_IDENT
	'SRS'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RS_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'076'																	, ; //X9_IDENT
	'SRZ'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RZ_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RZ_MAT    <>'zzzzzz'"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'077'																	, ; //X9_IDENT
	'ST1'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'T1_CODFUNC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#T1_TIPOFUN='S'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'078'																	, ; //X9_IDENT
	'SRT'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RT_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'079'																	, ; //X9_IDENT
	'SRQ'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RQ_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'080'																	, ; //X9_IDENT
	'SRP'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RP_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'081'																	, ; //X9_IDENT
	'SRO'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RO_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'082'																	, ; //X9_IDENT
	'SP2'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'P2_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'083'																	, ; //X9_IDENT
	'SP5'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'P5_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'084'																	, ; //X9_IDENT
	'SP8'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'P8_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'085'																	, ; //X9_IDENT
	'SPE'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PE_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'086'																	, ; //X9_IDENT
	'SPC'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PC_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'087'																	, ; //X9_IDENT
	'SPB'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PB_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'088'																	, ; //X9_IDENT
	'SPF'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PF_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'089'																	, ; //X9_IDENT
	'SPK'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PK_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'090'																	, ; //X9_IDENT
	'SPL'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PL_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'091'																	, ; //X9_IDENT
	'SPG'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PG_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'092'																	, ; //X9_IDENT
	'SPH'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PH_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'093'																	, ; //X9_IDENT
	'SPI'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PI_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'094'																	, ; //X9_IDENT
	'SQ8'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'Q8_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'095'																	, ; //X9_IDENT
	'SPY'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PY_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'096'																	, ; //X9_IDENT
	'SPS'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PS_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'097'																	, ; //X9_IDENT
	'SPT'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PT_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'098'																	, ; //X9_IDENT
	'SPN'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'PN_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'099'																	, ; //X9_IDENT
	'SN9'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'N9_MATRIC'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'100'																	, ; //X9_IDENT
	'TMJ'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TMJ_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'101'																	, ; //X9_IDENT
	'TLY'																	, ; //X9_CDOM
	'RA_FILIAL+RA_MAT'														, ; //X9_EXPDOM
	'TLY_FILMAT+TLY_MAT'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#TLY_MAT   <>'      '"													, ; //X9_CONDSQL
	'N'																		, ; //X9_USEFIL
	'N'																		, ; //X9_VINFIL
	'N'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'102'																	, ; //X9_IDENT
	'TM5'																	, ; //X9_CDOM
	'RA_FILIAL+RA_MAT'														, ; //X9_EXPDOM
	'TM5_FILFUN+TM5_MAT'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#TM5_MAT   <>'      '"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'103'																	, ; //X9_IDENT
	'TM0'																	, ; //X9_CDOM
	'RA_FILIAL+RA_MAT'														, ; //X9_EXPDOM
	'TM0_FILFUN+TM0_MAT'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#TM0_MAT   <>'      '"													, ; //X9_CONDSQL
	'N'																		, ; //X9_USEFIL
	'N'																		, ; //X9_VINFIL
	'N'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'104'																	, ; //X9_IDENT
	'TLI'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TLI_CODRES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#TLI_INDRES='2'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'105'																	, ; //X9_IDENT
	'TAN'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TAN_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'106'																	, ; //X9_IDENT
	'TO8'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TO8_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'107'																	, ; //X9_IDENT
	'TOC'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TOC_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'108'																	, ; //X9_IDENT
	'TNF'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TNF_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'109'																	, ; //X9_IDENT
	'TNI'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TNI_FUNRES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'110'																	, ; //X9_IDENT
	'TNI'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TNI_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'111'																	, ; //X9_IDENT
	'TNN'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TNN_MATRE1'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'112'																	, ; //X9_IDENT
	'TNN'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TNN_MATRE2'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'113'																	, ; //X9_IDENT
	'TNN'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TNN_PRESES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'114'																	, ; //X9_IDENT
	'TNN'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TNN_PRESID'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'115'																	, ; //X9_IDENT
	'TNN'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TNN_SECRET'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'116'																	, ; //X9_IDENT
	'TNN'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TNN_SECSES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'117'																	, ; //X9_IDENT
	'TNO'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TNO_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'118'																	, ; //X9_IDENT
	'TNQ'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TNQ_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'119'																	, ; //X9_IDENT
	'TNS'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TNS_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'120'																	, ; //X9_IDENT
	'TN6'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TN6_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'121'																	, ; //X9_IDENT
	'TQK'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TQK_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'122'																	, ; //X9_IDENT
	'TQL'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TQL_FUNFIM'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'123'																	, ; //X9_IDENT
	'TQL'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TQL_FUNINI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'124'																	, ; //X9_IDENT
	'TRV'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TRV_MATGER'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'125'																	, ; //X9_IDENT
	'TRV'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TRV_RESABE'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'126'																	, ; //X9_IDENT
	'TRM'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TRM_MATVIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'127'																	, ; //X9_IDENT
	'TSI'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TSI_MATRES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'128'																	, ; //X9_IDENT
	'TSJ'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TSJ_CODCON'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'129'																	, ; //X9_IDENT
	'TSJ'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TSJ_MATRES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'130'																	, ; //X9_IDENT
	'TSK'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TSK_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'131'																	, ; //X9_IDENT
	'TRS'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TRS_MATRES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'132'																	, ; //X9_IDENT
	'TRW'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TRW_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'021'																	, ; //X9_IDENT
	'AA1'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'AA1_CDFUNC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'022'																	, ; //X9_IDENT
	'BOM'																	, ; //X9_CDOM
	'RA_CODIGO'																, ; //X9_EXPDOM
	'BOM_MEDRSP'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'N'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'N'																		, ; //X9_USEFIL
	'N'																		, ; //X9_VINFIL
	'N'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'012'																	, ; //X9_IDENT
	'RGB'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RGB_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'020'																	, ; //X9_IDENT
	'RHT'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'RHT_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'013'																	, ; //X9_IDENT
	'SA1'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'A1_MATFUN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'014'																	, ; //X9_IDENT
	'SQD'																	, ; //X9_CDOM
	'RA_FILIAL+RA_MAT'														, ; //X9_EXPDOM
	'QD_FILPROC+QD_MATPROC'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'015'																	, ; //X9_IDENT
	'SQG'																	, ; //X9_CDOM
	'RA_FILIAL+RA_MAT'														, ; //X9_EXPDOM
	'QG_FILMAT+QG_MAT'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'016'																	, ; //X9_IDENT
	'SQS'																	, ; //X9_CDOM
	'RA_FILIAL+RA_MAT'														, ; //X9_EXPDOM
	'QS_FILRESP+QS_MATRESP'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'017'																	, ; //X9_IDENT
	'SR3'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'R3_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'TJK'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TJK_RESPON'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'143'																	, ; //X9_IDENT
	'TJK'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TJK_RESPON'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'TJI'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TJI_CONRES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'TJX'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TJX_RESPON'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'TJY'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TJY_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'TJU'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TJU_USUARI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'TJV'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TJV_USUARI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'TJT'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TJT_CODPAR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'019'																	, ; //X9_IDENT
	'TLX'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TLX_FUNINI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'151'																	, ; //X9_IDENT
	'TLX'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TLX_FUNINI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'011'																	, ; //X9_IDENT
	'TKY'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TKY_CODMAT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'009'																	, ; //X9_IDENT
	'TKR'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TKR_MAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRA'																	, ; //X9_DOM
	'010'																	, ; //X9_IDENT
	'TKM'																	, ; //X9_CDOM
	'RA_MAT'																, ; //X9_EXPDOM
	'TKM_MATFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio SRB
//
aAdd( aSX9, { ;
	'SRB'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'TM0'																	, ; //X9_CDOM
	'RB_FILIAL+RB_MAT+RB_COD'												, ; //X9_EXPDOM
	'TM0_FILFUN+TM0_MAT+TM0_NUMDEP'											, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#TM0_NUMDEP<>'  ' AND #TM0_MAT   <>'      '"							, ; //X9_CONDSQL
	'N'																		, ; //X9_USEFIL
	'N'																		, ; //X9_VINFIL
	'N'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRB'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'TM0'																	, ; //X9_CDOM
	'RB_FILIAL+RB_MAT+RB_COD'												, ; //X9_EXPDOM
	'TM0_FILFUN+TM0_MAT+TM0_NUMDEP'											, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#TM0_NUMDEP<>'  ' AND #TM0_MAT   <>'      '"							, ; //X9_CONDSQL
	'N'																		, ; //X9_USEFIL
	'N'																		, ; //X9_VINFIL
	'N'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRB'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'RHL'																	, ; //X9_CDOM
	'RB_FILIAL+RB_MAT+RB_COD'												, ; //X9_EXPDOM
	'RHL_FILIAL+RHL_MAT+RHL_CODIGO'											, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRB'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'RHL'																	, ; //X9_CDOM
	'RB_FILIAL+RB_MAT+RB_COD'												, ; //X9_EXPDOM
	'RHL_FILIAL+RHL_MAT+RHL_CODIGO'											, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio SRG
//
aAdd( aSX9, { ;
	'SRG'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'SRR'																	, ; //X9_CDOM
	'RG_MAT+RG_DTGERAR'														, ; //X9_EXPDOM
	'RR_MAT+RR_DATA'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RR_TIPO3  ='R'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio SRJ
//
aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'AA1'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'AA1_FUNCAO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'DCI'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'DCI_FUNCAO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'DC6'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'DC6_FUNCAO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'REL'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'REL_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'RE0'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'RE0_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'RAL'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'RAL_FUNCAO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'RB5'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'RB5_FUNCAO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'RB4'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'RB4_FUNCAO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'009'																	, ; //X9_IDENT
	'RB2'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'RB2_FUNCAO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'010'																	, ; //X9_IDENT
	'RB7'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'RB7_FUNCAO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'011'																	, ; //X9_IDENT
	'RBD'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'RBD_FUNCAO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'012'																	, ; //X9_IDENT
	'RBT'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'RBT_FUNCAO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'013'																	, ; //X9_IDENT
	'RC6'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'RC6_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'014'																	, ; //X9_IDENT
	'RF7'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'RF7_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RF7_CODFUN<>'     '"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'015'																	, ; //X9_IDENT
	'SDB'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'DB_RHFUNC'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'SRA'																	, ; //X9_CDOM
	'RJ_CBO'																, ; //X9_EXPDOM
	'RA_CBO'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'017'																	, ; //X9_IDENT
	'SQS'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'QS_FUNCAO'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'018'																	, ; //X9_IDENT
	'SR7'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'R7_FUNCAO'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'019'																	, ; //X9_IDENT
	'SPI'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'PI_CODFUNC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'020'																	, ; //X9_IDENT
	'SPL'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'PL_CODFUNC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'021'																	, ; //X9_IDENT
	'SPB'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'PB_CODFUNC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'022'																	, ; //X9_IDENT
	'SPC'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'PC_CODFUNC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'023'																	, ; //X9_IDENT
	'SP8'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'P8_CODFUNC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'024'																	, ; //X9_IDENT
	'TM0'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TM0_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'025'																	, ; //X9_IDENT
	'TMV'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TMV_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'026'																	, ; //X9_IDENT
	'TAN'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TAN_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'027'																	, ; //X9_IDENT
	'TNC'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TNC_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'028'																	, ; //X9_IDENT
	'TN0'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TN0_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#TN0_CODFUN<>'*    '"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'029'																	, ; //X9_IDENT
	'TNF'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TNF_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'030'																	, ; //X9_IDENT
	'TNB'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TNB_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'031'																	, ; //X9_IDENT
	'TOC'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TOC_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'032'																	, ; //X9_IDENT
	'TON'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TON_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'033'																	, ; //X9_IDENT
	'TOB'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TOB_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'034'																	, ; //X9_IDENT
	'TO5'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TO5_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'ABO'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'ABO_FUNCAO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RGB'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'RGB_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'NT9'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'NT9_CFUNDP'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'TKG'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TKG_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'TOA'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TOA_CODIGO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#TOA_TIPREQ='2'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'TJT'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TJT_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRJ'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'TAK'																	, ; //X9_CDOM
	'RJ_FUNCAO'																, ; //X9_EXPDOM
	'TAK_CODFUN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio SRV
//
aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'JCI'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'JCI_VERBA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'RCM'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RCM_PD'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'REP'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'REP_PD'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'N'																		, ; //X9_USEFIL
	'N'																		, ; //X9_VINFIL
	'N'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'RCZ'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RCZ_PD'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'SR1'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'R1_PD'																	, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'SR8'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'R8_PD'																	, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'SRK'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RK_PDJUROS'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'SRD'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RD_PD'																	, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'009'																	, ; //X9_IDENT
	'SRR'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RR_PD'																	, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'010'																	, ; //X9_IDENT
	'SRT'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RT_VERBA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'011'																	, ; //X9_IDENT
	'SRZ'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RZ_PD'																	, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RZ_PD     <>'zzz'"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'012'																	, ; //X9_IDENT
	'SRO'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RO_VERBA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'013'																	, ; //X9_IDENT
	'SRP'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RP_PD'																	, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'009'																	, ; //X9_IDENT
	'SRQ'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RQ_VERBDFE'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'015'																	, ; //X9_IDENT
	'SRQ'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RQ_VERB132'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'016'																	, ; //X9_IDENT
	'SRQ'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RQ_VERBADT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'017'																	, ; //X9_IDENT
	'SRQ'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RQ_VERBFER'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'018'																	, ; //X9_IDENT
	'SRQ'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RQ_VERBFOL'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'019'																	, ; //X9_IDENT
	'SRQ'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RQ_VERBPLR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'020'																	, ; //X9_IDENT
	'SPB'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'PB_PD'																	, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'021'																	, ; //X9_IDENT
	'SP9'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'P9_CODFOL'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#P9_CODFOL <>'   '"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'022'																	, ; //X9_IDENT
	'SPL'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'PL_PD'																	, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'015'																	, ; //X9_IDENT
	'ABP'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'ABP_VERBA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'BCE'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'BCE_VERBA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'RG1'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RG1_PD'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RGB'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RGB_PD'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'RHT'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RHT_VERBA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'RI1'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RI1_PD'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'029'																	, ; //X9_IDENT
	'SRK'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RK_PDJUROS'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'SRF'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RF_PD'																	, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'014'																	, ; //X9_IDENT
	'SRV'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RV_CODMSEG'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'032'																	, ; //X9_IDENT
	'SRV'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RV_CODCORR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'033'																	, ; //X9_IDENT
	'SRV'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RV_CODMSEG'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRV'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'SRM'																	, ; //X9_CDOM
	'RV_COD'																, ; //X9_EXPDOM
	'RM_VERBA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio SRY
//
aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RCI'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'RCI_ROTEIR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'RCG'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'RCG_ROTEIR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'RCH'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'RCH_ROTEIR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'RCF'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'RCF_ROTEIR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'SPL'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'PL_ROTEIR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'SPN'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'PN_ROTEIR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'SPB'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'PB_ROTEIR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'SP5'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'P5_ROTEIR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'009'																	, ; //X9_IDENT
	'SRM'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'RM_CALCULO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'010'																	, ; //X9_IDENT
	'SRD'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'RD_ROTEIR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#RD_ROTEIR <>'   '"													, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'011'																	, ; //X9_IDENT
	'SRC'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'RC_ROTEIR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'RGB'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'RGB_ROTEIR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'RGA'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'RGA_CALCUL'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SRY'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'SRG'																	, ; //X9_CDOM
	'RY_CALCULO'															, ; //X9_EXPDOM
	'RG_ROTEIR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'N'																		, ; //X9_USEFIL
	'N'																		, ; //X9_VINFIL
	'N'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX9 ) )

dbSelectArea( "SX9" )
dbSetOrder( 2 )

For nI := 1 To Len( aSX9 )

	If !SX9->( dbSeek( PadR( aSX9[nI][3], nTamSeek ) + PadR( aSX9[nI][1], nTamSeek ) ) )

		If !( aSX9[nI][1]+aSX9[nI][3] $ cAlias )
			cAlias += aSX9[nI][1]+aSX9[nI][3] + "/"
		EndIf

		RecLock( "SX9", .T. )
		For nJ := 1 To Len( aSX9[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX9[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		AutoGrLog( "Foi incluído o relacionamento " + aSX9[nI][1] + "/" + aSX9[nI][3] )

		oProcess:IncRegua2( "Atualizando Arquivos (SX9)..." )

	EndIf

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL
