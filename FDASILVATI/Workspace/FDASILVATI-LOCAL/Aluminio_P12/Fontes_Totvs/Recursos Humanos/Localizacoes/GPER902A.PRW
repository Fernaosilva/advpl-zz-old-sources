#Include "PROTHEUS.CH"
#Include "GPER902A.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPER902A ³ Autor ³ Ricardo Berti	                  ³ Data ³08/10/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 	Geracao de TXT sobre Folha de Remuneracoes - INSS					³±±
±±³          ³ 	Dados extraidos a partir do relatorio INSS - GPER902	 			³±±
±±³          ³ 		Obs.: Demais funcoes encontram-se no fonte GPER902.PRW 			³±±
±±³          ³ 		ATENCAO-> Sempre incluir dependencia do fonte GPER902.PRW		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPER902A()					                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³ CHAMADO  	 ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³          ³          	 ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPER902A()

Local aGetArea	:= GetArea()
Local cPerg		:= "GPR902A"
Local nOpca		:= 0
Local aSays		:= {}, aButtons := {} //<== arrays locais de preferencia

Private Titulo		:= STR0001 // "Geração do arquivo TXT - Folha de Remuneracoes - INSS"
Private cArqNome	:= ""
Private dDataRef	:= cToD("//")
Private nNINSSAnt	:= ""
Private nNINSSNew	:= ""
Private cNomeResp	:= ""
Private cEmailResp	:= ""

AjustaSX1(cPerg)

Pergunte(cPerg,.F.)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros                         ³
³ mv_par01        //  Filial De						           ³ 
³ mv_par02        //  Filial Ate					           ³
³ mv_par03        //  Matricula De                             ³
³ mv_par04        //  Matricula Ate                            ³
³ mv_par05        //  Centro de Custo De                       ³
³ mv_par06        //  Centro de Custo Ate                      ³
³ mv_par07        //  Situacoes ?		                       ³
³ mv_par08        //  Categorias ?      		               ³                
³ mv_par09        //  Periodo AAAAMM		 		           |
³ mv_par10        //  Numero pagto					           |
³ mv_par11        //  Processo ?              				   ³    
³ mv_par12        //  Diretorio de gravacao ?                  ³
³ mv_par13        //  Data Referencia ?                    	   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
  
AADD(aSays,STR0002)		//"Este programa gera o arquivo TXT da Folha de Remunerações para o INSS"

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpTudoOK(cPerg),FechaBatch(),nOpca:=0) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( Titulo, aSays, aButtons )

If nOpca == 1

	Processa({|lEnd| GPR902Proc(),Titulo})		// esta funcao esta' em GPER902

EndIf

