#include "rwmake.ch"
#include "protheus.ch"
#include "RhUpdTCF.ch"

// -Data da ultima atualizacao realizada
// -====================================
//#define CMP_LAST_UPDATED "30/11/2011"	// 01-"Criação do parâmetro MV_TCFCXFX - Exibição de dados cadastrais"
//#define CMP_LAST_UPDATED "06/12/2011"	// 02-"Criação do parâmetro MV_TCFSDOC - Geração de senhas p/ RH OnLine" 
//#define CMP_LAST_UPDATED "21/03/2013"	// 03-"Criação do parametro MV_TCFFIL - Arquivo de dicionario do TCF por filial"
//#define CMP_LAST_UPDATED "28/03/2013"	// 04-"Criação do parametro MV_TCFVREN - Visualiza Informe de Rendimento para usarios demitidos do Portal"
//#define CMP_LAST_UPDATED "13/11/2014"	//05-"Criação do índice de rotina na tabela AI8."
//#define CMP_LAST_UPDATED "27/06/2015"	//06-"Criação tabela RS3 - Marcação de ponto via Portl"
//#define CMP_LAST_UPDATED "05/07/2016"	//07-"Alteração do Valid do campo AI8_VISAPV"
#define CMP_LAST_UPDATED "23/08/2016"	//08-"Criação parâmetro MV_PONASC para ordenação dos dias de apontamento"

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³RHUPDTCF  ³Autor     ³Ricardo Berti            ³ Data ³22/11/11  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Rotina para Update dos Dicionarios					    		 ³
³	       ³Este Update deve ser Executado pelo RHUPDMOD atraves do REMOTE   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³RHUPDMOD                                                         ³
ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL             ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Analista    ³Data      ³Chamado         ³Motivo da Alteracao          		 ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³R.Berti     |06/12/2011³TEBG82          ³Localiz.PERU e outros: Criacao     ³
³            |          ³                ³MV_TCFSDOC                         ³
³Claudinei S.³21/03/2013³00000006696/2013³03 - Criado o parametro MV_TCFFIL  ³
³            ³          ³          TGXGO6³para que o arquivo GRHPER.FCH possa³
³            ³          ³                ³ser criado por filial.             ³    
³Fabio G.	 ³28/03/2013³   	   TGWDR8³04 - Criado o parametro MV_TCFVREN ³
³            ³          ³          		 ³visualizar Informe de Rendimento p/³
³            ³          ³                ³usuarios demitidos do Portal.      ³ 
³Renan Borges³13/11/2014³   	   TQPLBM³05- Criação do índice de rotina na ³
³            ³          ³                ³tabela AI8.                        ³ 
³Flavio C.   ³28/06/16  ³TVHF14	         ³Marcação de Ponto via Portal		 ³
³Matheus M.  ³05/07/2016³TVM593	         ³Ajuste no valid do campo AI8_VISAPV³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/   

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³LoadListTCF³ Autor ³Ricardo Berti 		   ³ Data ³22/11/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega a lista de atualizacoes do SIGATCF					 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³LoadListTCF()													 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ RHUPDMOD												 	 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function LoadListTCF()

