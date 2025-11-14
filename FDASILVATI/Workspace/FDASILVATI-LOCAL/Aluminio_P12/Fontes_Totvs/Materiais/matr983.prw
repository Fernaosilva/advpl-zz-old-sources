#INCLUDE "Matr983.ch"
#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATR983   บ Autor ณ Angelica N. Rabelo บ Data ณ  19/02/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Demonstrativo das operacoes no periodo que originaram o    บฑฑ
ฑฑบ          ณ calculo do valor do CRED. ICMS relativo a Oper. Propria    บฑฑ
ฑฑบ          ณ do Substituo (art. 271 do RICMS/SP) 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
 
Function MATR983

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cDesc1       := STR0001			//"Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := STR0002			//"de acordo com os parametros informados pelo usuario."
Local cDesc3       := STR0003   		//"Controle de cr้dito de ICMS nใo destacado"
Local cPict        := ""
Local titulo       := STR0003			//"Controle de cr้dito de ICMS nใo destacado"
Local nLin         := 80
Local Cabec1       := "------------------------------------------Registro de Saํda--------------------------------------------------------------+-------------------------------Registro de Entrada-----------------------------------+--Apura็ใo--
Local Cabec2       := "Emissใo  Produto                          Quantidade Doc./S้rie    ClienteLj    Base Icms Alํq.  Estorno Deb   Valor ICMS|Digitac. Emissใo    Quantidade Doc./S้rie    Fornec/Lj    Base Icms Alํq. Estorno Crd|  Cr้dito
Local Cabec3       := "------------------------------Registro de Saida----------------------------Documentos de Fornecedores Optantes do Simples Nacional-------------------------------Registro de Entrada---------------------------+--Apura็ใo--
Local Cabec4       := "Emissใo  Produto                          Quantidade Doc./S้rie    ClienteLj    Base Icms Alํq.  Estorno Deb   Valor ICMS|Digitac. Emissใo    Quantidade Doc./S้rie    Fornec/Lj    Base Icms Alํq. Estorno Crd|Cr้d.Simples
//- -------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------+------------------------------
//- 				   99/99/99 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 9.999.999,99 999999999/XXX XXXXXX/XX 9.999.999,99 99,99 9.999.999,99 9.999.999,99|99/99/99 99/99/99 9.999.999,99 999999999/XXX XXXXXX/XX 9.999.999,99 99,99 9999.999,99|9.999.999,99
//								 1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22        23
//					   012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//- -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//- 						T O T A L   A P U R A ว ร O                                               9.999.999,99                    9.999.999,99|                                                           9.999.999,99        9.999.999,99|9.999.999,99
Local imprime      := .T.
Local aOrd         := {}
Local cErro        := STR0004	        //"Tabela CDM (Controle do Credito ICMS Nao Destacado) nใo foi encontrada no dicionแrio."
Local cSolucao     := STR0005           //"Esta tabela CDM ้ necessแria para a gera็ใo da rotina, portanto serแ necessแrio efetuar os procedimentos destacados no boletim do compatibilizador UPDFIS que cria esta tabela e informa como alimentแ-la em movimenta็๕es anteriores."	                        
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private CbTxt      := ""
Private limite     := 220
Private tamanho    := "G"
Private nomeprog   := "MATR983" 
Private nTipo      := 15
Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := "MTR983"
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "MTR983" 
Private cString    := "CDM"