RestArea(aGetArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ gpTudoOK ³ Autor ³ Ricardo Berti	                  ³ Data ³08/10/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Validacao dos dados antes de executar o processo						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gpTudoOK(ExpC1)	                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Grupo de pergunte 		                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER902A                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function gpTudoOK(cPerg)
    
Local lRet		:= .T.
Local aTabS020	:= {}

Pergunte(cPerg,.F.)

If Empty(mv_par09)
	Help(" ",1,"XINVMESANO")
	lRet := .F.
EndIf

//Verifica se a tabela S020 esta atualizada
DbSelectArea("RCB")
DbSetOrder(1)
If ! DbSeek(xFilial("RCB")+"S020")
	MsgAlert( oemToAnsi(STR0006)) // "Favor atualizar a estrutura e/ou informações da tabela S020 - Informações Legais."
	lRet := .F.
Else
	dDataRef := cToD( "01/" + Subs(MV_PAR09,5,2) + "/" + Subs(MV_PAR09,1,4))
	fCarrTab ( @aTabS020, "S020", dDataRef, .T.)
	SX3->(dbSetOrder(2))
	If SX3->(!dbSeek("RA_NSEGURO"))  // Novo Num. Inscricao Segurado INSS
		MsgAlert( fRhUpdMsg( 262 ) )
		lRet := .F.
	ElseIf Empty(aTabS020) .Or. Len(aTabS020[1]) < 8 .Or. Empty(aTabS020[1][5])
		MsgAlert( oemToAnsi(STR0006)) // "Favor atualizar a estrutura e/ou informações da tabela S020 - Informações Legais."
		lRet := .F.
	EndIf
EndIf

If lRet
	nNINSSAnt	:= aTabS020[1][5]
	nNINSSNew	:= aTabS020[1][6]
	cNomeResp	:= aTabS020[1][7]
	cEmailResp	:= aTabS020[1][8]
	cArqNome := AllTrim(mv_par12)+If(Right(mv_par12,1)<>"\","\","")  // Path

	// 	Nome do arquivo: No.inscricao INSS(Empresa) (4) + Ano ref. (4) + Mes ref. (2) + "0" (Tipo de folha normal)
	cArqNome += StrZero(Val(Left(nNINSSAnt,4)),4) + mv_par09 + "0"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o Arquivo TXT                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If File(cArqNome) .And. !MsgYesNo(STR0003+CRLF+STR0004)	//  "El archivo existe."###"Desea sobrescribir ?"
		lRet := .F.
	Endif
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ AjustaSX1³ Autor ³ Ricardo Berti	                  ³ Data ³08/10/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Ajusta grupo de pergunte 											³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustaSX1(ExpC1)                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Grupo de pergunte 		                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER902A                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1(cPerg)

Local   aRegs    := {}
Local   aHelp    := {}
Local   aHelpE   := {}
Local   aHelpI   := {}
Local   cHelp    := ""

	aHelp	:= {"Informe ou selecione o código ","da filial para filtrar","os dados." }  
	aHelpE	:= {"Digite o elija el codigo de la ","sucursal para el filtro ","de los datos." }
	aHelpI	:= {"Inform or select the ","branch code to filter the   ",	"data." } 
	Aadd(aRegs,{cPerg,"01","Filial De  ?                  ","¿De Sucursal ?                ","From Branch ?                 ","mv_ch1","C",FWGETTAMFILIAL,0,0,"G","             ","mv_par01","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","XM0   ","033","S",aHelp,aHelpI,aHelpE,cHelp})
	Aadd(aRegs,{cPerg,"02","Filial Até  ?                 ","¿A Sucursal ?                 ","To Branch ?                   ","mv_ch2","C",FWGETTAMFILIAL,0,0,"G","NaoVazio()   ","mv_par02","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","XM0   ","033","S",aHelp,aHelpI,aHelpE,cHelp})

	aHelp	:= {"Informe ou selecione o código ","da matricula para     ","filtrar os dados." }  
	aHelpE	:= {"Digite o elija el codigo de la ","matricula para el filtro ","de los datos." }
	aHelpI	:= {"Inform or select the ","branch code to filter the data." } 
	Aadd(aRegs,{cPerg,"03","Matricula De  ?               ","¿De Matricula ?               ","From Registration ?           ","mv_ch3","C",06,0,0,"G","             ","mv_par03","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","SRA   ","","S",aHelp,aHelpI,aHelpE,cHelp})	
	Aadd(aRegs,{cPerg,"04","Matricula Até  ?              ","¿A Matricula ?                ","To Registration ?             ","mv_ch4","C",06,0,0,"G","NaoVazio()   ","mv_par04","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","SRA   ","","S",aHelp,aHelpI,aHelpE,cHelp})

	aHelp	:= {"Informe ou selecione o código ","do centro de custo para",	"filtrar os dados." }  
	aHelpE	:= {"Digite o elija el codigo del ","centro de costo para  ","filtro de los datos." }
	aHelpI	:= {"Inform or select the   ","cost center code to filter the",	" data." } 
	Aadd(aRegs,{cPerg,"05","Centro de Custo De  ?         ","¿De Centro de Costo ?         ","From Cost Center ?            ","mv_ch5","C",09,0,0,"G","             ","mv_par05","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","CTT   ","004","S",aHelp,aHelpI,aHelpE,cHelp})	
	Aadd(aRegs,{cPerg,"06","Centro de Custo Até  ?        ","¿A Centro de Costo ?          ","To Cost Center ?              ","mv_ch6","C",09,0,0,"G","NaoVazio()   ","mv_par06","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","CTT   ","004","S",aHelp,aHelpI,aHelpE,cHelp})
   
	Aadd(aRegs,{cPerg,"07","Situacoes a Imp. ?"    ,"¿Situaciones a Imp. ?"                ,"Status To Print ?"              ,"mv_ch7","C", 5,0,0,"G","fSituacao" ,"mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpE,aHelpI,".RHSITUA."})
	Aadd(aRegs,{cPerg,"08","Categorias a Imp. ?"   ,"¿Categorias a Imp. ?"                  ,"Categories To Print ?"          ,"mv_ch8","C",15,0,0,"G","fCategoria","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpE,aHelpI,".RHCATEG."})

	aHelp := {	"Informe o Período que deseja ","considerar para filtrar os dados,",", no formato AAAAMM."} 
	aHelpE:= {	"Informe el periodo, en formato AAAAMM, ","que desea considerar para filtro","de los datos." }
	aHelpI:= {	"Enter the Period to be considered, ","in the format AAAAMM,","to filter the data." }
	cHelp := "."+cPerg+"09."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
	Aadd(aRegs,{cPerg,"09" ,"Período ?"       ,"¿Periodo ?"     ,"Period?"      ,"MV_CH9" ,"C"  ,6      ,0     ,0     ,"G"  ,"PagRot('10','21')","MV_PAR09",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH",""    ,"S"  ,""      ,""       ,""      ,cHelp})
	
	aHelp := {	"Informe o Número do Pagamento que ","deseja considerar para o filtro ","dos dados." }
	aHelpE:= {	"Informe el Numero Pago que desea ","considerar para filtro de los datos." }
	aHelpI:= {	"Enter the Payment Number to be considered ","to filter the data." }
	cHelp := "."+cPerg+"10."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
	Aadd(aRegs,{cPerg,"10" ,"Número Pagamento ?","¿Numero Pago ?" ,"Paym. Number ?" ,"MV_CHA","C" ,2      ,0     ,0     ,"G"  ,""   ,"MV_PAR10",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH01",""    ,"S"  ,""      ,""       ,""      ,cHelp})

	Aadd(aRegs,{cPerg,"11","Processo ?"            ,"¿Proceso ?"     ,"Process ?" ,"MV_CHB",  "C" 	, 05	,0 , 0 , "G" , "Gpem020VldPrc() .and. Gpm020SetVar()"                   ,"MV_PAR11", ""              , ""                 , ""         , ""	 , ""    , ""	 			, ""      		, ""	 			, ""	, ""	 	, ""		, ""	 	, ""		, ""	, ""	, ""	, ""	 , ""	 , ""	 , ""	, ""	 , ""	   , ""		, ""	 	,"RCJ"   	, ""	 	, "S" , {},{},{},".RHPRO."		,"99999" })
	
	aHelp	:= {'Informe o caminho do arquivo TXT', 'que será gerado.'}
	aHelpE	:= {'Informe el camino del ', 'archivo TXT que se generara.'}
	aHelpI	:= {'Enter the path of TXT file', 'to be generated.'}
	cHelp := "."+cPerg+"12."
	Aadd(aRegs,{cPerg,"12",'Diretorio de Gravacao ?','¿Directorio de Grabacion ?'	,'Save to ?','mv_CHC','C',50,0,0,'G','NaoVazio()','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',aHelp,aHelpI,aHelpE,cHelp} )

	aHelp	:= {'Informe a Data de Referencia '  , '(Guia de pagamento).'}
	aHelpE	:= {'Informe la fecha de referencia ', '(Formulario de pago).'}
	aHelpI	:= {'Inform the reference date ', '(Payment Guia).'}
	cHelp := "."+cPerg+"13."
	aAdd(aRegs,{cPerg,"13","Data de Referencia ?"        ,"¿Fecha de Referencia ?"    , "Reference Date ?      " , "MV_CHD"		,"D"	,8		,0		,0		,"G"	,"NaoVazio()"                   	 ,"MV_PAR13"   ," "			," "		     	," "		,""		 ,""		,""	  	            ,""			         ,""			    ,""			,""		,""			,""			,""				,""		,""		,""			,""			,""			,""		,""		,""			,""			,""			,""		,""		,"" 	,"S"	,aHelp ,aHelpI	,aHelpE  ,cHelp})

	ValidPerg(aRegs,cPerg,.F.)

Return .T.