aAdd(aLista, { .F., "01", OemToAnsi(STR0001), Ctod("06/12/2011"), Ctod("//") }) //01 - "Criação do parâmetro MV_TCFSDOC - Geração de senhas p/ RH OnLine"
aAdd(aLista, { .F., "02", OemToAnsi(STR0002), Ctod("30/11/2011"), Ctod("//") }) //02 - Exibição de dados cadastrais"
aAdd(aLista, { .F., "03", OemToAnsi(STR0003), Ctod("21/03/2013"), Ctod("//") }) //"Criação do parametro MV_TCFFIL - Arquivo do dicionario do TCF por filial"
aAdd(aLista, { .F., "04", OemToAnsi(STR0004), Ctod("28/03/2013"), Ctod("//") }) //04-"Criação do parametro MV_TCFVREN - Visualiza Informe de Rendimento para usarios demitidos do Portal"
aAdd(aLista, { .F., "05", OemToAnsi(STR0005), Ctod("13/11/2014"), Ctod("//") }) //05-"Criação do índice de rotina na tabela AI8."
aAdd(aLista, { .F., "06", OemToAnsi(STR0006), Ctod("27/06/2016"), Ctod("//") }) //06-"Criação tabela RS3 - Marcação de ponto via Portl"
aAdd(aLista, { .F., "07", OemToAnsi(STR0007), Ctod("27/06/2016"), Ctod("//") }) //07-"Alteração do Valid do campo AI8_VISAPV"
aAdd(aLista, { .F., "08", OemToAnsi(STR0008), Ctod("23/08/2016"), Ctod("//") }) //07-"Criação parâmetro MV_PONASC para ordenação dos dias de apontamento"

Return (Nil)