IF AliasIndic("CDM")

  If (("CDM")->(FieldPos("CDM_FILIAL"))>0 .and. ("CDM")->(FieldPos("CDM_DOCSAI"))>0 .and.;
  	  ("CDM")->(FieldPos("CDM_SERIES"))>0 .and. ("CDM")->(FieldPos("CDM_CLIENT"))>0 .and.;
	  ("CDM")->(FieldPos("CDM_LJCLI"))>0  .and. ("CDM")->(FieldPos("CDM_ITSAI"))>0  .and.;
	  ("CDM")->(FieldPos("CDM_PRODUT"))>0 .and. ("CDM")->(FieldPos("CDM_QTDVDS"))>0 .and.;
	  ("CDM")->(FieldPos("CDM_BSSAI"))>0  .and. ("CDM")->(FieldPos("CDM_ICMSAI"))>0 .and.;
	  ("CDM")->(FieldPos("CDM_ALQSAI"))>0 .and. ("CDM")->(FieldPos("CDM_UFSAI"))>0  .and.;	
	  ("CDM")->(FieldPos("CDM_DTSAI"))>0  .and. ("CDM")->(FieldPos("CDM_NSEQS"))>0  .and.;	
	  ("CDM")->(FieldPos("CDM_DOCENT"))>0 .and. ("CDM")->(FieldPos("CDM_SERIEE"))>0 .and.;
	  ("CDM")->(FieldPos("CDM_DTENT"))>0  .and. ("CDM")->(FieldPos("CDM_DTDGEN"))>0 .and.;
	  ("CDM")->(FieldPos("CDM_FORNEC"))>0 .and. ("CDM")->(FieldPos("CDM_LJFOR"))>0  .and.;
	  ("CDM")->(FieldPos("CDM_ITENT"))>0  .and. ("CDM")->(FieldPos("CDM_QTDENT"))>0 .and.;
	  ("CDM")->(FieldPos("CDM_BSENT"))>0  .and. ("CDM")->(FieldPos("CDM_ICMENT"))>0 .and.;
	  ("CDM")->(FieldPos("CDM_ALQENT"))>0 .and. ("CDM")->(FieldPos("CDM_UFENT"))>0  .and.;
	  ("CDM")->(FieldPos("CDM_NSEQE"))>0  .and. ("CDM")->(FieldPos("CDM_SALDO"))>0  .and.;
	  ("CDM")->(FieldPos("CDM_TIPO"))>0   .and. ("CDM")->(FieldPos("CDM_BASMAN"))>0 .and.;
	  ("CDM")->(FieldPos("CDM_ICMMAN"))>0 .and. ("CDM")->(FieldPos("CDM_ESTORN"))>0 .and.;
	  ("CDM")->(FieldPos("CDM_BSERET"))>0 .and. ("CDM")->(FieldPos("CDM_BSSRET"))>0 .and.;
	  ("CDM")->(FieldPos("CDM_CFENT"))>0 .and. ("CDM")->(FieldPos("CDM_CFSAI"))>0 .and.;
	  ("CDM")->(FieldPos("CDM_TIPODB"))>0 .and. ("CDM")->(FieldPos("CDM_TES"))>0 .and.;
	  ("CDM")->(FieldPos("CDM_ESTDEB"))>0)		 

	  AjustaSx1()

	  pergunte(cPerg,.F.)

	  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  //ณ Monta a interface padrao com o usuario...                           ณ
	  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	  wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.T.)

	  If nLastKey == 27
		 Return
	  Endif

	  SetDefault(aReturn,cString)

	  If nLastKey == 27
		 Return
	  Endif

	  nTipo := If(aReturn[4]==1,15,18)

	  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  //ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
	  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	  RptStatus({|| RunReport(Cabec1,Cabec2,Cabec3,Cabec4,Titulo,nLin) },Titulo)

  Endif             
  
ELSE

	xMagHelpFis(STR0006,cErro,cSolucao)			   //"Aten็ใo"
	Return .F.
	  
ENDIF

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ 			         บ Data ณ  18/06/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Cabec3,Cabec4,Titulo,nLin)

Local cAlias      := "CDM"
Local cSimples	  := ""
Local nTotBsSaida := 0
Local nEstordeb   := 0   
Local nTotICMEnt  := 0
Local nTotICMSai  := 0 
Local nTotCredito := 0 
Local nBssai  := 0
Local nAlqsai := 0
Local nTotEstDeb := 0
Local nIcmsai := 0
Local nEstorn := 0
Local nAliqent:= 0
Local nBsent  := 0
Local nIcment := 0
Local lVicmPr		:= CDM->(FieldPos('CDM_VICMPR') > 0)

#IFDEF TOP
	
	If TcSrvType()<>"AS/400"							          		                             
    	lQuery    :=.T.   
        cAlias    := GetNextAlias()                                   
    	BeginSql Alias cAlias			
		SELECT CDM_FILIAL,CDM_DTSAI,CDM_DOCSAI,CDM_SERIES,CDM_NSEQS,CDM_FORNEC,CDM_LJFOR,CDM.R_E_C_N_O_ REGCDM  

    		FROM %Table:CDM% CDM
			WHERE CDM_FILIAL = %xFilial:CDM%
			AND CDM_DTSAI >= %Exp:mv_par01%
			AND CDM_DTSAI <= %Exp:mv_par02%
			AND CDM_TIPO IN('M','L','E','D') 
			AND CDM.%NotDel%
		ORDER BY CDM_FILIAL, CDM_DTSAI, CDM_DOCSAI, CDM_SERIES, CDM_NSEQS                        	             
		EndSql

        dbSelectArea(cAlias)         
		 
	Else

           
