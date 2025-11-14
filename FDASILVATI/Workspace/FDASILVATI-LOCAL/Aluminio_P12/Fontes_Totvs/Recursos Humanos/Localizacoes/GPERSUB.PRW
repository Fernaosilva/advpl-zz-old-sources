#Include "PROTHEUS.CH"
#INCLUDE "GPERSUB.CH" 
#DEFINE   nColMax	3200
#DEFINE   nLinMax  2400
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPERSUB  ³ Autor ³ Erika Kanamori        ³ Data ³ 08.02.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Geracao do relatorio de Lactancia/Prenatal.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPERSUB()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Leandro Dr. |30/10/08|004841|Ajuste no carregamento das filiais.       |±± 
±±|Claudinei S.|23/04/12|TEWPXP|ImpInfFunc - impressao correta da parcela.|±± 
±±|            |        |      |Implac - impressao dos outros meses da RG1|±± 
±±|            |        |      |ImpCabec- ajuste titulo invertido.        |±±  
±±|Claudinei S.|16/08/12|TFPDGA|AjustaSX1T-inclusao de Sepelio e Natalidad|±± 
±±|            |        |      |nas opcoes das perguntas do relatorio.    |±± 
±±|M. Silveira |22/02/13|TGMABG|Ajustes realizados para adequacao ao novo |±± 
±±|            |        |      |formato conforme determinacao legal.      |±±
±±|M. Silveira |28/03/13|TGXIKL|Corrigido parametros ao chamar a ImpRodape|±±
±±|M. Silveira |26/06/13|THMAZ7|Incluido totalizador para Montante Base.  |±±
±±|Claudinei S.|07/11/13|THYUYN|Ajustada a quebra da pagina para a correta|±±
±±|            |        |      |impressao do totalizador.                 |±±
±±|M. Silveira |18/04/14|      |Reformulacao p/ atendimento de legislacao:|±±
±±|            |        |      |Impressao de dados dos movimentos mensal/ |±±
±±|            |        |      |acumulados. Impressao de todos subsidios  |±±
±±|            |        |      |numa unica opcao. Opcao de gerar p/ varios|±±
±±|            |        |      |Processos e Roteiros.                     |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function GPERSUB()

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Locais (Basicas)                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local cDesc1 		:= STR0001		//"Planilla de Subsidio Prenatales/Lactancia/Sepelio/Natalidad"
Local cDesc2 		:= STR0002		//"Se imprimira de acuerdo con los parametros solicitados por el usuario."
Local cDesc3 		:= STR0003		//""Obs.: Debe imprimirse un Formulario Mensual para cada Filial.""
Local cString		:= "RG1"        // alias do arquivo principal (Base)
Local cMsgDic		:= ""			//Mensagem para validacao de dicionario de dados

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Private(Basicas)                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private nomeprog	:= "GPERSUB"
Private aReturn 	:= { , 1,, 2, 2, 1,"",1 }	
Private nLastKey 	:= 0
Private cPerg   	:= "GPRSUB"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis Utilizadas na funcao de Impressao                  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private Titulo	:= STR0001		//"Planilla de Subsidio Prenatales/Lactancia/Sepelio/Natalidad" - titulo da janela de pergunte
Private nTamanho:= "M" 
Private nOrdem         
Private nTipo
Private cFilialDe   := ""
Private cFilialAte  := "" 
Private cMes		:= ""
Private cAno		:= ""
Private cMatDe      := ""
Private cMatAte     := ""
Private cCustoDe    := ""
Private cCustoAte   := ""
Private cNota		:= ""   
Private cElaborador	:= "" 
Private cProcesso	:= ""
Private cRoteiro	:= ""
Private nEmpresa	:= 0
Private nMunicipio	:= 0
Private lPage1 		:= .T.
Private dDataRef
Private lPreLact
Private lEnd
Private oPrint
 
AjustaSX1T()

//Checa se atualizacao obrigatoria que impede a geracao do relatorio
fChkUpd( @cMsgDic )
If !Empty(cMsgDic)
	MsgAlert( cMsgDic ) 
	Return()
EndIf

pergunte("GPRSUB",.F.)  

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Envia controle para a funcao SETPRINT                        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
wnrel:="GPERSUB"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,,,nTamanho)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros                         ³
³ mv_par01        //  Filial De						           ³ 
³ mv_par02        //  Filial Ate					           ³
³ mv_par03        //  Mes/Ano?     				               |
³ mv_par04        //  Matricula De                             ³
³ mv_par05        //  Matricula Ate                            ³
³ mv_par06        //  Centro de Custo De                       ³
³ mv_par07        //  Centro de Custo Ate                      ³
³ mv_par08        //  Nota                                     ³               
³ mv_par09        //  Empresa                                  ³
³ mv_par10        //  Municipio                                ³
³ mv_par11        //  Elaborado por                            ³
³ mv_par12        //  Processos ?              				   ³    
³ mv_par13        //  Roteiros?                          	   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
nOrdem   := aReturn[8]

cFilialDe 	:= mv_par01
cFilialAte  := mv_par02 
cMes 		:= substr( mv_par03, 1, 2 ) 
cAno 		:= substr( mv_par03, 3, 4 )
cMatDe		:= mv_par04
cMatAte     := mv_par05
cCustoDe    := mv_par06
cCustoAte   := mv_par07            
cNota		:= mv_par08
nEmpresa	:= mv_par09
nMunicipio	:= mv_par10
cElaborador	:= mv_par11   
cProcesso	:= mv_par12
cRoteiro	:= mv_par13

dDataRef := ctod("01/"+cMes+ "/"+cAno)