/*                                                           	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³LoadUpdTCF ³ Autor ³Ricardo Berti 		   ³ Data ³22/11/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega as atualizacoes do SIGATCF							 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³LoadUpdTCF													 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ RHUPDMOD												 	 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function LoadUpdTCF( cAtu ) 
Local aArea	    := GetArea()
Local nx := 1
Local aSx5 := {}
DEFAULT cAtu 	:= ""

If ( cAtu == "01" ) //"Criação do parâmetro MV_TCFSDOC - Geração de senhas p/ RH OnLine"
	//		 	   "X6_FIL"         ,"X6_VAR","X6_TIPO"  ,"X6_DESCRIC"                                   	,"X6_DSCSPA"                                         ,"X6_DSCENG"                                     ,"X6_DESC1"                                                     ,"X6_DSCSPA1"                                 ,"X6_DSCENG1"                                       ,"X6_DESC2"                                           ,"X6_DSCSPA2"                                             ,"X6_DSCENG2"                         	  ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
	Aadd(aSX6Cpos,{xFilial("SX6"),"MV_TCFSDOC","C","Define que campo utilizará na rotina de geração de","Define el campo que se utilizara en la rutina de  ","Defines which field to use in routine to generate "," senhas para o funcionário, para acesso ao Portal ","gener.de contrasenas para el empl., para acceder  ","passwords for employees to access the Portal RH   ","RH Online. (1 = RA_CIC, 2 = RA_RG).               ","al Portal RH Online. (1 = RA_CIC, 2 = RA_RG).     ","Online. (1 = RA_CIC, 2=RA_RG).                    ","1"   	,"1"   		,"1"		 ,"S"		,"S" })

ElseIf ( cAtu == "02" ) //"Exibicao de dados cadastrais"
	//		 	   "X6_FIL"         ,"X6_VAR","X6_TIPO"  ,"X6_DESCRIC"                                   	,"X6_DSCSPA"                                         ,"X6_DSCENG"                                     ,"X6_DESC1"                                                     ,"X6_DSCSPA1"                                 ,"X6_DSCENG1"                                       ,"X6_DESC2"                                           ,"X6_DSCSPA2"                                             ,"X6_DSCENG2"                         	  ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
	Aadd(aSX6Cpos,{xFilial("SX6"),"MV_TCFCXFX","C","Define quais campos serão exibidos sem diferença  ","Definir los campos que se muestran, sin diferencias","Define which fields are displayed with no difference","de maiusculas e minusculas nos dados cadastrais do","de capitalización de los datos de registro del "," Capitalization in the registration data of ","RH Online.                                        ","RH Online.                                        ","RH Online.                                        ",""   	,""   		,""		 ,"S"		,"S" })

ElseIf ( cAtu == "03" )	// "Criação do parametro MV_TCFFIL - Arquivo do dicionario do TCF por filial"
	//	          "X6_FIL"        ,"X6_VAR"     ,"X6_TIPO"   ,"X6_DESCRIC"                                   	          ,"X6_DSCSPA" 											,"X6_DSCENG"  							, "X6_DESC1"       										,"X6_DSCSPA1"									,"X6_DSCENG1"									,"X6_DESC2"	,"X6_DSCSPA2"	,"X6_DSCENG2"	,"X6_CONTEUD"	,"X6_CONTSPA"	,"X6_CONTENG"	,"X6_PROPRI"	,"X6_PYME"}
	Aadd(aSX6Cpos,{xFilial("SX6"),"MV_TCFFIL"  ,"L"         ,"Utiliza o arquivo de dicionário do TCF por Filial,"        ,"Utiliza el archivo de diccionario del TCF por Suc,"	,"Use TCF dictionary file per Branch,"	, "onde: .T. = Utiliza filial, .F. = Utiliza empresa"	,"donde: .T. Utiliza Suc; .F. = Utiliza Empres"	,"where: .T. = Use Branch; .F. = Use Company"	,""  		,""           	,""           	,".F."        	, ".F."      	,".F."       	,"S"         	,"S"     })
ElseIf ( cAtu == "04" )	// "Criação do parametro MV_TCFFIL - Arquivo do dicionario do TCF por filial"
	//	          "X6_FIL"        ,"X6_VAR"     ,"X6_TIPO"   ,"X6_DESCRIC"                                   	          ,"X6_DSCSPA" 											,"X6_DSCENG"  							, "X6_DESC1"       										,"X6_DSCSPA1"									,"X6_DSCENG1"									,"X6_DESC2"	,"X6_DSCSPA2"	,"X6_DSCENG2"	,"X6_CONTEUD"	,"X6_CONTSPA"	,"X6_CONTENG"	,"X6_PROPRI"	,"X6_PYME"}
	Aadd(aSX6Cpos,{xFilial("SX6"),"MV_TCFVREN"  ,"C"         ,"Define se usuários demitidos terão a permissão de"        ,""													,""										, "visualizar Informes de Rendimentos."				,""												,""												,""  		,""           	,""           	,"N"        	, "N"      		,"N"	       	,"S"         	,"S"     })	
ElseIf ( cAtu == "05" )	// "Criação do índice na AI8"
	//aSiXCpos      IND, ORD,"CHAVE"								,"DESCRICAO"				,"DESCSPA"		       ,"DESCENG"				,"PROPRI"  ,"F3","NICKNAME","SHOWPESQ
	aAdd(aSiXCpos,{"AI8","4","AI8_FILIAL+AI8_PORTAL+AI8_ROTINA"	,"Cod.Portal+Rotina" 	,""						,""						,"S"     	,""	 ,""         ,"S"})	
ElseIf ( cAtu == "06" )	// "Criação tabela RS3"
	//	aSX2Cpos	CHAVE	,PATH	,ARQUIVO	,NOME					        ,NOMESPA,NOMEENG,ROTINA	,MODO	     ,DELET	,TTS	,UNICO																		,PYME
	aAdd(	aSX2Cpos,	{"RS3"	,""		,""			,"TAB AUX SOLIC PORTAIS-PONTO"	,""		,""		,""		,"E"		,0		,""		,"RS3_FILIAL+RS3_CODIGO+RS3_MAT"	,"S" })

	// Criacao dos novos campos da Tabela RS3 
		//	aSX3Cpos	ARQUIVO	,ORDEM,CAMPO		,TIPO	,TAMANHO		,DECIMAL,TITULO			,TITSPA			,TITENG			,DESCRIC					,DESCSPA					,DESCENG					,PICTURE			,VALID									,USADO				,RELACAO																	,F3		,NIVEL	,RESERV	,CHECK	,TRIGGER	,PROPRI	,BROWSE	,VISUAL	,CONTEXT,OBRIGAT,VLDUSER,CBOX													,CBOXSPA,CBOXENG,PICTVAR,WHEN	,INIBRW	,GRPSXG	,FOLDER	,PYME	,CONDSQL,CHKSQL	,IDXSRV	,ORTOGRA,IDXFLD	,TELA
	aAdd(	aSX3Cpos, {	"RS3"	,"01" ,"RS3_FILIAL"	,"C"	,FWGETTAMFILIAL ,0		,"Filial"		,"Filial"		,"Filial"		,"Filial do Sistema"		,"Filial do Sistema"		,"Filial do Sistema"		,"@!"				,''										,"€€€€€€€€€€€€€€€"	,""																			,"SM0"	,1		,"€€"	,""		,""			,""		,"N"	,""		,""		,""		,""		,""														,""		,""		,""		,""		,""     ,"033"	,""		,"S"	,""		,""		,""		,""		,""		,""	} )
	aAdd(	aSX3Cpos, {	"RS3"	,"02" ,"RS3_CODIGO"	,"C"	,05				,0		,"Código"		,"Código"		,"Código"		,"Código da Solicitação"	,"Código da Solicitação"	,"Código da Solicitação"	,""					,''										,"€€€€€€€€€€€€€€ "	,"RH3->RH3_CODIGO"															,""	    ,1		,"„€"	,""		,""			,""		,"S"	,"V"	,"R"	,""	    ,""		,""		,""		,""		,""		,""		,""     ,""		,""		,"S"	,""		,""		,"N"	,"N"	,"N"	,""	} )
	aAdd(	aSX3Cpos, {	"RS3"	,"03" ,"RS3_MAT"	,"C"	,06				,0		,"Matricula"	,"Matricula"	,"Matricula"	,"Matricula do Funcionario" ,"Matricula do Funcionario"	,"Matricula do Funcionario"	,"@!"				,''										,"€€€€€€€€€€€€€€ "	,'RH3->RH3_MAT'																,""		,1		,"„€"	,""		,""			,""		,"S"	,"V"	,"R"	,"" 	,""		,""		,""		,""		,""		,""		,""     ,""		,""		,"S"	,""		,""		,"N"	,"N"	,"N"	,""	} )
	aAdd(	aSX3Cpos, {	"RS3"	,"04" ,"RS3_DATA"	,"D"	,08				,0		,"Data"			,"Data"			,"Data"			,"Data da solic. do ponto"  ,"Data da solic. do ponto"	,"Data da solic. do ponto"	,""					,''										,"€€€€€€€€€€€€€€ "	,''																			,""		,1		,"„€"	,""		,""			,""		,"S"	,"V"	,"R"	,"" 	,""		,""		,""		,""		,""		,""		,""     ,""		,""		,"S"	,""		,""		,"N"	,"N"	,"N"	,""	} )
	aAdd(	aSX3Cpos, {	"RS3"	,"05" ,"RS3_HORA"	,"N"	,05				,2		,"Hora"			,"Hora"			,"Hora"			,"Hora da solic. do ponto"  ,"Hora da solic. do ponto"	,"Hora da solic. do ponto"	,"@E 99.99"			,''										,"€€€€€€€€€€€€€€ "	,''																			,""		,1		,"„€"	,""		,""			,""		,"S"	,"V"	,"R"	,"" 	,""		,""		,""		,""		,""		,""		,""     ,""		,""		,"S"	,""		,""		,"N"	,"N"	,"N"	,""	} )
	aAdd(	aSX3Cpos, {	"RS3"	,"06" ,"RS3_JUSTIF"	,"C"	,80				,0		,"Justific."	,"Justific."	,"Justific."	,"Justificativa da Solic."  ,"Justificativa da Solic."	,"Justificativa da Solic."	,"@!"				,''										,"€€€€€€€€€€€€€€ "	,''																			,""		,1		,"„€"	,""		,""			,""		,"N"	,"V"	,"R"	,"" 	,""		,""		,""		,""		,""		,""		,""     ,""		,""		,"S"	,""		,""		,"N"	,"N"	,"N"	,""	} )
	aAdd(	aSX3Cpos, {	"RS3"	,"07" ,"RS3_STATUS"	,"C"	,01				,0		,"Status"		,"Status"		,"Status"		,"Status da Solicitacao"	,"Status da Solicitacao"	,"Status da Solicitacao"	,"@!"				,''										,"€€€€€€€€€€€€€€ "	,''																			,""		,1		,"„€"	,""		,""			,""		,"S"	,"V"	,"R"	,"" 	,""		,"0=Aguardando Aprovação;1=Aprovado;2=Reprovado"		,""		,""		,""		,""		,""     ,""		,""		,"S"	,""		,""		,"N"	,"N"	,"N"	,""	} )
	
		//	aSixCpos	INDICE	,ORDEM	,CHAVE																		,DESCRICAO																,DESCSPA																,DESCENG																	,PROPRI	,F3	,NICKNAME	,SHOWPESQ
	aAdd(	aSixCpos, { "RS3"	,"1"	,"RS3_FILIAL+RS3_CODIGO+RS3_MAT"	,"Codigo + Matricula"	,"Codigo + Matricula"	,"Codigo + Matricula"	,"S"	,""	,""			,"S"	})
	aAdd(	aSixCpos, { "RS3"	,"2"	,"RS3_FILIAL+RS3_MAT+RS3_CODIGO"	,"Matricula + Codigo"	,"Matricula + Codigo"	,"Matricula + Codigo"	,"S"	,""	,""			,"S"	})
	aAdd(	aSixCpos, { "RS3"	,"3"	,"RS3_FILIAL+RS3_MAT+DTOS(RS3_DATA)+STR(RS3_HORA,5,2)"	,"Matricula + Data + Hora"	,"Matricula + Data + Hora"	,"Matricula + Data + Hora"	,"S"	,""	,""			,"S"	})

	// Criacao dos Help's dos Campos da nova Tabela RS3 
	aHelpP	:= { "Informe o Código da Filial."}
	aHelpI	:= { "Informe o Código da Filial."}
	aHelpE	:= { "Informe o Código da Filial."}
	PutSX1Help( "P" + "RS3_FILIAL", aHelpP, aHelpI, aHelpE )

	aHelpP	:= { "Informe o respectivo código da solicitação  (RH3)"	}
	aHelpI	:= { "Informe o respectivo código da solicitação  (RH3)"	}
	aHelpE	:= { "Informe o respectivo código da solicitação  (RH3)"	}
	PutSX1Help( "P" + "RS3_CODIGO", aHelpP, aHelpI, aHelpE )

	aHelpP	:= { "Informe a respectiva matricula da solicitação  (RH3) "	}
	aHelpI	:= { "Informe a respectiva matricula da solicitação  (RH3) "	}
	aHelpE	:= { "Informe a respectiva matricula da solicitação  (RH3) "	}
	PutSX1Help( "P" + "RS3_MAT", aHelpP, aHelpI, aHelpE )

	aHelpP	:= { "Informe a data relativa a solicitação da marcação do ponto manual"	}
	aHelpI	:= { "Informe a data relativa a solicitação da marcação do ponto manual"	}
	aHelpE	:= { "Informe a data relativa a solicitação da marcação do ponto manual"	}
	PutSX1Help( "P" + "RS3_DATA", aHelpP, aHelpI, aHelpE )

	aHelpP	:= { "Informe a hora relativa a solicitação da marcação do ponto manual"	}
	aHelpI	:= { "Informe a hora relativa a solicitação da marcação do ponto manual"	}
	aHelpE	:= { "Informe a hora relativa a solicitação da marcação do ponto manual"	}
	PutSX1Help( "P" + "RS3_HORA", aHelpP, aHelpI, aHelpE )

	aHelpP	:= { "Informe a justificativa da marcação de ponto manual"	}
	aHelpI	:= { "Informe a justificativa da marcação de ponto manual"	}
	aHelpE	:= { "Informe a justificativa da marcação de ponto manual"	}
	PutSX1Help( "P" + "RS3_JUSTIF", aHelpP, aHelpI, aHelpE )

	aHelpP	:= { "Informe o status da solicitação"	}
	aHelpI	:= { "Informe o status da solicitação"	}
	aHelpE	:= { "Informe o status da solicitação"	}
	PutSX1Help( "P" + "RS3_STATUS", aHelpP, aHelpI, aHelpE )

	Aadd(aSX6Cpos,{xFilial("SX6"),"MV_DABERTO","N","Informe a quantidade de dias corridos após o fim  ","Informe a quantidade de dias corridos após o fim  ","Informe a quantidade de dias corridos após o fim  ","do período para manutenção do ponto pelos         ","do período para manutenção do ponto pelos         "," do período para manutenção do ponto pelos         ","funcionários.                                     ","funcionários.                                     ","funcionários.                                     ","0"   	,"0"   		,"0"		 ,"S"		,"S" })
	Aadd(aSX6Cpos,{xFilial("SX6"),"MV_DFECHAD","N","Informe a quantidade de dias corridos após o fim  ","Informe a quantidade de dias corridos após o fim  ","Informe a quantidade de dias corridos após o fim  ","do período mais dias abertos (MV_DABERTO) para    ","do período mais dias abertos (MV_DABERTO) para    ","do período mais dias abertos (MV_DABERTO) para    ","visualização do ponto pelos funcionários.         ","visualização do ponto pelos funcionários.         ","visualização do ponto pelos funcionários.         ","0"   	,"0"   		,"0"		 ,"S"		,"S" })

//***********
	// SX5
	//**********
	aSX5 := {}
	aAdd( aSX5, { "Z", "Espelho de Ponto", "Espelho de Ponto", "Espelho de Ponto" } )

	dbSelectArea("SX5")
	SX5->(dbSetOrder( 1 ))
	For nX:=1 to len(aSX5)
		If !SX5->( dbSeek(xFilial("SX5") + "JQ" + aSX5[nX][1]) )
			lUpdSX5 := .T.		// Variavel utilizada para indicar que ocorreu atualizacao no SX5
			SX5->(RecLock("SX5", .T.))
			SX5->X5_FILIAL 	:= xFilial("SX5")
			SX5->X5_TABELA 	:= "JQ"
			SX5->X5_CHAVE 	:= aSX5[nX][1]
			SX5->X5_DESCRI 	:= aSX5[nX][2]
			SX5->X5_DESCSPA	:= aSX5[nX][3]
			SX5->X5_DESCENG	:= aSX5[nX][4]
			SX5->(MsUnlock())
		EndIf
	Next nX
ElseIf ( cAtu == "07" )	// "Valid do campo AI8_VISAPV
	CMPUpdField("SX3" ,2,  "AI8_VISAPV","X3_VALID"  , "fValidOrg()" )
ElseIf ( cAtu == "08" )	// "Criação do parametro MV_TCFFIL - Arquivo do dicionario do TCF por filial"
	Aadd(aSX6Cpos,{xFilial("SX6"),"MV_PONASC ","L","Ordenação dos dias de marcação de ponto de forma A","  ","  ","scendente ou Descendente? .T. = Ascendente / .F. =","  ","  "," Descendente                                      ","  ","  ",".T."   	,".T."   		,".T."		 ,"S"		,"S" })
EndIf

CMPUpdField("SXB",1,"RFD   501  ","XB_CONTEM"   , 'IF(IsInCallStack("PONA280") ,RFD->RFD_DESC,RFD->RFD_CODIGO +RFD->RFD_DESC)')

RestArea(aArea)

Return (Nil)