#ENDIF                                                       
                     		
		cCDM    :=	CriaTrab(Nil,.F.)
	    cChave	:=  CDM->(IndexKey())		
		cCondicao 	:= "CDM_FILIAL == '" + xFilial("CDM") + "' .AND. "
		cCondicao 	+= "dtos(CDM_DTSAI) >= '"+DToS (mv_par01)+"' .AND. " 
		cCondicao 	+= "dtos(CDM_DTSAI) <= '"+DToS (mv_par02)+"' .AND. "
		cCondicao 	+= "CDM_TIPO $ 'MLED'"
	    IndRegua(cAlias,cCDM,cChave,,cCondicao)            
	    
		#IFNDEF TOP
			DbSetIndex(cCDM+OrdBagExt())
		#ENDIF     
		dbSelectarea(cAlias)           
		(cAlias)->(dbGotop())

#IFDEF TOP
    Endif    
#ENDIF 

ProcRegua(LastRec())                	           

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SetRegua(RecCount())

While (cAlias)->(!EOF()) 
	 
	dbSelectArea("SA2")
	SA2->(dbSetOrder(1))
	SA2->(MsSeek(xFilial("SA2")+(cAlias)->CDM_FORNEC+(cAlias)->CDM_LJFOR))   
				
	nLin := 80
	nTotBsSaida := 0
	nTotEstDeb 	:=0 
	nTotICMEnt  := 0
	nTotICMSai  := 0	    
	nTotCredito := 0
	cSimples := SA2->A2_SIMPNAC
	While (cAlias)->(!EOF()) .AND. SA2->A2_SIMPNAC==	cSimples
		IncRegua()
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica o cancelamento pelo usuario...                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		If lAbortPrint		
			Exit
		Endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Impressao do cabecalho do relatorio. . .                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
			nLin := 1 + Cabec(Titulo,Iif(SA2->A2_SIMPNAC=="1",Cabec3,Cabec1),Iif(SA2->A2_SIMPNAC=="1",Cabec4,Cabec2),NomeProg,Tamanho,nTipo)
		Endif
	    #IFDEF TOP
			CDM->(dbGoTo((cAlias)->REGCDM))
		#ENDIF
	
	 
	   	If ( (SubStr(ALLTRIM(CDM->CDM_CFENT),1,4)$'1408/1409' .OR. SubStr(ALLTRIM(CDM->CDM_CFSAI),1,4)$'5408/5409') .AND. SuperGetMV("MV_ESTADO")==CDM->CDM_UFSAI ) .OR.;
	 	  ( SuperGetMV("MV_ESTADO")<>CDM->CDM_UFSAI  )
			nBssai	:= CDM->CDM_BSSAI
			nAlqsai := CDM->CDM_ALQSAI
			nEstordeb := CDM->CDM_ESTDEB
			nIcmsai := CDM->CDM_ICMSAI
			nEstorn := CDM->CDM_ESTORN
			nAliqent:= CDM->CDM_ALQENT
			nBsent  := CDM->CDM_BSENT
			If lVicmPr .And. CDM->CDM_TIPO <> 'D' .And. CDM->CDM_VICMPR > 0
				nIcment := CDM->CDM_VICMPR 
			Else
				nIcment := IIf(CDM->CDM_TIPO == 'D',0,(Iif(CDM->CDM_BASMAN = 0, CDM->CDM_ICMENT, CDM->CDM_BASMAN)))
			EndIf
		Else
			nBssai  := 0
			nAlqsai := 0
			nEstordeb := 0
			nIcmsai := 0
			nEstorn := 0
			nAliqent := 0
			nBsent  := 0
			nIcment := 0
		Endif

		//- ------------------------------Registro de Saida----------------------------Documentos de Fornecedores Optantes do Simples Nacional-------------------------------Registro de Entrada----------------------------+--Apura็ใo--
		//-	Emissใo  Produto                          Quantidade Doc./S้rie    ClienteLj    Base Icms Alํq.  Estorno Deb   Valor ICMS|Digitac. Emissใo    Quantidade Doc./S้rie    Fornec/Lj    Base Icms Alํq. Estorno Cred|  Cr้dito
		//- ---------------------------------------------------------------------------------------------------------------------------+-------------------------------------------------------------------------------------------+------------
		//-           10        20        30        40        50       60         70        80        90       100       110       120       130       140       150       160       170       180       190       200       210      220
		//- 0123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+123456789+
		//- 99/99/99 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 9.999.999,99 999999999/XXX XXXXXX/XX 9.999.999,99 99,99 9.999.999,99 9.999.999,99|99/99/99 99/99/99 9.999.999,99 999999999/XXX XXXXXX/XX 9.999.999,99 99,99 9.999.999,99|9.999.999,99
		//- 99/99/99 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 9.999.999,99 999999999/XXX XXXXXX/XX 9.999.999,99 99,99 9.999.999,99 9.999.999,99|99/99/99 99/99/99 9.999.999,99 999999999/XXX XXXXXX/XX 9.999.999,99 99,99 9.999.999,99|9.999.999,99
		//- ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
		//- T O T A L   A P U R A ว ร O                                                  9.999.999,99                    9.999.999,99|                                                       9.999.999,99       9.999.999,99|9.999.999,99
		//- ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------  
	  	@ nLin,000 PSAY Subs(dToc(CDM->CDM_DTSAI),1,6)+Iif(LEN(dToc(CDM->CDM_DTSAI))==10,Subs(dToc(CDM->CDM_DTSAI),9,2),Subs(dToc(CDM->CDM_DTSAI),7,2))
		@ nLin,009 PSAY Subs(CDM->CDM_PRODUT,1,30) PICTURE PESQPICT('SB1','B1_COD')
		@ nLin,040 PSAY CDM->CDM_QTDVDS PICTURE "@E 9,999,999.99" //
		@ nLin,053 PSAY CDM->(CDM_DOCSAI+'/'+CDM_SERIES)
		@ nLin,067 PSAY CDM->CDM_CLIENT+'/'+CDM->CDM_LJCLI
		@ nLin,077 PSAY nBssai  PICTURE "@E 9,999,999.99"
		@ nLin,090 PSAY nAlqsai PICTURE "@E 99.99"
		@ nLin,096 PSAY nEstordeb PICTURE "@E 9,999,999.99" 
		@ nLin,109 PSAY nIcmsai PICTURE "@E 9,999,999.99"
		@ nLin,121 PSAY '|'
		@ nLin,122 PSAY Subs(dToc(CDM->CDM_DTDGEN),1,6)+Subs(dToc(CDM->CDM_DTDGEN),9,2)
		@ nLin,131 PSAY Subs(dToc(CDM->CDM_DTENT),1,6)+Subs(dToc(CDM->CDM_DTENT),9,2)
		@ nLin,140 PSAY CDM->CDM_QTDENT PICTURE "@E 9,999,999.99" //
		@ nLin,153 PSAY CDM->(CDM_DOCENT+'/'+CDM_SERIEE)
		@ nLin,167 PSAY CDM->CDM_FORNEC+'/'+CDM->CDM_LJFOR 
		@ nLin,177 PSAY nBsent  PICTURE "@E 9,999,999.99"
		@ nLin,190 PSAY nAliqent PICTURE "@E 99.99"
		@ nLin,196 PSAY nEstorn PICTURE "@E 9999,999.99"
		@ nLin,207 PSAY '|'
		@ nLin,208 PSAY nIcment PICTURE "@E 9,999,999.99"
	
		nLin ++
	    nTotBsSaida += nBssai
		nTotEstDeb 	+= nEstordeb 
		nTotICMEnt  += nEstorn
		nTotICMSai  += nIcmsai	    
		nTotCredito += nIcment
	    	    	
		(cAlias)->(dbSkip())
	EndDo 
	
	@ nLin,000 PSAY Replicate('-',Limite)
	nLin ++
	@ nLin,000 PSAY 'T O T A L   A P U R A C A O'
	@ nLin,077 PSAY nTotBsSaida PICTURE "@E 9,999,999.99"
	@ nLin,096 PSAY nTotEstDeb PICTURE "@E 9,999,999.99" //ESTORNO DEB
	@ nLin,109 PSAY nTotICMSai  PICTURE "@E 9,999,999.99"
	@ nLin,121 PSAY '|'
	@ nLin,196 PSAY nTotICMEnt  PICTURE "@E 9999,999.99"
	@ nLin,207 PSAY '|'        
	@ nLin,208 PSAY nTotCredito PICTURE "@E 9,999,999.99"  
	nLin ++
	@ nLin,000 PSAY Replicate('-',Limite)
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX1 บAutor  ณ			         บ Data ณ  18/06/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao de validacao da pergunte - SX1                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX1

Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}
Local cGrupo := cPerg        

aHelpPor := {STR0007}        //"Informe a data inicial "
aHelpEng := {STR0007}
aHelpSpa := {STR0007}

PutSX1(cGrupo,"01","Data De","Data De","Data De","mv_ch1","D",8,0,0,"G","","","","S","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {STR0009}        //"Informe a data final "
aHelpEng := {STR0009}
aHelpSpa := {STR0009}
PutSX1(cGrupo,"02","Data At้","Data At้","Data At้","mv_ch2","D",8,0,0,"G","","","","S","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

Return