//-- Objeto para impressao grafica
oPrint     := TMSPrinter():New( Titulo )                             
oPrint:SetLandscape()	//Imprimir Somente Paisagem
  
											 
RptStatus({|lEnd| IMPLAC(@lEnd,wnRel,cString,.F. )},Capital(Titulo))   

oPrint:Preview() //Visualiza impressao grafica antes de imprimir
                                                                              
Return                       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMPLAC    ºAutor  ³Erika Kanamori      º Data ³  02/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IMPLAC()

Local aCodFol
Local cPeriodos		:= ""
Local aPerAberto    := {}
Local aPerFechado   := {}
Local aPerTodos		:= {}
Local dDataImp
Local dDataIni
Local dDataFim
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis para controle em ambientes TOP.                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
Local nTamCod	:= 0
Local nReg		:= 0
Local cFilUlt  	:= ""
Local cVerbas	:= ""
Local cPdLac	:= ""
Local cPdPre	:= ""
Local cPdNat	:= ""
Local cPdSep	:= ""
Local cFilFun	:= ""
Local cAuxTxt	:= ""
Local cText		:= ""
Local cQrySRA	:= "SRA"
Local cQrySRC	:= "SRC"
Local cQrySRD	:= "SRD"
Local lTabSRC	:= .F.
Local lTabSRD	:= .F.
Local nAux
Local vP1,vP2,vP3,vP4,vP5
 
Private nFilTotP  := 0
Private nFilTotL  := 0
Private nFilTotN  := 0
Private nFilTotS  := 0
Private nLinha    := 809 
Private aInfo	  := {}
Private aLacPre	  := Array(0)
Private aSepNat	  := Array(0)
Private cCidade   := ""
Private oFont08, oFont09, oFont10, oFont11n, oFont14n  

	oFont08	:= TFont():New("Courier New",08,08,,.F.,,,,.T.,.F.)
	oFont09	:= TFont():New("Courier New",09,09,,.F.,,,,.T.,.F.)
	oFont10 := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
	oFont11n:= TFont():New("Courier New",10,10,,.T.,,,,.T.,.F.) //Negrito
	oFont14n:= TFont():New("Courier New",14,14,,.T.,,,,.T.,.F.) //Negrito

nEpoca:= SET(5,1910)  //MUDAR ANO PARA 4 DIGITOS 
SET CENTURY ON                      

dDataIni	:= CToD(Transform(cToD("01/"+cMes+"/"+cAno),"99")+"/"+cMes+"/"+cAno) 	  
dDataFim	:= CToD(Transform(f_UltDia(cToD("01/"+cMes+"/"+cAno)),"99")+"/"+cMes+"/"+cAno) 	  
dDataImp	:= cAno + cMes


//Carrega e trata para query os processos selecionados
If !Empty(cProcesso)
	nTamCod := GetSx3Cache( "RCJ_CODIGO" , "X3_TAMANHO" )
	For nReg := 1 to Len(cProcesso) Step 5
		If Len(Subs(cProcesso,nReg,5)) < nTamCod
			cAuxTxt := Subs(cProcesso,nReg,5) + Space(nTamCod - Len(Subs(cProcesso,nReg,5)))
		Else
			cAuxTxt := Subs(cProcesso,nReg,5)
		EndIf
		If !Empty( cAuxTxt )
			fRetPerComp( cMes, cAno, ,cAuxTxt, , @aPerAberto, @aPerFechado, @aPerTodos, .F. )
			cText += cAuxTxt
			If( nReg+5 ) <= Len(cProcesso)
				cText += "','"
			EndIf
		EndIf
	Next nReg
	cProcesso := cText	
EndIf

//Carrega e trata para query periodos conforme os processos selecionados
If Len(aPerAberto) > 0
	lTabSRC := .T.
	For nAux:= 1 to Len(aPerAberto)
		cPeriodos += If( nAux > 1, "','", "") + aPerAberto[nAux][1]
	Next nAux
ElseIf Len(aPerFechado) > 0 
	lTabSRD := .T.
	For nAux:= 1 to Len(aPerFechado)
		cPeriodos += If( nAux > 1, "','", "") + aPerFechado[nAux][1]
	Next nAux
EndIf

//Carrega e trata para query os roteiros selecionados
If !Empty(cRoteiro)          
	cAuxTxt	:= ""
	cText 	:= ""
	nTamCod := GetSx3Cache( "RY_CALCULO", "X3_TAMANHO" )
	For nReg := 1 to Len(cRoteiro) Step 3
		If Len(Subs(cRoteiro,nReg,3)) < nTamCod
			cAuxTxt := Subs(cRoteiro,nReg,3) + Space(nTamCod - Len(Subs(cRoteiro,nReg,3)))
		Else
			cAuxTxt := Subs(cRoteiro,nReg,3)
		EndIf			
		cText += cAuxTxt
		If( nReg+5 ) <= Len(cRoteiro)
			cText += "','"
		EndIf
	Next nReg
	cRoteiro := cText	
EndIf


//Montagem da query para os funcionarios
BeginSql alias cQrySRA

	SELECT 	SRA.RA_FILIAL, 	SRA.RA_MAT, 	SRA.RA_PROCES, 	SRA.RA_NOME, 	SRQ.RQ_FILIAL, 
			SRQ.RQ_NOME, 	SRQ.RQ_VERBFOL, SRQ.RQ_TPBENEF, SRQ.RQ_DTINI, 	SRQ.RQ_DTFIM
	FROM %table:SRA% SRA       

	INNER JOIN %table:SRQ% SRQ
    ON 	SRA.RA_FILIAL 	= SRQ.RQ_FILIAL AND 
    	SRA.RA_MAT 		= SRQ.RQ_MAT

	WHERE 	SRA.RA_FILIAL BETWEEN %exp:cFilialDe% AND %exp:cFilialAte% AND
			SRA.RA_MAT BETWEEN %exp:cMatDe% AND %exp:cMatAte% AND
			SRA.RA_PROCES IN (%exp:(cProcesso)%) AND
			SRQ.RQ_TPBENEF IN ('1','2','3','4') AND 
			SUBSTRING(SRQ.RQ_DTINI,1,6) <= ( %exp:dDataImp% ) AND SUBSTRING(SRQ.RQ_DTFIM,1,6) >= ( %exp:dDataImp% ) AND
			SRQ.%notDel% AND 
			SRA.%notDel%
	
    ORDER BY SRA.RA_FILIAL, SRA.RA_MAT, SRQ.RQ_TPBENEF
    
EndSql

If !(fInfo(@aInfo,(cQrySRA)->RA_FILIAL)) //Carrega dados da filial
	Return
EndIf

While (cQrySRA)->( !Eof() )

	If cFilUlt <> (cQrySRA)->RA_FILIAL//se a filial eh diferente da q acabou de imprimir, imprime rodape e         		   		

		//Carrega Variaveis Codigos Da Folha
		If !fP_CodFol(@aCodFol,(cQrySRA)->RA_FILIAL)
			Return
		Endif 

		fInfo(@aInfo,(cQrySRA)->RA_FILIAL) //Carrega dados da filial	
        
		cCidade 	:= aInfo[5]	
		cFilUlt		:= (cQrySRA)->RA_FILIAL 
		cVerbas	:= aCodFol[738,1]+"','"+aCodFol[739,1]+"','"+aCodFol[740,1]+"','"+aCodFol[741,1]
		cPdPre	:= aCodFol[738,1] //Pre-Natal
		cPdLac	:= aCodFol[740,1] //Lactancia
		cPdSep	:= aCodFol[741,1] //Sepelio
		cPdNat	:= aCodFol[739,1] //Natalidad
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Procura na SRC registros do funcionario no periodo aberto, se houver   |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTabSRC .And. cFilFun <> (cQrySRA)->(RA_FILIAL+RA_MAT)
		If Select(cQrySRC) > 0
			(cQrySRC)->(dbCloseArea())	
		EndIf
		BeginSql alias cQrySRC
			SELECT 	SRC.RC_FILIAL, SRC.RC_MAT, SRC.RC_PROCES, SRC.RC_ROTEIR, SRC.RC_PD, SRC.RC_PERIODO, SRC.RC_SEMANA, SRC.RC_VALOR
			FROM %table:SRC% SRC
			WHERE 	SRC.RC_FILIAL = %exp:(cQrySRA)->RA_FILIAL% AND
					SRC.RC_MAT = %exp:(cQrySRA)->RA_MAT% AND
					SRC.RC_PROCES = %exp:(cQrySRA)->RA_PROCES% AND
					SRC.RC_ROTEIR IN (%exp:cRoteiro%) AND
					SRC.RC_PD IN (%exp:cVerbas%) AND
					SRC.RC_PERIODO IN (%exp:cPeriodos%) AND
					SRC.%notDel%
		    ORDER BY SRC.RC_FILIAL, SRC.RC_MAT, SRC.RC_PD
		EndSql		
		cFilFun := (cQrySRA)->(RA_FILIAL+RA_MAT)
	EndIf
	
	If lTabSRC
		While (cQrySRC)->( !Eof() ) .And. (cQrySRA)->(RA_FILIAL+RA_MAT) == (cQrySRC)->(RC_FILIAL+RC_MAT)
		
			vP1 := (cQrySRA)->RA_FILIAL //Filial do funcionario
			vP2 := (cQrySRA)->RA_NOME //Nome do funcionario
			vP3 := (cQrySRA)->RQ_NOME //Nome do Beneficiario
			vP4 := (cQrySRC)->RC_VALOR //Valor do Beneficio
			vP5 := If( dDataImp == AnoMes( StoD((cQrySRA)->RQ_DTINI) ), 1, DateDiffMonth(dDataRef,StoD((cQrySRA)->RQ_DTINI))+1 ) //Numero do Beneficio
	                                                
			If (cQrySRA)->RQ_TPBENEF == "1" .And. (cQrySRC)->RC_PD $ cPdPre //Pre Natal
				Aadd( aLacPre, { vP1, vP2, vP3, vP4, vP5, 1, 0 } )
			Endif
			If (cQrySRA)->RQ_TPBENEF == "2" .And. (cQrySRC)->RC_PD $ cPdLac //Lactancia
				Aadd( aLacPre, { vP1, vP2, vP3, vP4, vP5, 0, 1 } )
			Endif
			If (cQrySRA)->RQ_TPBENEF == "3" .And. (cQrySRC)->RC_PD $ cPdNat //Natalidade
				Aadd( aSepNat, { vP1, vP2, vP3, vP4, vP5, 1, 0 } )
			Endif
			If (cQrySRA)->RQ_TPBENEF == "4" .And. (cQrySRC)->RC_PD $ cPdSep //Sepelio
				Aadd( aSepNat, { vP1, vP2, vP3, vP4, vP5, 0, 1 } )
			Endif			

	 		(cQrySRC)->(dbSkip())
		End 
		(cQrySRC)->( dbGoTop() )
	EndIf


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Procura na SRD registros do funcionario no periodo fechado, se houver  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If lTabSRD .And. cFilFun <> (cQrySRA)->(RA_FILIAL+RA_MAT)
		If Select(cQrySRD) > 0
			(cQrySRD)->(dbCloseArea())	
		EndIf
		BeginSql alias cQrySRD
			SELECT 	SRD.RD_FILIAL, SRD.RD_MAT, SRD.RD_PROCES, SRD.RD_ROTEIR, SRD.RD_PD, SRD.RD_PERIODO, SRD.RD_SEMANA, SRD.RD_VALOR
			FROM %table:SRD% SRD
			WHERE 	SRD.RD_FILIAL = %exp:(cQrySRA)->RA_FILIAL% AND
					SRD.RD_MAT = %exp:(cQrySRA)->RA_MAT% AND
					SRD.RD_PROCES = %exp:(cQrySRA)->RA_PROCES% AND
					SRD.RD_ROTEIR IN (%exp:cRoteiro%) AND					
					SRD.RD_PD IN (%exp:cVerbas%) AND
					SRD.RD_PERIODO IN (%exp:cPeriodos%) AND
					SRD.%notDel%
		    ORDER BY SRD.RD_FILIAL, SRD.RD_MAT, SRD.RD_PD
		EndSql		
		cFilFun := (cQrySRA)->(RA_FILIAL+RA_MAT)
	EndIf
	
	If lTabSRD
		While (cQrySRD)->( !Eof() ) .And. (cQrySRA)->(RA_FILIAL+RA_MAT) == (cQrySRD)->(RD_FILIAL+RD_MAT)
		
			vP1 := (cQrySRA)->RA_FILIAL //Filial do funcionario
			vP2 := (cQrySRA)->RA_NOME //Nome do funcionario
			vP3 := (cQrySRA)->RQ_NOME //Nome do Beneficiario
			vP4 := (cQrySRD)->RD_VALOR //Valor do Beneficio
			vP5 := If( dDataImp == AnoMes( StoD((cQrySRA)->RQ_DTINI) ), 1, DateDiffMonth(dDataRef,StoD((cQrySRA)->RQ_DTINI)) ) //Numero do Beneficio
	                                                
			If (cQrySRA)->RQ_TPBENEF == "1" .And. (cQrySRD)->RD_PD $ cPdPre //Pre Natal
				Aadd( aLacPre, { vP1, vP2, vP3, vP4, vP5, 1, 0 } )
			Endif
			If (cQrySRA)->RQ_TPBENEF == "2" .And. (cQrySRD)->RD_PD $ cPdLac //Lactancia
				Aadd( aLacPre, { vP1, vP2, vP3, vP4, vP5, 0, 1 } )
			Endif
			If (cQrySRA)->RQ_TPBENEF == "3" .And. (cQrySRD)->RD_PD $ cPdNat //Natalidade
				Aadd( aSepNat, { vP1, vP2, vP3, vP4, vP5, 1, 0 } )
			Endif
			If (cQrySRA)->RQ_TPBENEF == "4" .And. (cQrySRD)->RD_PD $ cPdSep //Sepelio
				Aadd( aSepNat, { vP1, vP2, vP3, vP4, vP5, 0, 1 } )
			Endif			

	 		(cQrySRD)->(dbSkip())
		End 
		(cQrySRD)->( dbGoTop() )
	EndIf		    

	(cQrySRA)->( DbSkip() )	
	
EndDo

(cQrySRA)->(dbCloseArea())

If Len(aLacPre) > 0
	ImpCabec("1")
EndIf

If Len(aSepNat) > 0
	ImpCabec("2")
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpCabec  ºAutor  ³Erika Kanamori      º Data ³  02/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpCabec(cTipo)                             

Local cTpEmp   := ""
Local cMunic   := ""
Local cDescMes := ""
Local cSubsid  := ""
Local cColuna1 := ""
Local cColuna2 := ""
Local nX 	   := 0

If cTipo == "1"
	cColuna1 := "PRE NATAL" //STR0033 "PRE NATAL"
	cColuna2 := STR0034 //"LACTANCIA"
	cSubsid  := "SUBSIDIO EN ESPECIE"	//STR0030 "SUBSIDIO EN ESPECIE"
Else
	cColuna1 := "NATALIDAD"				//STR0036 NATALIDAD
	cColuna2 := "SEPELIO"				//STR0037 SEPELIO
	cSubsid  := "SUBSIDIO EN DINERO"	//STR0031 "SUBSIDIO EN DINERO"
EndIf

If lPage1

	oPrint:StartPage() 			//Inicia uma nova pagina   
	
	cTpEmp   := If( nEmpresa == 1, 	"PUBLICA(   )      PRIVADA( X )", "PUBLICA( X )      PRIVADA(   )" )
	cMunic   := If( nMunicipio == 1, "URBANO( X )      RURAL(   )", "URBANO(   )      RURAL( X )" )
	cDescMes := UPPER( MesExtenso(cMes)+" "+cAno )

	oPrint:say ( 0080, 1200, "MINISTERIO DA SALUD Y DEPORTES", oFont14n )
	oPrint:say ( 0150, 1100, "INSTITUTO NACIONAL DE SEGUROS DE SALUD", oFont14n )
	
	oPrint:box ( 0300, 0030, 0660, 3160)   							//BOX com os dados da empresa
	
	oPrint:say ( 0310, 0050, STR0024, oFont10) 						//Razao social do empregador
	oPrint:line( 0300, 2180, 0660, 2180) 							//Linha Vertical
	oPrint:line( 0350, 0030, 0350, 2180) 							//Linha horizontal
	oPrint:line( 0350, 2780, 0350, 3160) 							//Linha horizontal
	
	oPrint:say ( 0310, 2200, "SUBSIDIO CORRESPONDIENTE", oFont10)  //Subsidio Correpondente
	oPrint:line( 0300, 2780, 0660, 2780) 							//Linha Vertical
	
	oPrint:say ( 0310, 2800, STR0039, 		oFont10)				//Elaborado por
	oPrint:say ( 0370, 2800, cElaborador, 	oFont10)				//Elaborado por
	
	oPrint:say ( 0360, 2400, "AL MES", 		oFont10)
	oPrint:say ( 0370, 0050, aInfo[2], 		oFont10)				//Nome da empresa
	oPrint:line( 0420, 0030, 0420, 2780) 							//Linha horizontal
	oPrint:say ( 0490, 2200, cDescMes, 		oFont10)				//Mes por extenso do subsidio
	
	oPrint:say ( 0430, 0050, "NIT:", 		oFont10) 				//"NIT" 
	oPrint:say ( 0430, 0180, aInfo[8], 		oFont10)				//"NIT"
	oPrint:line( 0480, 0030, 0480, 2180) 							//Linha horizontal
	oPrint:line( 0480, 2780, 0480, 3160) 							//Linha horizontal  
	
	oPrint:say ( 0490, 0050, STR0025, 		oFont10) 				//"EMPRESA:"
	oPrint:say ( 0490, 0600, cTpEmp, 		oFont10) 				//"EMPRESA:"
	oPrint:say ( 0490, 1300, STR0026, 		oFont10)				//"DEPARTAMENTO:"
	oPrint:say ( 0490, 1600, aInfo[5], 		oFont10)				//"DEPARTAMENTO"
	oPrint:line( 0540, 0030, 0540, 2180) 							//Linha horizontal
	
	oPrint:say ( 0550, 0050, STR0040, 		oFont10) 	   		   	//"MUNICIPIO:"
	oPrint:say ( 0550, 1000, cMunic, 		oFont10)   		   		//"MUNICIPIO:"
	oPrint:line( 0600, 0030, 0600, 2180) 							//Linha horizontal
	oPrint:line( 0600, 2780, 0600, 3160) 			   				//Linha horizontal
	
	oPrint:say ( 0610, 0050, STR0027, 		oFont10) 	   			//"ENDERECO"
	oPrint:say ( 0610, 0300, aInfo[4], 		oFont10)				//"ENDERECO"
	oPrint:say ( 0610, 1400, STR0028,		oFont10) 				//"TELEFONO/FAX:"
	oPrint:say ( 0610, 1700, aInfo[10], 	oFont10)				//"TELEFONO/FAX:"
	oPrint:say ( 0610, 2910, STR0029, 		oFont10) 				//"FIRMA"
	
	oPrint:say ( 0700, 1350, cSubsid, 		oFont11n)   			//"SUBSIDIO"

	//TITULO DOS DADOS DOS FUNCIONARIOS
	oPrint:box ( 0760, 0030, 0810, 3160)   
	
	oPrint:say ( 0770, 0050, STR0011, oFont10) 		  		//"NOMBRE DEL TRABAJADOR" 
	oPrint:line( 0760, 0650, 0810, 0650)
	
	oPrint:say ( 0770, 0660, STR0012, oFont10) 		  		//"BENEFICIARIO"   
	oPrint:line( 0760, 1260, 0810, 1260)
	
	oPrint:say ( 0770, 1270, STR0032, oFont10) 		   		//"FECHA"
	oPrint:line( 0760, 1470, 0810, 1470)
	
	oPrint:say ( 0770, 1480, cColuna1, oFont10) 			//"PRE NATAL ou NATALIDADE"
	oPrint:line( 0760, 1780, 0810, 1780)
	
	oPrint:say ( 0770, 1790, cColuna2, oFont10) 			//"LACTANCIA ou SEPELIO"
	oPrint:line( 0760, 2080, 0810, 2080)
	
	lPage1 := .F.
	
EndIf

If cTipo == "1"
	//IMPRESSAO DO SUBSIDIO PRE NATAL OU LACTANCIA
	oPrint:say ( 0770, 2090, "No. DE SUBS", oFont10)	//"No. DE SUBS" 
	oPrint:line( 0760, 2390, 0810, 2390)
	oPrint:say ( 0770, 2400, "MONTO BASE", oFont10) 	//"MONTO BASE"
	oPrint:line( 0760, 2780, 0810, 2780)
	oPrint:say ( 0770, 2910, STR0016, oFont10) 			//"FIRMAS"    
Else
	//IMPRESSAO DO SUBSIDIO NATALIDADE OU SEPELIO
	nLinha += 200

	oPrint:say ( nLinha, 1350, cSubsid, 		oFont11n)   //"SUBSIDIO"	

	oPrint:say ( nLinha+70, 0050, STR0011, oFont10) 		//"NOMBRE DEL TRABAJADOR" 
	oPrint:line( nLinha+60, 0650, (nLinha+110), 0650)

	oPrint:say ( nLinha+70, 0660, STR0012, oFont10) 		//"BENEFICIARIO"   
	oPrint:line( nLinha+60, 1260, (nLinha+110), 1260)

	oPrint:say ( nLinha+70, 1270, STR0032, oFont10) 		//"FECHA"
	oPrint:line( nLinha+60, 1470, (nLinha+110), 1470)
	
	oPrint:say ( nLinha+70, 1480, cColuna1, oFont10) 		//"PRE NATAL ou NATALIDADE"
	oPrint:line( nLinha+60, 1780, (nLinha+110), 1780)
	
	oPrint:say ( nLinha+70, 1790, cColuna2, oFont10) 		//"LACTANCIA ou SEPELIO"
	oPrint:line( nLinha+60, 2080, (nLinha+110), 2080)
	
	oPrint:say ( nLinha+70, 2350, "MONTO BASE", oFont10) 	//"MONTO BASE"
	oPrint:line( nLinha+60, 2780, (nLinha+110), 2780)
	
	oPrint:say ( nLinha+70, 2910, STR0016, oFont10) 		//"FIRMAS"	

	oPrint:box ( nLinha+60, 0030, (nLinha+110), 3160)   	//BOX	

	nLinha += 110
	
EndIf

If cTipo == "1"
	For nX := 1 To Len(aLacPre)
		ImpInfFunc(nX, nLinha, cTipo, aLacPre[nX,6], aLacPre[nX,7] )
		nFilTotP += aLacPre[nX,6] //Total Prenatal
		nFilTotL += aLacPre[nX,7] //Total Lactancia
		nLinha += 100
		If nLinha >= 2150
			nLinha := 150
			oPrint:Endpage()
			lQueb := .T.			
		Endif
	Next nX
	ImpRodape(nLinha,cTipo)
Else
	For nX := 1 To Len(aSepNat)
		ImpInfFunc(nX, nLinha, cTipo, aSepNat[nX,6], aSepNat[nX,7] )
		nFilTotN += aSepNat[nX,6] //Total Natalidade
		nFilTotS += aSepNat[nX,7] //Total Sepelio
		nLinha += 100
		If nLinha >= 2150
			oPrint:Endpage()            
			nLinha := 150	
		Endif		
	Next nX	
	ImpRodape(nLinha,cTipo)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpInfFuncºAutor  ³Erika Kanamori      º Data ³  02/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Static function ImpInfFunc(nReg, nLinha, cTipo, nCOL1, nCOL2) 
          
Local aDados  := {}

DEFAULT nCOL1 := 0
DEFAULT nCOL2 := 0

aDados := If( cTipo == "1", aLacPre, aSepNat )

oPrint:line( nLinha, 0030, nLinha, 3160) 					//Linha horizontal
oPrint:box ( nLinha, 0030, (nLinha+100), 3160)   			//BOX

oPrint:say ( (nLinha+60), 0050, aDados[nReg,2], oFont08) 	//"Nome do Funcionario
oPrint:line( nLinha, 0650, (nLinha+100), 0650)				//Linha Vertical

oPrint:say ( (nLinha+60), 0660, aDados[nReg,3], oFont08) 	//"Nome do Beneficiario
oPrint:line( nLinha, 1260, (nLinha+100), 1260)				//Linha Vertical

oPrint:say ( (nLinha+60), 1270, DtoC(dDataRef), oFont08)	//DATA
oPrint:line( nLinha, 1470, (nLinha+100), 1470) 			//Linha Vertical

oPrint:say( (nLinha+60), 1480, cValToChar(nCOL1), oFont08) //PRE NATAL ou NATALIDAD
oPrint:line( nLinha, 1780, (nLinha+100), 1780)				//Linha Vertical
                                                                   
oPrint:say( (nLinha+60), 1790, cValToChar(nCOL2), oFont08) //LACTANCIA ou SEPELIO
oPrint:line( nLinha, 2080, (nLinha+100), 2080)				//Linha Vertical

If cTipo == "1"
	oPrint:say ( (nLinha+60), 2090,cValToChar(aDados[nReg,5]),oFont08) //"NUM. SUBSIDIOS"
	oPrint:line( nLinha, 2390, (nLinha+100), 2390)
	oPrint:say ( (nLinha+60), 2400, Transform(aDados[nReg,4], "99,999,999.99"), oFont08) //"MONTO BASE"
	oPrint:line( nLinha, 2780, (nLinha+100), 2780)
Else
	oPrint:say ( (nLinha+60), 2300, Transform(aDados[nReg,4], "99,999,999.99"), oFont08) //"MONTO BASE"
	oPrint:line( nLinha, 2780, (nLinha+100), 2780)
EndIf

Return     
      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpRodape ºAutor  ³Erika Kanamori      º Data ³  02/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                              
Static Function ImpRodape(nLinha,cTipo)

oPrint:box ( nLinha, 1470, (nLinha+100), 2080) 				//Box do Rodape - Numero de Casos

oPrint:say ( nLinha+30, 1100, STR0038, oFont10)					//"NUMERO DE CASOS"

If cTipo == "1"  
	oPrint:say ( nLinha+30, 1480, cValToChar(nFilTotP), oFont10)	//"TOTAL PRE NATAL
	oPrint:say ( nLinha+30, 1790, cValToChar(nFilTotL), oFont10)	//"TOTAL LACTANCIA
Else
	oPrint:say ( nLinha+30, 1480, cValToChar(nFilTotN), oFont10)	//"TOTAL NATALIDADE
	oPrint:say ( nLinha+30, 1790, cValToChar(nFilTotS), oFont10)	//"TOTAL SEPELIO
EndIf

oPrint:line( nLinha, 1780, nLinha+100, 1780)					//Linha Vertical

If cTipo == "2"
	oPrint:EndPage()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ fChkUpd  º Autor ³M. Silveira         º Data ³  18/08/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Checa atualizacoes obrigatorias                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPERSUB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fChkUpd( cMsg )

DEFAULT cMsg := ""

	If !CpoUsado( "RQ_TPBENEF" )
		cMsg := fRhUpdMsg( 256 )
	EndIf

Return(cMsg)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ AjustaSX1º Autor ³Erika Kanamori      º Data ³  01/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Criacao de Perguntas no SX1                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPERSUB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function AjustaSx1T()

Local cPerg 	:= "GPRSUB"
Local cHlp		:= ""
Local aRegs 	:= {}
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local aHlpPor	:= {}
Local aHlpSpa	:= {}
Local aHlpEng	:= {}
Local cHelp

//Recria grupo de perguntas GPERSUB
dbSelectArea("SX1")
SX1->(dbSetOrder(RetOrder( "X1_GRUPO+X1_ORDEM" )))			
If !SX1->( dbSeek(PADR(cPerg, LEN(SX1->X1_GRUPO))+"13") )
	Do While AllTrim(SX1->X1_GRUPO) $ cPerg
		SX1->( RecLock( "SX1", .F., .T. ) )
		SX1->( dbDelete()) 
		SX1->( MsUnLock())     
		SX1->( dbSkip())
		lAtualiza := .T.
	EndDo
EndIf

aHelpPor := {{'Informe o tipo de relatório desejado'},;
			{'Informe o mês e o ano desejado'},;
			{'Insira informações adicionais no rodapé do relatório'}}
aHelpSpa := {{'Informe el tipo de formulario desejado'},;
			{'Informe el mes y año desejado'},;
			{'Insira informaciones adicionales en el rodape del relatorio'}}
aHelpEng := {{'Inform the form type you wish to print'},;
			{'Inform the month and year you wish'},;
			{'Input addicional information on the footer of the form'}}
cHelp := {".GPRSUB01.",".GPRSUB04.", ".GPRSUB09."}


aHlpPor := {	"Informe se a empresa é Pública ou ",;
				"Privada." }
aHlpEng := {	"Informe se a empresa é Pública ou ",;
				"Privada." }
aHlpSpa := {	"Informe si la empresa es Pública ",;
				"o Privada." }
cHlp  	:= ".GPRSUB10."
PutSX1Help("P"+cHlp,aHlpPor,aHlpEng,aHlpSpa)

aHlpPor := {	"Informe se o município da empresa é",;
				"Urbano ou Rural." }
aHlpSpa := {	"Informe se o município da empresa é",;
				"Urbano ou Rural." }          
aHlpSpa := {	"Informe si el municipio de la      ",;
				"empresa es Urbano o Rural." }
cHlp  	:= ".GPRSUB11."
PutSX1Help("P"+cHlp,aHlpPor,aHlpEng,aHlpSpa)


aHlpPor := {	"Informe o nome do responsável pela ",;
				"elaboração desse relatório." }
aHlpEng := {	"Informe o nome do responsável pela  ",;
				"elaboração desse relatório." }
aHlpSpa := {	"Informe el nombre del responsable por",;
				"la elaboración de ese informe." }
cHlp  := ".GPRSUB12."
PutSX1Help("P"+cHlp,aHlpPor,aHlpEng,aHlpSpa)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³             Grupo		Ordem	Perg.Port.					Perg.Esp.						Perg.Ingles				Variavel		Tipo	Tamanho				Decimal	Presel	GSC		Valid							Var01			Def01             		DefSPA1           	DefEng1				Cnt01	Var02	Def02			DefSpa2				DefEng2	        	Cnt02	Var03    Def03	DefSpa3    DefEng3    	Cnt03     Var04		Def04	DefSpa4      DefEng4	Cnt04		Var05     Def05     DefSpa5     DefEng5     Cnt05  	  XF3      GrgSxg     cPyme    aHelpPor    	aHelpEng		aHelpSpa      	cHelp        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
Aadd( aRegs,{ cPerg,	'01', 	"Filial De ?"				, "¿De Sucursal?"				, "From Brench?"		,  "mv_ch1" ,	"C" ,	FWGETTAMFILIAL,		0   ,   0   , 	"G" ,	""          ,					"MV_PAR01" ,	""             			,    ""           	,    ""          	,""   	," "  	,""            	,   ""            	,""   	    		," "   	," "  	," "    ," "      , " "    ,   " "   	,  " "   	,  " "  , " "        , " "    	," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "XM0",     "033" ,   "S"   ,  ""       	,   ""       	, ""         	,".RHFILDE."} )
Aadd( aRegs,{ cPerg,	'02', 	"Filial Até ?"				, "¿A Sucursal?"				, "To Brench?"			,  "mv_ch2" ,  	"C" ,	FWGETTAMFILIAL,		0   ,   0   , 	"G" ,	"naovazio"  ,					"MV_PAR02" ,	""             	   		,    ""           	,    ""          	,""   	," "  	,""            	,   ""           	,""   	    		," "   	," "  	," "    ," "      , " "    ,   " "   	,  " "   	,  " "  , " "        , " "    	," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "XM0",     "033" ,   "S"   ,  ""       	,   ""       	, ""         	,".RHFILAT."} )
Aadd( aRegs,{ cPerg,	'03', 	"Mes/Ano?"					, "¿Mes/Ano"					, "Month/Year?"			,  "mv_ch3" ,  	"C" ,	6,					0	,	0   , 	"G" ,	"FCHKCOMP()",					"MV_PAR03" ,	""             	   		,    ""           	,    ""   	   	 	,""   	," "  	,""            	,   ""           	,""   	    		," "   	," "  	," "    ," "      , " "    ,   " "  	,  " "   	,  " "  , " "        , " "    	," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,aHelpPor[2]	,	aHelpEng[2] ,aHelpSpa[2]	,cHelp[2]   } )
Aadd( aRegs,{ cPerg,	'04', 	"Matrícula De?"				, "¿De Matricula?"				, "From Registration?"	,  "mv_ch4" ,  	"C" ,	6,					0	,	0   , 	"G" ,	""          ,					"MV_PAR04" ,	""             	  		,    ""            	,    ""   	   	 	,""   	," "  	,""            	,   ""           	,""   	    		," "   	," "  	," "    ," "      , " "    ,   " "   	,  " "   	,  " "  , " "        , " "    	," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "SRA",     " "   ,   "S"   ,  ""       	,   ""       	, ""         	,".RHMATD." } )
Aadd( aRegs,{ cPerg,	'05', 	"Matrícula Até?"			, "¿A Matricula?"				, "To Registration?"	,  "mv_ch5" ,  	"C" ,   6,					0	,	0   , 	"G" ,	"naovazio"  ,					"MV_PAR05" ,	""             	  		,    ""            	,    ""  	   	   	,""   	," "  	,""            	,   ""           	,""   	    		," "   	," " 	," "    ," "      , " "    ,   " "   	,  " "   	,  " "  , " "        , " "    	," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "SRA",     " "   ,   "S"   ,  ""       	,   ""       	, ""         	,".RHMATA." } )
Aadd( aRegs,{ cPerg,	'06', 	"Centro de Custo De?"		, "¿De Centro de Costo?"		, "From Cost Center?"	,  "mv_ch6" ,  	"C" ,   9,					0	,   0   , 	"G" ,	""          ,					"MV_PAR06" ,	""             	 		,    ""            	,    "" 	      	,""  	," "  	,""            	,   ""           	,""   	    		," "   	," " 	," "    ," "      , " "    ,   " "   	,  " "   	,  " "  , " "        , " "    	," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "CTT",     "004" ,   "S"   ,  ""       	,   ""       	, ""         	,".RHCCDE." } )
Aadd( aRegs,{ cPerg,	'07', 	"Centro de Custo Até?"		, "¿A Centro de Costo?"		    , "To Cost Center?"		,  "mv_ch7" ,  	"C" ,   9,					0   ,   0   , 	"G" ,	"naovazio"  ,					"MV_PAR07" ,	""             	 		,    ""           	,    ""  	      	,""  	," "  	,""            	,   ""           	,""   	    		," "   	," " 	," "    ," "      , " "    ,   " "   	,  " "   	,  " "  , " "        , " "    	," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "CTT",     "004" ,   "S"   ,  ""       	,   ""       	, ""         	,".RHCCAT." } )
Aadd( aRegs,{ cPerg,	'08', 	"Nota"						, "¿Nota"						, "Observation"			,  "mv_ch8" ,  	"C" ,   60,					0   ,   0   , 	"G" ,	""          ,					"MV_PAR08" ,	""             	 		,    ""            	,    ""   	   	  	,""  	," "  	,""            	,   ""            	,""   	    		," "   	," " 	," "    ," "      , " "    ,   " "   	,  " "   	,  " "  , " "        , " "    	," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,aHelpPor[3]	,aHelpEng[3] 	,aHelpSpa[3]	,cHelp[3]   } )
Aadd( aRegs,{ cPerg,	'09', 	"Empresa"					, "¿Empresa"					, "Empresa"				,  "mv_ch9" ,  	"N" ,   1,				    0   ,   1   , 	"C" ,	"naovazio"  ,					"MV_PAR09" ,	"Privada"      	 		, "Privada"       	, "Privada"   	  	,"" 	," "  	,"Publica"     	,   "Publica"     	,"Publica"  		," "   	," "  	," "    ," "      , " "    ,   " "   	,  " "   	,  " "  , " "        , " "    	," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,{}		 		,{}		   		,{}				,".GPRSUB10."} )
Aadd( aRegs,{ cPerg,	'10', 	"Municipio?"				, "¿Municipio?"					, "¿Municipio?"			,  "mv_cha" ,  	"N" ,   1,				    0   ,   1   , 	"C" ,	"naovazio"  ,					"MV_PAR10" ,	"Urbano"       	 		, "Urbano"        	, "Urbano"   	  	,""  	," "  	,"Rural"       	,   "Rural"       	,"Rural"	   		," "   	," "  	," "    ," "      , " "    ,   " "   	,  " "   	,  " "  , " "        , " "    	," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,{}		 		,{}		   		,{}				,".GPRSUB11."} )
Aadd( aRegs,{ cPerg,	'11', 	"Elaborado Por?"			, "¿Elaborado Por?"				, "¿Elaborado Por?"		,  "mv_chb" ,  	"C" ,   15,				    0   ,   0   , 	"G" ,	""          ,					"MV_PAR11" ,	""             	 		, ""              	, 	 "" 	        ,"" 	," "  	,""            	,   ""           	,""   	    		," "   	," "  	," "    ," "      , " "    ,   " "   	,  " "   	,  " "  , " "        , " "    	," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,{}		 		,{}		   		,{}				,".GPRSUB12."} )
Aadd( aRegs,{ cPerg,	'12',	"Processos ?"   			, "¿Procesos?"      			, "Processes ?"			,  "mv_chc" ,	"C",	90,					0	,	0	, 	"G" , 	"fListProc() .and. NaoVazio()", "MV_PAR12" ,  	""			     		, ""		     	,    ""		     	,""   	," "  	,""				,   ""				,""				  	," "   	," "  	," "   	," "	  , " "    ,   " "      ,  " "      ,  " "  , " "   	 , " "      ," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,{}		 		,{}		   		,{}				,".RHPRO."   } ) 
Aadd( aRegs,{ cPerg,	'13',	"Roteiro ?"     			, "¿Procedimiento ?"			, "Advance ? " 			,  "mv_chd"	,	"C",	30,					0	,	0	, 	"G" , 	"fRoteiro() .and. NaoVazio()" , "MV_PAR13" ,  	""			     		, ""			    ,    ""		     	,""   	," "  	,""				,   ""				,""					," "   	," "  	," "    ," "   	  , " "    ,   " "    	,  " "   	,  " "  , " "   	 , " "   	," "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,{}		 		,{}		   		,{}				,".RHROT."   } ) 

ValidPerg(aRegs,cPerg,.T.)

Return