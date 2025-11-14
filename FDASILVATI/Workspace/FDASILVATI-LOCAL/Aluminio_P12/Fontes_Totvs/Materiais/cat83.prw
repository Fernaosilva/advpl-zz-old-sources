#Include "Cat83.ch"
#Include "Protheus.ch" 

Static nTamTRBIt	:=	30	//Tamanho do campo relac no TRB                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAT83     บAutor  ณJuliana Taveira     บ Data ณ  01/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPreparacao do meio magnetico CAT83 - Sistema de apuracao    บฑฑ
ฑฑบ          ณdo ICMS relativo ao custo das saidas de mercadorias e       บฑฑ
ฑฑบ          ณprestacoes de servicos            			              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function CAT83()
Local   lAborta     :=  .F.
Local	lEnd		:=	.F.                                                   
Local	aWizard		:=	{}
Local	cFileDest	:=	"CAT83.TXT"
Local	cNomWiz		:=	"PCAT83"
Local   cMV_Estado  :=	SuperGetMv("MV_ESTADO")	// Def. estado empresa
Private cSeqLanc	:= "S_E_Q_L_A_N_C_"



If !AliasIndic("CDZ") ///Cod.lcto cat83
	MsgAlert(STR0005) //"Para gera็ใo deste arquivo a tabela CDZ  deve constar na base. Favor Verificar os procedimentos para execu็ใo do compatibilizador UPDFIS, conforme o Boletim Tecnico da Cat 83. 
	Return	
EndIf
If !AliasIndic("CCU") //Amarracao Ficha x Cod.lcto cat83
	MsgAlert(STR0006) //"Para gera็ใo deste arquivo a tabela CCU deve constar na base. Favor Verificar os procedimentos para execu็ใo do compatibilizador UPDFIS, conforme o Boletim Tecnico da Cat 83. 
	Return	
EndIf
If !AliasIndic("CDW") //Apuracao cat83
	MsgAlert(STR0007) //"Para gera็ใo deste arquivo a tabela CDW deve constar na base. Favor Verificar os procedimentos para execu็ใo do compatibilizador UPDFIS, conforme o Boletim Tecnico da Cat 83. 
	Return	
EndIf           
If !AliasIndic("CCV") //Codigo de Enquadramento Legal
	MsgAlert(STR0008) //"Para gera็ใo deste arquivo a tabela CCV deve constar na base. Favor Verificar os procedimentos para execu็ใo do compatibilizador UPDFIS, conforme o Boletim Tecnico da Cat 83. 
	Return	
EndIf           


MsgAlert("ATENวรO: Esta rotina esta descontinuada. Favor entrar em contato com o suporte para maiores informa็๕es")
lAborta := .T.

IF !lAborta
    If !SuperGetMV("MV_CAT8309",,.F.) 
    	MsgAlert("Verifique o conte๚do do parโmetro MV_CAT8309. Caso nใo exista, execute o UPDFIS para atualiza็ใo de dicionแrio.")
        lAborta := .T.
    Else
        If cMV_Estado <> "SP"
        	MsgAlert("Esta rotina s๓ deve ser executada para o estado de Sใo Paulo.")
            lAborta := .T.
        Else
            DbSelectArea ("CDZ")	//Cod.lcto cat83
            CDZ->(DbSetOrder (1))	    
            DbGoTop()     
            If Eof()
            	MsgAlert("ษ necessแrio fazer o cadastramento dos c๓d.lcto Cat83 primeiro, atrav้s da rotina Atualiza็๕es/Cadastros/Cod.Lcto Cat83.")
                lAborta := .T.
            Else
                DbSelectArea ("CCU")	//Amarracao Ficha x Cod.lcto cat83
                CCU->(DbSetOrder (1))	    
                DbGoTop()     
                If Eof()
            	    MsgAlert("ษ necessแrio fazer o relacionamento das fichas com os c๓d.lcto Cat83 primeiro, atrav้s da rotina Atualiza็๕es/Cadastros/Amarra็ใo Ficha x Cod.Lcto Cat83.")
                    lAborta := .T.
                Else
    	            DbSelectArea ("CDW")	//Apuracao cat83
    	            CDW->(DbSetOrder (1))	    
    	            DbGoTop()     
    	            If Eof()
    	        	    MsgAlert("ษ necessแrio fazer a apura็ใo das movimenta็๕es Cat83 primeiro, atrav้s da rotina Miscelโnea/Apura็๕es/Apura็ใo Cat83.")
    	                lAborta := .T.
                    Else
    		            DbSelectArea ("CCV")	//Cod>enq.Legal
    		            CCV->(DbSetOrder (1))	    
    		            DbGoTop()     
    		            If Eof()
    		        	    MsgAlert("ษ necessแrio fazer o cadastramento dos c๓digo de enquadramento legal, atrav้s da rotina Atualiza็๕es/Cadastro/C๓d.Enq.Legal Cat83.")
    		                lAborta := .T.         	
    	                EndIf 	            
    	            EndIf 	            
                EndIf
            EndIf
        EndIf
    EndIf
EndIf    
                
If !lAborta
	If !(MontWiz (cNomWiz))
	    Return
	EndIf

	Processa({||PrCat83(@lEnd, aWizard, @cFileDest)})
	
	If File(cFileDest)
	    MsgInfo(OemToAnsi(STR0001 + cFileDest + STR0002)) //"Arquivo "###" gerado com sucesso!"
	Else
	    MsgAlert(OemToAnsi(STR0003)) //"Nใo foi possํvel gerar o arquivo!"
	EndIf
EndIf
Return()                                                                                                           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrCat83   บAutor  ณJuliana Taveira     บ Data ณ  01/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao principal de processamento do arquivo magnetico CAT83บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PrCat83(lEnd,aWizard,cFileDest)         
Local cFilDe   := ""
Local cFilAte  := "" 
Local cPeriodo := ""
Local cFicha   := ""
Local cDir     := ""
Local cNLivro  := ""
Local cNomeCfp := "PCAT83"
Local cAlias   := ""
Local cMvEstado:= ""
Local cAliasSB1:= "SB1"                                         
Local cAliasCDW:= "CDW"
Local cCampos  := ""
Local cFiltro  := ""
Local cIndex   := ""
Local aArq     := {}        
Local aReg5010 := {} 
Local aReg5015 := {}
Local aReg5020 := {}   
Local aReg5060 := {}
Local aReg5065 := {}
Local aReg5070 := {}
Local aReg5080 := {}
Local aPrd5080 := {}
Local aReg5085 := {}
Local aReg5090 := {}
Local aReg5100 := {}
Local aReg5105 := {}
Local aReg5110 := {}
Local aReg5115 := {}
Local aReg5150 := {}
Local aReg5155 := {}                    
Local aReg5160 := {}
Local aReg5165 := {}
Local aReg5170 := {}
Local aReg5175 := {}
Local aReg5180 := {}
Local aReg5185 := {}
Local aReg5210 := {}
Local aReg5215 := {}
Local aReg5230 := {}
Local aReg5235 := {}
Local aReg5240 := {}
Local aReg5245 := {}
Local aReg5260 := {}
Local aReg5265 := {}
Local aReg5270 := {}
Local aReg5275 := {}
Local aReg5310 := {}
Local aReg5315 := {}
Local aReg5320 := {}
Local aReg5325 := {}
Local aReg5330 := {}
Local aReg5335 := {} 
Local aReg5340 := {}
Local aReg5350 := {} 
Local aReg5360 := {}
Local aReg5365 := {}
Local aReg5370 := {}
Local aReg5375 := {}
Local aReg5380 := {}
Local aReg5385 := {}
Local aReg5390 := {}
Local aReg5400 := {} 
Local aReg5410 := {}
Local aReg5415 := {}
Local aReg5420 := {}
Local aReg5425 := {}
Local aReg5430 := {}
Local aReg5435 := {}
Local aReg5440 := {}
              
Local aEmpCorr := {cEmpAnt, cFilAnt}
Local dDataDe  := ctod("//")
Local dDataAte := ctod("//")                                    
Local nIndex   := 0
Local nX       := 0       
Local nMes     := 0
Local nAno     := 0
Local cCodLan  := ""
Local nForFilial := 0
Local lSelFil   := .F. 
Local aEmpresa	:={}
    
Private nPos5010 := 0
Private nPos5060 := 0
Private nPos5080 := 0
Private nPos5100 := 0
Private nPos5110 := 0
Private nPos5150 := 0
Private nPos5165 := 0
Private nPos5180 := 0
Private nPos5230 := 0
Private nPos5260 := 0
Private nPos5310 := 0   
Private nPos5410 := 0
Private nPos5360 := 0  
Private nPos5550 := 0
Private nSaldoIni:= 0 
Private nCustoIni:= 0
Private nSaldoFim:= 0  
Private nCustoFim:= 0
Private cNumseq := ""
Private cChvSD3 := ""

Private aReg0150 := {}
Private aReg0200 := {}
Private aReg0300 := {}
Private aReg0400 := {}
Private cFicha1A := "" 
Private cFicha1B := ""
Private cFicha1C := ""
Private cFicha1D := ""
Private cFicha1E := ""
Private cFicha2A := ""
Private cFicha2B := ""
Private cFicha2C := ""
Private cFicha2D := ""
Private cFicha2E := ""
Private cFicha2F := ""
Private cFicha2G := ""    
Private cFicha3A := ""    
Private cFicha3B := ""    
Private cFicha3C := ""  
Private aFilsCalc :={}
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtribuo o conteudo do CFP gerado pelo wizard no array aWizardณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If (!xMagLeWiz (cNomeCfp, @aWizard, .T.))
	Return	//Se por algum motivo a leitura do CFP falhar aborto a rotina.
EndIf

If Alltrim(aWizard[2][1])==""					
    MsgAlert ("Nenhum c๓digo legal foi informado.")    
    Return                       
EndIf

                                                                        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriacao do TRB para ser alimentado durante o processamento da rotinaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
GeraTrb (1, @aArq, @cAlias)

cPeriodo := Alltrim(aWizard[1][1])
cDir     := Alltrim(aWizard[1][5])
cNLivro  := Alltrim(aWizard[1][4])                                               
dDataDe  := ctod("01/"+substr(cperiodo,5,2)+"/"+substr(cperiodo,1,4))
dDataAte := lastdate( ctod("01/"+substr(cperiodo,5,2)+"/"+substr(cperiodo,1,4)))

//Regride um mes 
nMes := Month(dDataDe) - 1
nAno := Year(dDataDe)

//Verifica o mes e o ano correto da regressao
If nMes == 0
	nMes := 12
	nAno := nAno - 1
EndIf         

dDtSdIni := lastdate(ctod("01/"+StrZero(nMes,2)+"/"+StrZero(nAno,4)))
cFilDe   := Alltrim(aWizard[1][9]) 
cFilAte  := Alltrim(aWizard[1][10])                                                                                             

lSelFil	 := Iif(SubStr(aWizard[1][11],1,1)=="1",.T.,.F.)

//Gestใo de Empresas
If lSelFil
	aFilsCalc := MatFilCalc(lSelFil,,,Iif(SubStr(aWizard[1][12],1,1)=="1",.T.,.F.),,Iif(SubStr(aWizard[1][12],1,1)=="1",2,0))
	For nForFilial := 1 To Len( aFilsCalc )
		If aFilsCalc[ nForFilial, 1 ]
			aAdd(aEmpresa,{ IIf(!Empty(aFilsCalc[nForFilial][4]), aFilsCalc[nForFilial][4], Replic("0",14) ), cEmpAnt, aFilsCalc[nForFilial][2] } )
		EndIf
    Next                     
EndIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrata Diretorioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If (SubStr (cDir, Len (cDir), 1)<>"\")
	cDir	+=	"\"
EndIf
cFileDest	:=	cDir+AllTrim(aWizard[1][6])
                                                                        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefinicao da ordem das tabelasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea ("SX5")	//Tabelas Genericas
SX5->(DbSetOrder (1))
DbSelectArea ("SA1")	//Cadastro do Cliente
SA1->(DbSetOrder (1))
DbSelectArea ("SA2")	//Cadastro do Fornecedor
SA2->(DbSetOrder (1))		
DbSelectArea ("SF1")	//Cabecalho das Notas Fiscais de Entrada
SF1->(DbSetOrder (1))		
DbSelectArea ("SF2")	//Cabecalho das Notas Fiscais de Saida
SF2->(DbSetOrder (1))				
DbSelectArea ("SF3")	//Posicionando Livros Fiscais
SF3->(DbSetOrder (1))
DbSelectArea ("SF4")	//Cadastro de TES
SF4->(DbSetOrder (1))
DbSelectArea ("SD1")	//Itens das Nfs de Entrada
SD1->(DbSetOrder (1))
DbSelectArea ("SD2")	//Itens das Nfs de Saida
SD2->(DbSetOrder (3))
DbSelectArea ("SD3")	//Movimentacao Interna
SD2->(DbSetOrder (4))
DbSelectArea ("SB1")	//Cadastro de Produtos
SB1->(DbSetOrder (1))	
DbSelectArea ("CDW")	//Movimento cat83
CDW->(DbSetOrder (1))	    

FichaCodLcto ()
                                                     
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGeracao registro Reg0000 - Abertura do arquivo digital e identificacao do contribuinte ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Reg0000 (aWizard, cAlias)  
      
If !lSelFil      
	DbSelectArea ("SM0")
	SM0->(DbGoTop())
	SM0->(DbSeek(cEmpAnt+cFilDe, .T.))	//Pego a filial mais proxima`
Else	
	nForFilial:= 1
EndIF

Do While Iif(!lSelFil,!SM0->(Eof ()) .And. (cEmpAnt==SM0->M0_CODIGO) .And. (SM0->M0_CODFIL<=cFilAte),nForFilial <= Len(aEmpresa))
	
	If !lSelFil
		cFilAnt   := SM0->M0_CODFIL 
	Else
		cFilAnt   := aEmpresa[nForFilial][3] 
	EndIF
	
	cMvEstado := GetMv("MV_ESTADO")
 
    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
    //ณGeracao registro Reg0300 - Enquadramento legal da operacao geradora de credito acumulado de ICMS ณ
    //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    Reg0300 (aWizard, cAlias,@aReg0300, cFilAnt)  
 	  
 	cAliasSB1:= "SB1"
 	DbSelectArea(cAliasSB1)
	(cAliasSB1)->(DbSetOrder (1))
	#IFDEF TOP
   	If (TcSrvType ()<>"AS/400")
   		cAliasSB1	:=	GetNextAlias()
   		   	
	    BeginSql Alias cAliasSB1    	
		  SELECT 
		        SB1.B1_FILIAL, SB1.B1_COD, SB1.B1_LOCPAD, SB1.B1_TIPO, SB1.B1_CODLAN 
		  FROM 
		      %Table:SB1% SB1 
		  WHERE 
		   	   SB1.B1_FILIAL=%xFilial:SB1% AND 
			   SB1.B1_TIPO IN ('MP','EM','PI','PA','PP','ME','MO') AND
			   SB1.%NotDel%					               
		  ORDER BY 
		  		  1,2,3,4				
		EndSql
	Else
	#ENDIF
		cIndex	:= CriaTrab(NIL,.F.)
		cFiltro	:= 'B1_FILIAL=="'+xFilial ("SB1")+" AND ' 
		cFiltro	:= 'B1_TIPO $ "MP|EM|PI|PA|PP|ME|MO" ' 
		    
		IndRegua (cAliasSB1, cIndex, SB1->(IndexKey ()),, cFiltro)
		nIndex := RetIndex(cAliasSB1)
		#IFNDEF TOP
		 DbSetIndex (cIndex+OrdBagExt ())
		#ENDIF			
		DbSelectArea (cAliasSB1)
		DbSetOrder (nIndex)
	#IFDEF TOP
	Endif
	#ENDIF
	
	DbSelectArea (cAliasSB1)
	(cAliasSB1)->(DbGoTop ())
	ProcRegua ((cAliasSB1)->(RecCount ()))
	While !(cAliasSB1)->(Eof ())      
		cProd   := (cAliasSB1)->B1_COD+xFilial("SB1")  
	    cCodPro := (cAliasSB1)->B1_COD                                      
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava identificacao do itemณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If aScan (aReg0200, {|aX| aX[2]==cProd}) == 0
			Reg0200(cAlias, @aReg0200, dDataAte, cProd, (cAliasSB1)->B1_COD)
		EndIf   	                                              
             
        cAliasCDW := "CDW"
 	    DbSelectArea(cAliasCDW)
	    (cAliasCDW)->(DbSetOrder (1))
	    #IFDEF TOP
   	     If (TcSrvType ()<>"AS/400")
   		     cAliasCDW	:=	GetNextAlias()
   		   	
	    	 BeginSql Alias cAliasCDW    	
				SELECT 
				      CDW.CDW_FILIAL, CDW.CDW_PERIOD, CDW.CDW_FICHA, CDW.CDW_PRODUT, CDW.CDW_CODLAN,
				      CDW.CDW_VALICM, CDW.CDW_VALCUS, CDW.CDW_NUMSEQ, CDW.CDW_CHAVE 
				FROM 
				    %Table:CDW% CDW 
				WHERE 
				     CDW.CDW_FILIAL=%xFilial:CDW% AND 
					 CDW.CDW_PRODUT = (%Exp:cCodPro%) AND
					 CDW.CDW_PERIOD = (%Exp:cPeriodo%) AND	
					 CDW.%NotDel%					               
				ORDER BY 
				        1,2,3,4				
			 EndSql
	     Else
	    #ENDIF
		     cIndex	:= CriaTrab(NIL,.F.)
		     cFiltro:= 'CDW_FILIAL=="'+xFilial ("CDW")+" AND ' 
		     cFiltro:= 'CDW_PRODUT=="'+cCodProd+" AND '
		     cFiltro:= 'CDW_PERIOD=="'+cPeriodo+"' "
		    
		     IndRegua (cAliasCDW, cIndex, CDW->(IndexKey ()),, cFiltro)
		     nIndex := RetIndex(cAliasCDW)
		     #IFNDEF TOP
		      DbSetIndex (cIndex+OrdBagExt ())
		     #ENDIF			
		     DbSelectArea (cAliasCDW)
		     DbSetOrder (nIndex)
	         #IFDEF TOP
	    Endif
	    #ENDIF
		
	    DbSelectArea (cAliasCDW)
	    (cAliasCDW)->(DbGoTop ())
	    ProcRegua ((cAliasCDW)->(RecCount ()))   
	    While !(cAliasCDW)->(Eof ()) .And. (cAliasCDW)->CDW_FILIAL==cFilAnt      
		  cFicha    := (cAliasCDW)->CDW_FICHA
		  cCodLan   := (cAliasCDW)->CDW_CODLAN
          cNumseq   := (cAliasCDW)->CDW_NUMSEQ
          cChvSD3   := (cAliasCDW)->CDW_CHAVE
          CSaldos(cFicha, (cAliasCDW)->CDW_PRODUT, dDataDe, dDataAte)           

   		  Do Case
		     Case cFicha=="11"		
  			      //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                             
			      //ณGeracao registro 5010 - Abertura ficha 1A (Controle de materiais)ณ
		          //ณGeracao registro 5015 - Movimentacao de itens (Ficha 1A)         ณ  
			      //ณGeracao registro 5020 - IPI e outros tributos na entrada         ณ  					
			      //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			      If aScan (aReg5010, {|aX| aX[2]==cProd}) == 0
			  	     Reg5010(cAlias, @aReg5010, (cAliasSB1)->B1_COD, (cAliasSB1)->B1_LOCPAD, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
			 	     Reg5015A5020(cAlias, @aReg5015, @aReg5020, (cAliasSB1)->B1_COD, dDataDe, dDataAte, nPos5010, cProd, aReg5010)				
			      EndIf      
			        
			Case cFicha=="12"
				 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                             
				 //ณGeracao registro 5060 - Abertura ficha 1B (Valores Agregados)ณ
		   	     //ณGeracao registro 5065 - Movimentacao de itens (Ficha 1B)     ณ  
				 //ณGeracao registro 5070 - IPI e outros tributos na entrada     ณ  				
				 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				 If aScan (aReg5060, {|aX| aX[2]==cProd}) == 0
				 	 Reg5060(cAlias, @aReg5060, (cAliasSB1)->B1_COD, (cAliasSB1)->B1_LOCPAD, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
				 	 Reg5065A5070(cAlias, @aReg5065, @aReg5070, (cAliasSB1)->B1_COD, dDataDe, dDataAte, nPos5060, cProd, aReg5060)				
				 EndIf               
				
			Case cFicha=="13"			
				 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				 //ณGeracao registro 5080 - Abertura da ficha 1C (energia eletrica)ณ
				 //ณGeracao registro 5085 - Movimentacao de itens da ficha 1C      ณ
				 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				 
				 // Tratamento p/ evitar duplicidade no registro 5080.
				 If aScan (aPrd5080, {|aX| aX==cProd}) == 0
				 	Reg5080A5085(cAlias, @aReg5080, @aReg5085, (cAliasSB1)->B1_COD, (cAliasSB1)->B1_LOCPAD, dDataDe, dDataAte, cProd)
				 	aAdd(aPrd5080, cProd)				 
               EndIf                 
 
			Case cFicha=="14"
			     //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				 //ณGeracao registro 5100 - Abertura da ficha 1D (comunicacao)ณ
				 //ณGeracao registro 5105 - Movimentacao de itens da ficha 1D ณ
				 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				 If aScan (aReg5100, {|aX| aX[2]==cProd}) == 0
     			 	 Reg5100A5105(cAlias, @aReg5100, @aReg5105, (cAliasSB1)->B1_COD, (cAliasSB1)->B1_LOCPAD, dDataDe, dDataAte, cProd, nSaldoFim, nCustoFim)
	             EndIF
	           			
			Case cFicha=="15" 
				 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                             
				 //ณGeracao registro 5110 - Abertura ficha 1E (Serv.Transporte) ณ
		   	     //ณGeracao registro 5115 - Movimentacao de itens (Ficha 1E)    ณ  
				 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				 If aScan (aReg5110, {|aX| aX[2]==cProd}) == 0
				 	 Reg5110A5115(cAlias, @aReg5110, @aReg5115, (cAliasSB1)->B1_COD, dDataDe, dDataAte, cProd) 
				 EndIf               
				
			Case cFicha=="21" 	
				 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                             
				 //ณGeracao registro 5150 - Abertura ficha 2A                ณ
		   	     //ณGeracao registro 5155 - Apuracao do Custo (Ficha 5A)     ณ  
		   	     //ณGeracao registro 5160 - Movimentacao de itens (Ficha 2A) ณ  
				 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				 If aScan (aReg5150, {|aX| aX[2]==cProd}) == 0
				  	 Reg5150(cAlias, @aReg5150, (cAliasSB1)->B1_COD, (cAliasSB1)->B1_LOCPAD, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
					 Reg5155A5160(cAlias, @aReg5150, @aReg5155, @aReg5160, (cAliasSB1)->B1_COD, dDataDe, dDataAte, nPos5150, cProd, aReg5150, cNumseq, cChvSD3)				
    			 EndIf               
				
			Case cFicha=="22"  	
				 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                             
				 //ณGeracao registro 5165 - Abertura ficha 2B                ณ
		   	     //ณGeracao registro 5170 - Apuracao do Custo (Ficha 5A)     ณ  
		   	     //ณGeracao registro 5175 - Movimentacao de itens (Ficha 2B) ณ  
				 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				 If aScan (aReg5165, {|aX| aX[2]==cProd}) == 0
				 	Reg5165(cAlias, @aReg5165, (cAliasSB1)->B1_COD, (cAliasSB1)->B1_LOCPAD, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
				 	Reg5170A5175(cAlias, @aReg5170, @aReg5175, (cAliasSB1)->B1_COD, dDataDe, dDataAte, nPos5165, cProd, aReg5165, cNumseq, cChvSD3, cAliasCDW)				
     			 EndIf               
				
			Case cFicha=="23"  	
 				 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                             
				 //ณGeracao registro 5180 - Abertura ficha 2C                ณ
		   	     //ณGeracao registro 5185 - Movimentacao de itens (Ficha 2C) ณ  
				 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				 If aScan (aReg5180, {|aX| aX[2]==cProd}) == 0
				 	Reg5180(cAlias, @aReg5180, (cAliasSB1)->B1_COD, (cAliasSB1)->B1_LOCPAD, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
				 	Reg5185(cAlias, @aReg5185, (cAliasSB1)->B1_COD, dDataDe, dDataAte, nPos5180, cProd, aReg5180)				
				 EndIf               
				
			Case cFicha=="25"  	
				 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                             
				 //ณGeracao registro 5210 - Abertura ficha 2E                ณ
		   	     //ณGeracao registro 5215 - Movimentacao de itens (Ficha 2E) ณ  
				 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				 If aScan (aReg5210, {|aX| aX[2]==cProd}) == 0
				 	Reg5210A5215(cAlias, @aReg5210, @aReg5215, (cAliasSB1)->B1_COD, dDataDe, dDataAte, cProd)
				 EndIf               
				            
			Case cFicha=="26"
				 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                             
				 //ณGeracao registro 5230 - Abertura ficha 2F                ณ
		   	     //ณGeracao registro 5235 - Apuracacao Percentual (Ficha 4B) ณ
		   	     //ณGeracao registro 5240 - Movimentacao de itens (Ficha 2F) ณ	   	      
				 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				 If aScan (aReg5230, {|aX| aX[2]==cProd}) == 0
				 	Reg5230A5240(cAlias, @aReg5230, @aReg5235, @aReg5240, (cAliasSB1)->B1_COD, dDataDe, dDataAte, cProd)
				 EndIf               
					
			Case cFicha=="27"  	
				 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                             
				 //ณGeracao registro 5260 - Abertura ficha 2G                ณ
		   	     //ณGeracao registro 5265 - Abertura ficha tecnica(Ficha 5A) ณ
		   	     //ณGeracao registro 5270 - Apuracacao do Custo (Ficha 5A)   ณ
		   	     //ณGeracao registro 5275 - Movimentacao de itens (Ficha 2G) ณ	   	      
				 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				 If aScan (aReg5260, {|aX| aX[2]==cProd}) == 0
				 	Reg5260(cAlias, @aReg5260, (cAliasSB1)->B1_COD, (cAliasSB1)->B1_LOCPAD, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
				 	Reg5265A5275(cAlias, @aReg5265, @aReg5270, @aReg5275, (cAliasSB1)->B1_COD, dDataDe, dDataAte, nPos5260, cProd, aReg5260, cNumseq, cChvSD3)				
				 EndIf               
				
			Case cFicha=="31" 	
				 If aScan (aReg5310, {|aX| aX[2]==cProd}) == 0
				 	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
    			 	//ณGeracao registro 5310 - Abertura ficha 3A 			                  ณ
				 	//ณGeracao registro 5315 - Movimentacao de itens (Ficha 3A)               ณ
				 	//ณGeracao registro 5320 - Devolucao de saida			                  ณ
				 	//ณGeracao registro 5325 - Operacoes geradoras de credito                 ณ
				 	//ณGeracao registro 5330 - Operacoes geradoras apuradas nas ficha 6A ou 6Bณ					
				 	//ณGeracao registro 5335 - Operacoes geradoras apuradas nas ficha 6C ou 6Dณ		
				 	//ณGeracao registro 5340 - Dados exportacao indireta comprovada (nao gera)ณ
					//ณGeracao registro 5350 - Operacoes nao geradoras de credito             ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					Reg5310(cAlias, @aReg5310, (cAliasSB1)->B1_COD, (cAliasSB1)->B1_LOCPAD, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
                    Reg5315A5350(cAlias, @aReg5315, @aReg5320, @aReg5325, @aReg5330, @aReg5335, @aReg5340, @aReg5350, (cAliasSB1)->B1_COD, dDataDe, dDataAte, nPos5310, cProd, aWizard, aReg5310)
                 EndIf 				
			
			Case cFicha=="32" 	
				 If aScan (aReg5360, {|aX| aX[2]==cProd}) == 0							
				  	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
     			  	//ณGeracao registro 5360 - Abertura ficha 3B 				               ณ
				  	//ณGeracao registro 5365 - Movimentacao de itens (Ficha 3B)                ณ
				  	//ณGeracao registro 5370 - IPI e outros tributos na entrada                ณ 					
				  	//ณGeracao registro 5375 - Devolucao de saida			                   ณ 		
				  	//ณGeracao registro 5380 - Operacoes geradoras de credito                  ณ 		
				  	//ณGeracao registro 5385 - Operacoes geradoras apuradas nas fichas 6A ou 6Bณ 		
				  	//ณGeracao registro 5390 - Operacoes geradoras apuradas nas fichas 6C ou 6Dณ 		
				  	//ณGeracao registro 5395 - Dados exportacao indireta comprovada (nao gera) ณ 		
				  	//ณGeracao registro 5400 - Operacoes nao geradoras de credito 			   ณ 															
				  	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					Reg5360(cAlias, @aReg5360, (cAliasSB1)->B1_COD, (cAliasSB1)->B1_LOCPAD, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
					Reg5365A5400(cAlias, @aReg5365, @aReg5370, @aReg5375, @aReg5380, @aReg5385, @aReg5390, @aReg5400, (cAliasSB1)->B1_COD, dDataDe, dDataAte, nPos5360, cProd, AWizard, aReg5360)				
				 EndIf  
			
			Case cFicha=="33" 	
				 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                             
				 //ณGeracao registro 5410 - Abertura ficha 3C                               ณ
		   	     //ณGeracao registro 5415 - Movimentacao de itens                           ณ
		   	     //|Geracao registro 5420 - Devolucao de saida                              |
		   	     //|Geracao registro 5425 - Credito Acumulado                               |	
		   	     //|Geracao registro 5430 - Operacoes geradoras apuradas nas fichas 6A ou 6B|   	      			
		   	     //|Geracao registro 5435 - Operacoes geradoras apuradas nas fichas 6C ou 6D|   	      			
		   	     //ณGeracao registro 5440 - Operacoess nao geradoras de credito acumulado   ณ
				 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				 If aScan (aReg5410, {|aX| aX[2]==cProd}) == 0
				 	Reg5410(cAlias, @aReg5410, (cAliasSB1)->B1_COD, (cAliasSB1)->B1_LOCPAD, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
				 	Reg5415A5440(cAlias, @aReg5415, @aReg5420, @aReg5425, @aReg5430, @aReg5435, @aReg5440, (cAliasSB1)->B1_COD, dDataDe, dDataAte, nPos5410, cProd, aWizard, aReg5410)				
	 		     EndIf               

		  EndCase
	      
	      DbSelectArea(cAliasCDW)
		  (cAliasCDW)->(DbSkip())        
 
	    EndDo   
	    
	    #IFDEF TOP
			If (TcSrvType ()<>"AS/400")
				DbSelectArea (cAliasCDW)
				(cAliasCDW)->(DbCloseArea ())
			Else
		#ENDIF
				RetIndex("CDW")
				FErase(cIndex+OrdBagExt ())
		#IFDEF TOP
			EndIf
		#ENDIF

	    DbSelectArea(cAliasSB1)							                                                       
		(cAliasSB1)->(DbSkip())        
	EndDo   
    
    #IFDEF TOP
		If (TcSrvType ()<>"AS/400")
			DbSelectArea (cAliasSB1)
			(cAliasSB1)->(DbCloseArea ())
		Else
	#ENDIF
			RetIndex("SB1")
			FErase(cIndex+OrdBagExt ())
	#IFDEF TOP
		EndIf
	#ENDIF
    If !lSelFil	
       	DbSelectArea ("SM0")
		SM0->(DbSkip())     
	Else
		nForFilial+= 1 
		//DbSkip()
	EndIF
EndDo

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                ณ
	//ณ5010 - Abertura da ficha 1A            ณ
	//ณ5015 - Movimentacao de itens           ณ
	//ณ5020 - IPI e outros tributos na entradaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GrRegDep (cAlias, aReg5010, aReg5015)
	GrRegDep (cAlias, aReg5015, aReg5020,.T.,,.T.)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                ณ
	//ณ5060 - Abertura da ficha 1B            ณ
	//ณ5065 - Movimentacao de itens           ณ
	//ณ5070 - IPI e outros tributos na entradaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GrRegDep (cAlias, aReg5060, aReg5065)
	GrRegDep (cAlias, aReg5065, aReg5070,.T.,,.T.)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                ณ
	//ณ5080 - Abertura da ficha 1C   		  ณ
	//ณ5085 - Movimentacao de itens           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GrRegDep (cAlias, aReg5080, aReg5085)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                ณ
	//ณ5100 - Abertura da ficha 1D	    	  ณ
	//ณ5105 - Movimentacao de itens           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GrRegDep (cAlias, aReg5100, aReg5105)     

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                ณ
	//ณ5110 - Abertura da ficha 1E	    	  ณ
	//ณ5115 - Movimentacao de itens           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GrRegDep (cAlias, aReg5110, aReg5115)     

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                                 ณ
	//ณ5150 - Abertura da ficha 2A                             ณ
	//ณ5155 - Apuracao de custo     	                       ณ
	//ณ5160 - Movimentacao de itens                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    If Len(aReg5155) <> 0
		GrRegDep (cAlias, aReg5150, aReg5155)
	    GrRegDep (cAlias, aReg5150, aReg5160,.T.,,.T.)
	Else
	    GrRegDep (cAlias, aReg5150, aReg5160) 
	EndIf    
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                                 ณ
	//ณ5165 - Abertura da ficha 2B                             ณ
	//ณ5170 - Apuracao de custo     	                       ณ
	//ณ5175 - Movimentacao de itens                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    If Len(aReg5170) <> 0
	    GrRegDep (cAlias, aReg5165, aReg5170,.T.,,.T.)
	    GrRegDep (cAlias, aReg5165, aReg5175,.T.,,.T.)
    Else
        GrRegDep (cAlias, aReg5165, aReg5175)      
    EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                ณ
	//ณ5180 - Abertura da ficha 2C	    	  ณ
	//ณ5185 - Movimentacao de itens           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GrRegDep (cAlias, aReg5180, aReg5185)     
	                                   
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                ณ
	//ณ5190 - Abertura da ficha 2D	    	  ณ
	//ณ5195 - Movimentacao de itens           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//	GrRegDep (cAlias, aReg5190, aReg5195)     
	                                   
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                ณ
	//ณ5210 - Abertura da ficha 2E	    	  ณ
	//ณ5215 - Movimentacao de itens           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GrRegDep (cAlias, aReg5210, aReg5215)     
	                                  
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                ณ
	//ณ5230 - Abertura da ficha 2F	    	  ณ
	//ณ5240 - Movimentacao de itens           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GrRegDep (cAlias, aReg5230, aReg5240)     

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                                 ณ
	//ณ5260 - Abertura da ficha 2G                             ณ
	//ณ5265 - Abertura Ficha Tecnica 5A	                       ณ	
	//ณ5270 - Apuracao de custo - Ficha 5A                     ณ
	//ณ5275 - Movimentacao de itens                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Len(aReg5265) <>0
    	GrRegDep (cAlias, aReg5260, aReg5265,.T.,,.T.)
	    GrRegDep (cAlias, aReg5265, aReg5270,.T.,,.T.)
        GrRegDep (cAlias, aReg5260, aReg5275,.T.,,.T.)      
	Else    
        GrRegDep (cAlias, aReg5260, aReg5275)      	    
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ          
	//ณGravacao dos registros:                                 ณ
	//ณ5310 - Abertura da ficha 3A                             ณ
	//ณ5315 - Movimentacao de itens                            ณ
	//ณ5320 - Devolucao de saida		                       ณ
	//ณ5325 - Operacoes geradoras de credito acumulado         ณ
	//ณ5330 - Operacoes geradoras apuradas nas fichas 6A ou 6B ณ
	//ณ5335 - Operacoes geradoras apuradas nas fichas 6C ou 6D ณ
	//|5340 - Dados da exportacao indireta comprovada (nao)    |
	//|5350 - Operacoes nao geradoras de credito acumulado     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GrRegDep (cAlias, aReg5310, aReg5315)
	GrRegDep (cAlias, aReg5315, aReg5320,.T.,,.T.)
	GrRegDep (cAlias, aReg5315, aReg5325,.T.,,.T.)
	GrRegDep (cAlias, aReg5325, aReg5330,.T.,,.T.)
	GrRegDep (cAlias, aReg5325, aReg5335,.T.,,.T.)
	GrRegDep (cAlias, aReg5315, aReg5350,.T.,,.T.)
            
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                                 ณ
	//ณ5360 - Abertura da ficha 3B                             ณ
	//ณ5365 - Movimentacao de itens                            ณ
	//|5370 - IPI e outros tributos na entrada                 | 
	//ณ5375 - Devolucao de saida		                       ณ
	//ณ5380 - Operacoes geradoras de credito acumulado         ณ
	//ณ5385 - Operacoes geradoras apuradas nas fichas 6A ou 6B ณ
	//ณ5390 - Operacoes geradoras apuradas nas fichas 6C ou 6D ณ
	//|5395 - Dados da exportacao indireta comprovada (nao)    |
	//|5400 - Operacoes nao geradoras de credito acumulado     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู    
	GrRegDep (cAlias, aReg5360, aReg5365)	
	GrRegDep (cAlias, aReg5365, aReg5370,.T.,,.T.)
	GrRegDep (cAlias, aReg5365, aReg5375,.T.,,.T.)
	GrRegDep (cAlias, aReg5365, aReg5380,.T.,,.T.)
	GrRegDep (cAlias, aReg5380, aReg5385,.T.,,.T.)
	GrRegDep (cAlias, aReg5380, aReg5390,.T.,,.T.)
	GrRegDep (cAlias, aReg5365, aReg5400,.T.,,.T.)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGravacao dos registros:                                 ณ
	//ณ5410 - Abertura da ficha 3C                             ณ
	//ณ5415 - Movimentacao de itens                            ณ
	//ณ5420 - Devolucao de saida		                       ณ
	//ณ5425 - Operacoes geradoras de credito acumulado         ณ
	//ณ5430 - Operacoes geradoras apuradas nas fichas 6A ou 6B ณ
	//ณ5435 - Operacoes geradoras apuradas nas fichas 6C ou 6D ณ
	//|5440 - Operacoes nao geradoras de credito acumulado     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GrRegDep (cAlias, aReg5410, aReg5415)
	GrRegDep (cAlias, aReg5415, aReg5420,.T.,,.T.)
	GrRegDep (cAlias, aReg5415, aReg5425,.T.,,.T.)
	GrRegDep (cAlias, aReg5425, aReg5430,.T.,,.T.)
	GrRegDep (cAlias, aReg5425, aReg5435,.T.,,.T.)
	GrRegDep (cAlias, aReg5415, aReg5440,.T.,,.T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGravacao do registro Reg0150 - Identificacao do participante  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to len(aReg0150)
	GrRegTrb (cAlias,aReg0150[nX][2], {aReg0150[nX]})
Next nX
                      
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGravacao dos indicadores de movimento dos registros ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
GrvIndMov (cAlias)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGero arquivo magneticoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
OrgTxt (cAlias, cFileDest)                        

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFecho TRB geradoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
GeraTrb (2, @aArq, @cAlias)

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg0000   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura do arquivo digital e identificacao do contribuinte บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ0 - um por arquivo                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg0000 (aWizard, cAlias)
Local	aReg	:= {}
Local	lRet	:= .T.
Local	nPos	:=	0

aAdd(aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "0000")																														//01 - REG
aAdd (aReg[nPos], "LADCA")																														//02 - LADCA
aAdd (aReg[nPos], SubStr (aWizard[1][2], 1, 2))				    																			//03 - COD_VER
aAdd (aReg[nPos], SubStr (aWizard[1][3], 1, 2))				    																			//04 - COD_FIN
aAdd (aReg[nPos], SubStr (aWizard[1][1], 5, 2)+SubStr (aWizard[1][1], 1, 4))				    																			//05 - PERIODO
aAdd (aReg[nPos], SM0->M0_NOMECOM)																												//06 - NOME   
aAdd (aReg[nPos], ConvType(VldIE(Iif (RetPessoa(SM0->M0_CGC) == "J", SM0->M0_CGC, ""))))														//07 - CNPJ
aAdd (aReg[nPos], ConvType(VldIE(SM0->M0_INSC,.F.,.F.)))																						//08 - IE
aAdd (aReg[nPos], ConvType(VldIE(SM0->M0_CNAE,.F.,.F.)))																						//09 - CNAE
aAdd (aReg[nPos], Iif (Upper(SM0->M0_ESTENT) == "EX","",Iif(Len(Alltrim(SM0->M0_CODMUN))<=5,UfCdIBGE(SM0->M0_ESTENT),"")+SM0->M0_CODMUN))	//10 - COD_MUN
aAdd (aReg[nPos], SubStr (aWizard[1][7], 1, 1))				    																			//11 - OP_CRD_OUT   
aAdd (aReg[nPos], SubStr (aWizard[1][8], 1, 12))																								//12 - IE_INTIMA   

GrRegTrb(cAlias,, aReg)
Return(lRet)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg0300   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEnquadramento legal da operacao geradora de credito acumu   บฑฑ
ฑฑบ          ณlado de ICMS                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ0 - um por arquivo                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg0300 (aWizard, cAlias, aReg0300, cFilAnt)
Local	lRet	  := .T.
Local	nPos	  := 0
Local   cAliasCCV := "CCV"      
Local   cCodsLeg  := ""
Local   cCodileg  := ""
                       
cCodsLeg := AllTrim(aWizard[2][1])
If AllTrim(cCodsLeg)<>"" 
 	DbSelectArea(cAliasCCV)
	(cAliasCCV)->(DbSetOrder (1))
	#IFDEF TOP
   	If (TcSrvType ()<>"AS/400")
   		cAliasCCV	:=	GetNextAlias()
   		   	
	    BeginSql Alias cAliasCCV    	
		  SELECT 
		        CCV.CCV_FILIAL, CCV.CCV_CODLEG, CCV.CCV_CODDES, CCV.CCV_ANEXO, CCV.CCV_ARTIG, CCV.CCV_INCIS, 
		        CCV.CCV_ALIN, CCV.CCV_PARAG, CCV.CCV_ITEM, CCV.CCV_LETRA, CCV.CCV_OBSER 
		  FROM 
		      %Table:CCV% CCV 
		  WHERE 
		   	   CCV.CCV_FILIAL=%xFilial:CCV% AND 
			   CCV.%NotDel%					               
		  ORDER BY 
		  		  1				
		EndSql
	Else
	#ENDIF
		cIndex	:= CriaTrab(NIL,.F.)
		cFiltro	:= 'CCV_FILIAL=="'+xFilial ("CCV")
		    
		IndRegua (cAliasCCV, cIndex, CCV->(IndexKey ()),, cFiltro)
		nIndex := RetIndex(cAliasCCV)
		#IFNDEF TOP
		 DbSetIndex (cIndex+OrdBagExt ())
		#ENDIF			
		DbSelectArea (cAliasCCV)
		DbSetOrder (nIndex)
	#IFDEF TOP
	Endif
	#ENDIF
	
	DbSelectArea (cAliasCCV)
	(cAliasCCV)->(DbGoTop ())
	ProcRegua ((cAliasCCV)->(RecCount ()))
	While !(cAliasCCV)->(Eof ())      
       If (cAliasCCV)->CCV_CODLEG $ cCodsLeg
			aAdd(aReg0300, {})
			nPos	:=	Len (aReg0300)
			aAdd (aReg0300[nPos], "0300")																														//01 - REG																													//02 - LASIMCA
			aAdd (aReg0300[nPos], (cAliasCCV)->CCV_CODLEG)					    																			//02 - COD_LEGAL
			aAdd (aReg0300[nPos], (cAliasCCV)->CCV_CODDES)					    																			//03 - DESC
			aAdd (aReg0300[nPos], (cAliasCCV)->CCV_ANEXO)           	                                                                            		//04 - ANEX
			aAdd (aReg0300[nPos], (cAliasCCV)->CCV_ARTIG)				    																			//05 - ART
			aAdd (aReg0300[nPos], (cAliasCCV)->CCV_INCIS)                                                                                             	//06 - INC 
			aAdd (aReg0300[nPos], (cAliasCCV)->CCV_ALIN)                                                                                              	//07 - ALIN
			aAdd (aReg0300[nPos], (cAliasCCV)->CCV_PARAG)                                                                                              	//08 - PRG
			aAdd (aReg0300[nPos], (cAliasCCV)->CCV_ITEM)                                                                                              	//09 - ITM
			aAdd (aReg0300[nPos], (cAliasCCV)->CCV_LETRA)                                                                                              	//10 - LTR
			aAdd (aReg0300[nPos], (cAliasCCV)->CCV_OBSER)                                                                                             	//11 - OBS
			cCodiLeg := (cAliasCCV)->CCV_CODLEG+xFilial(cAliasCCV)
			GrRegTrb(cAlias,cCodiLeg, {aReg0300[nPos]})
       EndIf
	   DbSelectArea(cAliasCCV)
       (cAliasCCV)->(DbSkip())        
	EndDo                            
	(cAliasCCV)->(DbCloseArea())
EndIf	
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg0150   บAutor  ณJuliana Taveira     บ Data ณ  16/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRegistro 0150 - Cadastro de participantes                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg0150 (aReg0150,aSA1SA2)
Local	lRet	:=	.T.
Local	nPos	:=	0
Local	nX		:=	0  

aAdd (aReg0150, {})
nPos	:=	Len (aReg0150)
aAdd (aReg0150[nPos], "0150")

For nX := 1 to len(aSA1SA2)
	aAdd (aReg0150[nPos], aSA1SA2[nX])
Next nX
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg0200   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTabela de identificacao do item.                            บฑฑ
ฑฑบ          ณDevem ser informados os itens mesmo que nao haja movimen-   บฑฑ
ฑฑบ          ณtacao ou existencia de estoque no periodo                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg0200(cAlias, aReg0200, dDataAte, cProd, cCodPro)
Local	lRet   		:= .T.
Local	nPos	 	:= 0
Local   nX          := 0
Local	cAliasSB1	:= "SB1"
Local   cDescProd   := ""
Local   dDataFinal  := ctod("//")
Local   dDataInici  := ctod("//")
Local	lHistTab	:= SuperGetMv("MV_HISTTAB",,.F.) .And. AliasIndic("AIF")
Local   aAuxDesc    := {}
Local   aHist       := {}
Local	aReg0205    := {}    

Default	cProd 		:= (cAliasSB1)->B1_COD+xFilial(cAliasSB1)

DbSelectArea(cAliasSB1)
(cAliasSB1)->(DbGoTop ())
If (cAliasSB1)->(DbSeek(xFilial(cAliasSB1)+cCodPro))
	If aScan (aReg0200, {|aX| aX[2]==cProd}) == 0
		aAdd(aReg0200, {})
		nPos :=	Len (aReg0200)
		aAdd (aReg0200[nPos], "0200")				           //01 - REG
		aAdd (aReg0200[nPos], cProd)				           //02 - COD_ITEM
		aAdd (aReg0200[nPos], (cAliasSB1)->B1_DESC)           //03 - DESCR_ITEM
		aAdd (aReg0200[nPos], (cAliasSB1)->B1_UM)	           //04 - UNI
		aAdd (aReg0200[nPos], Left((cAliasSB1)->B1_POSIPI,2)) //05 - COD_GEN
	EndIf            
	
	GrRegTrb (cAlias, cProd, {aReg0200[nPos]})
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRegistro 0205 - alteracoes do item              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lHistTab
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณMsConHist  retorna o historico de alteracoes do item, caso o parametro ณ
		//ณMV_HISTTAB esteja preenchido com .T.                                   ณ
		//ณ                                                                       ณ
		//ณParametros:                                                            ณ
		//ณParam1 - Alias da tabela                                               ณ
		//ณParam2 - Cod Cli/Forn                                                  ณ
		//ณParam3 - Loja Cli/Forn                                                 ณ
		//ณParam4 - Dt Alteracao inicial                                          ณ
		//ณParam5 - Dt Alteracao final                                            ณ
		//ณParam6 - Cod Produto                                                   ณ
		//ณParam7 - Cod Transp                                                    ณ
		//ณ                                                                       ณ
		//ณRetorno:                                                               ณ
		//ณRet1 - Campo que sofreu alteracao                                      ณ
		//ณRet2 - Conteudo do campo antes da alteracao                            ณ
		//ณRet3 - Dt Alteracao                                                    ณ
		//ณRet4 - Hr Alteracao                                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aHist := MsConHist("SB1","","",,,Substr((cAliasSB1)->B1_COD,1,TamSx3("B1_COD")[1]))
		
		//Verificando se a fun็ใo MsConHist retornou pelo menos um array
		If Len(aHist) > 0
			//Passando para um array auxiliar os arrays que sใo do campo B1_DESC, para ordenar corretamente por DATA e HORA de altera็ใo
			For nX := 1 To Len(aHist)
				If Alltrim(aHist[nX][1]) $ "B1_DESC"
					aAdd(aAuxDesc,aHist[nX])
				EndIf
			Next nX
			//Ordenando descrescentemente o array aAuxDesc de acordo com DATA e HORA de altera็ใo
			If Len(aAuxDesc) > 0
				aAuxDesc := aSort(aAuxDesc,,,{|x,y| Val(Alltrim(dTOs(x[3])))+HoraToInt(Alltrim(x[4])) > Val(Alltrim(dTOs(y[3])))+HoraToInt(Alltrim(y[4]))})
			
				//Atribuindo a variavel cDescProd o valor da 'DESCRI็ใO ANTERIOR DO PRODUTO' da ultima altera็ใo
				cDescProd := aAuxDesc[1][2]
			
				//Atribuindo a ultima data de altera็ใo a variavel dDataFinal
				dDataFinal := aAuxDesc[1][3]
				If Len(aAuxDesc)==1
					//Atribuindo a data da cria็ใo do produto a variavel dDataInici por ter efetuado uma altera็ใo do produto
					dDataInici := (cAliasSB1)->B1_DATREF
					If Empty(dDataInici)
						dDataInici := aAuxDesc[1][3]
					Endif
				Else
					//Atribuindo a penultima data de altera็ใo a variavel dDataInici independente se houve alteracao ou nใo no mesmo dia
					dDataInici := aAuxDesc[2][3]
				Endif
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณRegistro 0205 - Codigo anterior do itemณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
				If dDataFinal < dDataAte
					aReg0205 := {}
					aAdd(aReg0205, {})
					aAdd(aReg0205[1], "0205")													 //01 - REG
					aAdd(aReg0205[1], cProd)								    				 //02 - COD_ANT_ITEM
					aAdd(aReg0205[1], cDescProd)												 //03 - DESCR_ANT_ITEM
					aAdd(aReg0205[1], StrZero(Year(dDataInici),4)+StrZero(Month(dDataInici),2))//04 - PE_INI
					aAdd(aReg0205[1], StrZero(Year(dDataFinal),4)+StrZero(Month(dDataFinal),2))//05 - PE_FIM
				EndIf    
				If Len(aReg0205)>0
					GrRegTrb (cAlias, cProd, aReg0205)
				EndIf
		    EndIf
		EndIf
	EndIf
EndIf
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5010   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura da ficha 1A (Insumos)                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5010(cAlias, aReg5010, cCodPro, cArm, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)   
Local   aSldIni :=	{}
Local   aSldFim :=	{}
Local	lRet   	:=	.T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcEst - Retorna o saldo em quantidade e o custo do produto ณ
//ณinformado na data informada.                                 ณ
//ณ                                                             ณ
//ณParametros:                                                  ณ
//ณParam1 - Produto                                             ณ
//ณParam2 - Armazem                                             ณ
//ณParam3 - Data                                                ณ
//ณ                                                             ณ
//ณRetorno:                                                     ณ
//ณRet1 - Saldo em quantidade                                   ณ
//ณRet2 - Custo moeda 1                                         ณ
//ณRet3 - Custo moeda 2                                         ณ
//ณRet4 - Custo moeda 3                                         ณ
//ณRet5 - Custo moeda 4                                         ณ
//ณRet6 - Custo moeda 5                                         ณ
//ณRet7 - Quantidade segunda unidade de medida                  ณ
//ณ                                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//Conforme orientacao de materiais a funcao calcEst sera sempre com 1 dia a mais ou a menos 
aSldIni := CalcEst(cCodPro, cArm, (dDtSdIni-1)  )
aSldFim := CalcEst(cCodPro, cArm, (dDataAte+1) )

aAdd(aReg5010, {})
nPos5010 := Len (aReg5010)
aAdd (aReg5010[nPos5010], "5010")		//01 - REG
aAdd (aReg5010[nPos5010], cProd)		//02 - COD_ITEM
aAdd (aReg5010[nPos5010], aSldIni[1])	//03 - QUANT_INI
aAdd (aReg5010[nPos5010], nCustoIni)	//04 - CUS_INI
aAdd (aReg5010[nPos5010], nSaldoIni)	//05 - ICMS_INI
aAdd (aReg5010[nPos5010], aSldFim[1])	//06 - QUANT_FIM   
aAdd (aReg5010[nPos5010], nCustoFim)	//07 - CUS_FIM
aAdd (aReg5010[nPos5010], nSaldoFim)	//08 - ICMS_FIM 
Return (lRet)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5015A5020บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMovimentacao de itens (ficha 1A)                              บฑฑ
ฑฑบ          ณIPI e outros tributos na entrada                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ3 - varios por arquivo                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5015A5020(cAlias, aReg5015, aReg5020, cCodPro, dDataDe, dDataAte, nPos5010, cProd, aReg5010)
Local   nPos5015:=	0
Local	nPos5020:=	0
Local   nX      :=	0
Local	nY		:=	0
Local	nZ		:=	0
Local   lRet   	:=	.T.
Local 	aEntr   :=	{}
Local	aDevol  :=	{}
Local	aSaid   :=	{}
Local	aMovInt :=	{}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de entrada do produto e periodo  ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEntr := BuscEntr(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de devolucao do produto e periodo ณ
//ณinformados no parametro                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDevol:= BuscDevl(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de saida do produto e periodo    ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSaid := BuscSaid(cCodPro, dDataDe, dDataAte, cProd)

//Busca as movimenta็๕es internas
aMovInt := BuscMovInt(cCodPro, dDataDe, dDataAte, cProd)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui entradas no vetor aReg5015ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:=1 to len(aEntr)
	aAdd(aReg5015, {})
	nPos5015 := Len(aReg5015)
	aAdd (aReg5015[nPos5015], nPos5010)	       // 01 - Posicao de relacionamento com o registro 5010
	aAdd (aReg5015[nPos5015], "5015")	       // 02 - REG
	aAdd (aReg5015[nPos5015], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5015[nPos5015], aEntr[nX][1])   // 04 - DT_MOV
	aAdd (aReg5015[nPos5015], "")	           // 05 - HIST
	aAdd (aReg5015[nPos5015], aEntr[nX][11])  // 06 - TIPO_DOC
	aAdd (aReg5015[nPos5015], aEntr[nX][3])   // 07 - SER
	aAdd (aReg5015[nPos5015], aEntr[nX][2])   // 08 - NUM_DOC
	aAdd (aReg5015[nPos5015], aEntr[nX][4])   // 09 - CFOP
	aAdd (aReg5015[nPos5015], "")             // 10 - NUM_DI
	aAdd (aReg5015[nPos5015], aEntr[nX][5])   // 11 - COD_PART
	aAdd (aReg5015[nPos5015], aEntr[nx][13] ) // 12 - COD_LANC				
	aAdd (aReg5015[nPos5015], aEntr[nX][6])   // 13 - IND
	aAdd (aReg5015[nPos5015], aEntr[nX][7])   // 14 - COD_ITEM_OUTRA_TAB
	aAdd (aReg5015[nPos5015], aEntr[nX][8])   // 15 - QUAN
	aAdd (aReg5015[nPos5015], aEntr[nX][9])   // 16 - CUST_MERC
	aAdd (aReg5015[nPos5015], aEntr[nX][10])  // 17 - VL_ICMS
	
	If aEntr[nX][12] > 0	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera registro 5020 - IPI e outros tributos na entradaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aAdd(aReg5020, {})
		nPos5020 := Len(aReg5020)
		aAdd (aReg5020[nPos5020], nPos5015)	      // 01 - Posicao de relacionamento com o registro 5015
		aAdd (aReg5020[nPos5020], "5020")	      // 02 - REG
		aAdd (aReg5020[nPos5020], aEntr[nX][12]) // 03 - VAL_IPI
		aAdd (aReg5020[nPos5020], 0) 		      // 04 - VAL_TRIB
	EndIf
Next(nX)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui devolucoes no vetor aReg5015ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nY:=1 to len(aDevol)
	aAdd(aReg5015, {})
	nPos5015 := Len(aReg5015)
	aAdd (aReg5015[nPos5015], nPos5010)	       // 01 - Posicao de relacionamento com o registro 5010
	aAdd (aReg5015[nPos5015], "5015")	       // 02 - REG
	aAdd (aReg5015[nPos5015], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5015[nPos5015], aDevol[nY][1])  // 04 - DT_MOV
	aAdd (aReg5015[nPos5015], "")	           // 05 - HIST
	aAdd (aReg5015[nPos5015], aDevol[nY][11]) // 06 - TIPO_DOC
	aAdd (aReg5015[nPos5015], aDevol[nY][3])  // 07 - SER
	aAdd (aReg5015[nPos5015], aDevol[nY][2])  // 08 - NUM_DOC
	aAdd (aReg5015[nPos5015], aDevol[nY][4])  // 09 - CFOP
	aAdd (aReg5015[nPos5015], "")              // 10 - NUM_DI
	aAdd (aReg5015[nPos5015], aDevol[nY][5])  // 11 - COD_PART
	aAdd (aReg5015[nPos5015], aDevol[nY][13]) // 12 - COD_LANC
	aAdd (aReg5015[nPos5015], aDevol[nY][6])  // 13 - IND
	aAdd (aReg5015[nPos5015], aDevol[nY][7])  // 14 - COD_ITEM_OUTRA_TAB
	aAdd (aReg5015[nPos5015], aDevol[nY][8])  // 15 - QUAN
	aAdd (aReg5015[nPos5015], aDevol[nY][9])  // 16 - CUST_MERC
	aAdd (aReg5015[nPos5015], aDevol[nY][10]) // 17 - VL_ICMS
Next(nY)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui saidas no vetor aReg5015	  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nZ:=1 to len(aSaid)
	aAdd(aReg5015, {})
	nPos5015 := Len(aReg5015)
	aAdd (aReg5015[nPos5015], nPos5010)	      // 01 - Posicao de relacionamento com o registro 5010
	aAdd (aReg5015[nPos5015], "5015")	      // 02 - REG
	aAdd (aReg5015[nPos5015], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5015[nPos5015], aSaid[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5015[nPos5015], "")	          // 05 - HIST
	aAdd (aReg5015[nPos5015], aSaid[nZ][11]) // 06 - TIPO_DOC
	aAdd (aReg5015[nPos5015], aSaid[nZ][3])  // 07 - SER
	aAdd (aReg5015[nPos5015], aSaid[nZ][2])  // 08 - NUM_DOC
	aAdd (aReg5015[nPos5015], aSaid[nZ][4])  // 08 - CFOP
	aAdd (aReg5015[nPos5015], "")            // 09 - NUM_DI
	aAdd (aReg5015[nPos5015], aSaid[nZ][5])  // 10 - COD_PART
	aAdd (aReg5015[nPos5015], aSaid[nZ][13]) // 11 - COD_LANC
	aAdd (aReg5015[nPos5015], aSaid[nZ][6])  // 12 - IND
	aAdd (aReg5015[nPos5015], aSaid[nZ][7])  // 13 - COD_ITEM_OUTRA_TAB
	aAdd (aReg5015[nPos5015], aSaid[nZ][8])  // 14 - QUAN
	aAdd (aReg5015[nPos5015], aSaid[nZ][9])  // 15 - CUST_MERC
	aAdd (aReg5015[nPos5015], aSaid[nZ][10]) // 16 - VL_ICMS
Next(nZ)                  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui movto interno no vetor aReg5015 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nZ:=1 to len(aMovInt)
	aAdd(aReg5015, {})
	nPos5015 := Len(aReg5015)
	aAdd (aReg5015[nPos5015], nPos5010)	      // 01 - Posicao de relacionamento com o registro 5010
	aAdd (aReg5015[nPos5015], "5015")	      // 02 - REG
	aAdd (aReg5015[nPos5015], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5015[nPos5015], aMovInt[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5015[nPos5015], "")	          // 05 - HIST
	aAdd (aReg5015[nPos5015], aMovInt[nZ][11]) // 06 - TIPO_DOC
	aAdd (aReg5015[nPos5015], aMovInt[nZ][3])  // 07 - SER
	aAdd (aReg5015[nPos5015], aMovInt[nZ][2])  // 08 - NUM_DOC
	aAdd (aReg5015[nPos5015], aMovInt[nZ][4])  // 08 - CFOP
	aAdd (aReg5015[nPos5015], "")            // 09 - NUM_DI
	aAdd (aReg5015[nPos5015], aMovInt[nZ][5])  // 10 - COD_PART
	aAdd (aReg5015[nPos5015], aMovInt[nZ][13]) // 11 - COD_LANC
	aAdd (aReg5015[nPos5015], aMovInt[nZ][6])  // 12 - IND
	aAdd (aReg5015[nPos5015], aMovInt[nZ][7])  // 13 - COD_ITEM_OUTRA_TAB
	aAdd (aReg5015[nPos5015], aMovInt[nZ][8])  // 14 - QUAN
	aAdd (aReg5015[nPos5015], aMovInt[nZ][9])  // 15 - CUST_MERC
	aAdd (aReg5015[nPos5015], aMovInt[nZ][10]) // 16 - VL_ICMS
	
	If Val(aMovInt[nZ][11])>=100
		Reg0400(cAlias, aReg0400, aMovInt[nZ][11])
	Endif		
	
Next(nZ)                  
Return (lRet)               

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5060   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura da ficha 1B (valores agragados na industrializacao)บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5060(cAlias, aReg5060, cCodPro, cArm, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
Local   aSldIni :=	{}
Local   aSldFim :=	{}
Local	lRet   	:=	.T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcEst - Retorna o saldo em quantidade e o custo do produto ณ
//ณinformado na data informada.                                 ณ
//ณ                                                             ณ
//ณParametros:                                                  ณ
//ณParam1 - Produto                                             ณ
//ณParam2 - Armazem                                             ณ
//ณParam3 - Data                                                ณ
//ณ                                                             ณ
//ณRetorno:                                                     ณ
//ณRet1 - Saldo em quantidade                                   ณ
//ณRet2 - Custo moeda 1                                         ณ
//ณRet3 - Custo moeda 2                                         ณ
//ณRet4 - Custo moeda 3                                         ณ
//ณRet5 - Custo moeda 4                                         ณ
//ณRet6 - Custo moeda 5                                         ณ
//ณRet7 - Quantidade segunda unidade de medida                  ณ
//ณ                                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSldIni := CalcEst(cCodPro, cArm, dDtSdIni)
aSldFim := CalcEst(cCodPro, cArm, dDataAte)

aAdd(aReg5060, {})
nPos5060 := Len (aReg5060)
aAdd (aReg5060[nPos5060], "5060")		//01 - REG
aAdd (aReg5060[nPos5060], cProd)		//02 - COD_ITEM
aAdd (aReg5060[nPos5060], nCustoIni)	//03 - CUS_INI
aAdd (aReg5060[nPos5060], nSaldoIni)	//04 - ICMS_INI
aAdd (aReg5060[nPos5060], nCustoFim)	//05 - CUS_FIM
aAdd (aReg5060[nPos5060], nSaldoFim)	//06 - ICMS_FIM 
Return (lRet)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5065A5070บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMovimentacao de itens (ficha 1B)                              บฑฑ
ฑฑบ          ณIPI e outros tributos na entrada                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ3 - varios por arquivo                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5065A5070(cAlias, aReg5065, aReg5070, cCodPro, dDataDe, dDataAte, nPos5060, cProd, aReg5060)
Local   nPos5065:=	0
Local	nPos5070:=	0
Local   nX      :=	0
Local	nY		:=	0
Local	nZ		:=	0
Local   lRet   	:=	.T.
Local 	aEntr   :=	{}
Local	aDevol  :=	{}
Local	aSaid   :=	{}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de entrada do produto e periodo  ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEntr := BuscEntr(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de devolucao do produto e periodo ณ
//ณinformados no parametro                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDevol:= BuscDevl(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de saida do produto e periodo    ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSaid := BuscSaid(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui entradas no vetor aReg5065ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:=1 to len(aEntr)
	aAdd(aReg5065, {})
	nPos5065 := Len(aReg5065)
	aAdd (aReg5065[nPos5065], nPos5060)	      // 01 - Posicao de relacionamento com o registro 5060
	aAdd (aReg5065[nPos5065], "5065")	      // 02 - REG
	aAdd (aReg5065[nPos5065], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5065[nPos5065], aEntr[nX][1])  // 04 - DT_MOV
	aAdd (aReg5065[nPos5065], "")	          // 05 - HIST
	aAdd (aReg5065[nPos5065], aEntr[nX][11]) // 06 - TIPO_DOC
	aAdd (aReg5065[nPos5065], aEntr[nX][3])  // 07 - SER
	aAdd (aReg5065[nPos5065], aEntr[nX][2])  // 08 - NUM_DOC
	aAdd (aReg5065[nPos5065], aEntr[nX][4])  // 09 - CFOP
	aAdd (aReg5065[nPos5065], aEntr[nX][5])  // 10 - COD_PART
	aAdd (aReg5065[nPos5065], aEntr[nx][13]) // 11 - COD_LANC				
	aAdd (aReg5065[nPos5065], aEntr[nX][6])  // 12 - IND
	aAdd (aReg5065[nPos5065], aEntr[nX][7])  // 13 - COD_ITEM
	aAdd (aReg5065[nPos5065], aEntr[nX][9])  // 14 - CUST_MERC
	aAdd (aReg5065[nPos5065], aEntr[nX][10]) // 15 - VL_ICMS
	
	If aEntr[nX][12] > 0	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera registro 5070 - IPI e outros tributos na entradaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aAdd(aReg5070, {})
		nPos5070 := Len(aReg5070)
		aAdd (aReg5070[nPos5070], nPos5065)	      // 01 - Posicao de relacionamento com o registro 5065
		aAdd (aReg5070[nPos5070], "5070")	      // 02 - REG
		aAdd (aReg5070[nPos5070], aEntr[nX][12]) // 03 - VAL_IPI
		aAdd (aReg5070[nPos5070], 0) 		      // 04 - VAL_TRIB
	EndIf
Next(nX)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui devolucoes no vetor aReg5065ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nY:=1 to len(aDevol)
	aAdd(aReg5065, {})
	nPos5065 := Len(aReg5065)
	aAdd (aReg5065[nPos5065], nPos5060)	       // 01 - Posicao de relacionamento com o registro 5060
	aAdd (aReg5065[nPos5065], "5065")	       // 02 - REG
	aAdd (aReg5065[nPos5065], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5065[nPos5065], aDevol[nY][1])  // 04 - DT_MOV
	aAdd (aReg5065[nPos5065], "")	           // 05 - HIST
	aAdd (aReg5065[nPos5065], aDevol[nY][11]) // 06 - TIPO_DOC
	aAdd (aReg5065[nPos5065], aDevol[nY][3])  // 07 - SER
	aAdd (aReg5065[nPos5065], aDevol[nY][2])  // 08 - NUM_DOC
	aAdd (aReg5065[nPos5065], aDevol[nY][4])  // 09 - CFOP
	aAdd (aReg5065[nPos5065], aDevol[nY][5])  // 10 - COD_PART
	aAdd (aReg5065[nPos5065], aDevol[nY][13]) // 11 - COD_LANC
	aAdd (aReg5065[nPos5065], aDevol[nY][6])  // 12 - IND
	aAdd (aReg5065[nPos5065], aDevol[nY][7])  // 13 - COD_ITEM
	aAdd (aReg5065[nPos5065], aDevol[nY][9])  // 14 - CUST_MERC
	aAdd (aReg5065[nPos5065], aDevol[nY][10]) // 15 - VL_ICMS
Next(nY)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui saidas no vetor aReg5065	  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nZ:=1 to len(aSaid)
	aAdd(aReg5065, {})
	nPos5065 := Len(aReg5065)
	aAdd (aReg5065[nPos5065], nPos5060)	      // 01 - Posicao de relacionamento com o registro 5060
	aAdd (aReg5065[nPos5065], "5065")	      // 02 - REG
	aAdd (aReg5065[nPos5065], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5065[nPos5065], aSaid[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5065[nPos5065], "")	          // 05 - HIST
	aAdd (aReg5065[nPos5065], aSaid[nZ][11]) // 06 - TIPO_DOC
	aAdd (aReg5065[nPos5065], aSaid[nZ][3])  // 07 - SER
	aAdd (aReg5065[nPos5065], aSaid[nZ][2])  // 08 - NUM_DOC
	aAdd (aReg5065[nPos5065], aSaid[nZ][4])  // 09 - CFOP
	aAdd (aReg5065[nPos5065], aSaid[nZ][5])  // 10 - COD_PART
	aAdd (aReg5065[nPos5065], aSaid[nZ][13]) // 11 - COD_LANC
	aAdd (aReg5065[nPos5065], aSaid[nZ][6])  // 12 - IND
	aAdd (aReg5065[nPos5065], aSaid[nZ][7])  // 13 - COD_ITEM
	aAdd (aReg5065[nPos5065], aSaid[nZ][9])  // 14 - CUST_MERC
	aAdd (aReg5065[nPos5065], aSaid[nZ][10]) // 15 - VL_ICMS
Next(nZ)                  
Return (lRet)              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5080A5085บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGeracao registro 5080 - Abertura da ficha 1C		            บฑฑ
ฑฑบ          ณGeracao registro 5085 - Movimentacao de itens da ficha 1C     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                        บฑฑ
ฑฑบ          ณ3 - varios por arquivo					                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/                                           
Static Function Reg5080A5085(cAlias, aReg5080, aReg5085, cCodPro, cArm, dDataDe, dDataAte, cProd)    
Local lRet 		:= .T.
Local aEnerEle  := {}
Local nY        := 0  
Local nPos5085  := 0
Local cEsp      := "NFCEE"                                    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de energia eletricaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEnerEle := EntEnCom(dDataDe, dDataAte, cEsp, cCodPro, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTratamento para evitar duplicidade do registro 5080.      ณ
//ณSegundo layout, soh pode haver 1 registro 5080 por arquivoณ 
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Empty(aReg5080)
	aAdd (aReg5080, {})
	aAdd (aReg5080[1], "5080")	                   // 01 - REG
	aAdd (aReg5080[1], cProd)                      // 02 - COD_ENERGIA
EndIf

// Registro(s) 5085 - Movimentacoes de Energia Eletrica		
For nY:=1 to Len(aEnerEle)
	aAdd(aReg5085, {})
	nPos5085 :=	Len(aReg5085)
	aAdd (aReg5085[nPos5085], 1)		     // 01 - Posicao de relacionamento com o registro 5080 - serแ sempre 1
	aAdd (aReg5085[nPos5085], "5085")	         // 02 - REG
	aAdd (aReg5085[nPos5085], cSeqLanc)                // 03 - NUM_LANC
	aAdd (aReg5085[nPos5085], aEnerEle[nY][2])	 // 04 - DT_MOV
	aAdd (aReg5085[nPos5085], "")	             // 05 - HIST
	aAdd (aReg5085[nPos5085], aEnerEle[nY][11]) // 06 - TIPO_DOC
	aAdd (aReg5085[nPos5085], aEnerEle[nY][4])  // 07 - SER
	aAdd (aReg5085[nPos5085], aEnerEle[nY][3])  // 08 - NUM_DOC
	aAdd (aReg5085[nPos5085], aEnerEle[nY][5])  // 09 - CFOP
	aAdd (aReg5085[nPos5085], aEnerEle[nY][6])	 // 10 - COD_PART
	aAdd (aReg5085[nPos5085], aEnerEle[nY][13]) // 11 - COD_LANC
	aAdd (aReg5085[nPos5085], aEnerEle[nY][7])	 // 12 - IND
	aAdd (aReg5085[nPos5085], aEnerEle[nY][1])	 // 13 - COD_ITEM_OUTRA_TAB
	aAdd (aReg5085[nPos5085], aEnerEle[nY][8])	 // 14 - QUAN
	aAdd (aReg5085[nPos5085], aEnerEle[nY][9])	 // 15 - CUST_MERC
	aAdd (aReg5085[nPos5085], aEnerEle[nY][10]) // 16 - VL_ICMS
	aAdd (aReg5085[nPos5085], 0)		         // 17 - PERC_RATEIO

	If aEnerEle[nY][12] > 0	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera registro 5090 - outros tributos na entrada ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aAdd(aReg5090, {})
		nPos5090 := Len(aReg5090)
		aAdd (aReg5090[nPos5090], nPos5085)	         // 01 - Posicao de relacionamento com o registro 5085
		aAdd (aReg5090[nPos5090], "5090")	         // 02 - REG
		aAdd (aReg5090[nPos5090], aEnerEle[nY][12]) // 03 - VAL_TRIB
	EndIf
		
Next nY

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5100A5105บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGeracao registro 5100 - Abertura da ficha 1D(Serv.Comunicao)  บฑฑ
ฑฑบ          ณGeracao registro 5105 - Movimentacao de itens da ficha 1D     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                        บฑฑ
ฑฑบ          ณ3 - varios por arquivo	    				                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/                                           
Static Function Reg5100A5105(cAlias, aReg5100, aReg5105, cCodPro, cArm, dDataDe, dDataAte, cProd, nSaldoFim, nCustoFim)  
Local lRet 		:= .T.
Local aComun	:= {}
Local nX        := 0
Local nY        := 0
Local nPos5100  := 0  
Local nPos5105  := 0
Local cEsp      := "NFSC','NTSC"                                   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de energia eletricaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aComun := EntEnCom(dDataDe, dDataAte, cEsp, cCodPro, cProd)

For nX:=1 to len(aComun)
	aAdd(aReg5100, {})
	nPos5100 := Len(aReg5100)
	aAdd (aReg5100[nPos5100], "5100") 	   // 01 - REG
	aAdd (aReg5100[nPos5100], cProd)	   // 02 - COD_SERVICO
	aAdd (aReg5100[nPos5100], nCustoFim)  // 03 - CUSTO_FIM
	aAdd (aReg5100[nPos5100], nSaldoFim)  // 04 - ICMS_FIM
		
	For nY:=1 to len (aComun)
		aAdd(aReg5105, {})
		nPos5105 :=	Len(aReg5105)
		aAdd (aReg5105[nPos5105], nPos5100)	       // 01 - Posicao de relacionamento com o registro 5080
		aAdd (aReg5105[nPos5105], "5105") 	       // 02 - REG
		aAdd (aReg5105[nPos5105], cSeqLanc)              // 03 - NUM_LANC
		aAdd (aReg5105[nPos5105], aComun[nY][2])  // 04 - DT_MOV
		aAdd (aReg5105[nPos5105], "")	           // 05 - HIST
		aAdd (aReg5105[nPos5105], aComun[nY][11]) // 06 - TIPO_DOC
		aAdd (aReg5105[nPos5105], aComun[nY][4])  // 07 - SER
		aAdd (aReg5105[nPos5105], aComun[nY][3])  // 08 - NUM_DOC
		aAdd (aReg5105[nPos5105], aComun[nY][5])  // 09 - CFOP
		aAdd (aReg5105[nPos5105], aComun[nY][6])  // 10 - COD_PART
		aAdd (aReg5105[nPos5105], aComun[nY][13]) // 11 - COD_LANC
		aAdd (aReg5105[nPos5105], aComun[nY][9])  // 12 - CUST_SERV
		aAdd (aReg5105[nPos5105], 0)	           // 13 - VAL_TRIB
		aAdd (aReg5105[nPos5105], aComun[nY][10]) // 14 - VL_ICMS
	Next nY
Next nX
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5110A5115บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGeracao registro 5110 - Abertura da ficha 1E(Serv.Transport)  บฑฑ
ฑฑบ          ณGeracao registro 5115 - Movimentacao de itens da ficha 1E     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                        บฑฑ
ฑฑบ          ณ3 - varios por arquivo					                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/                                           
Static Function Reg5110A5115(cAlias, aReg5110, aReg5115, cCodPro, dDataDe, dDataAte, cProd)  
Local lRet 		:= .T.
Local aTransp	:= {}
Local nX        := 0
Local nY        := 0
Local nPos5110  := 0 
Local nPos5115  := 0
Local cEsp      := "CTR"                                   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de trasnporte      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aTransp := ServTrans(dDataDe, dDataAte, cEsp, cCodPro)

For nX:=1 to len(aTransp)
	aAdd(aReg5110, {})
	nPos5110 := Len(aReg5110)
	aAdd (aReg5110[nPos5110], "5110")  // 01 - REG
	aAdd (aReg5110[nPos5110], cProd)   // 02 - COD_SERVICO
		
	For nY:=1 to len (aTransp)
		aAdd(aReg5115, {})
		nPos5115 :=	Len(aReg5115)
		aAdd (aReg5115[nPos5115], nPos5110)	        // 01 - Posicao de relacionamento com o registro 5100
		aAdd (aReg5115[nPos5115], "5115") 	        // 02 - REG
		aAdd (aReg5115[nPos5115], cSeqLanc)               // 03 - NUM_LANC
		aAdd (aReg5115[nPos5115], aTransp[nY][2])  // 04 - DT_MOV
		aAdd (aReg5115[nPos5115], "")	            // 05 - HIST
		aAdd (aReg5115[nPos5115], aTransp[nY][5])  // 06 - CFOP				
		aAdd (aReg5115[nPos5115], aTransp[nY][11]) // 07 - TIPO_DOC
		aAdd (aReg5115[nPos5115], aTransp[nY][4])  // 08 - SER
		aAdd (aReg5115[nPos5115], aTransp[nY][3])  // 09 - NUM_DOC
		aAdd (aReg5115[nPos5115], "")               // 10 - COD_REMET
		aAdd (aReg5115[nPos5115], "")               // 11 - COD_DEST
		aAdd (aReg5115[nPos5115], "")               // 12 - UF_INICIO
		aAdd (aReg5115[nPos5115], "")               // 13 - UF_DESTINO		
		aAdd (aReg5115[nPos5115], aTransp[nY][6])  // 14 - COD_PART
		aAdd (aReg5115[nPos5115], 0)	            // 15 - ALIQUOTA
		aAdd (aReg5115[nPos5115], aTransp[nY][13]) // 16 - COD_LANC
		aAdd (aReg5115[nPos5115], aTransp[nY][9])  // 17 - VLR_CUST0
		aAdd (aReg5115[nPos5115], aTransp[nY][10]) // 18 - VL_ICMS
    Next nY
Next nX
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5150   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura da ficha 2A                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5150(cAlias, aReg5150, cCodPro, cArm, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
Local   aSldIni :=	{}
Local   aSldFim :=	{}
Local	lRet   	:=	.T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcEst - Retorna o saldo em quantidade e o custo do produto ณ
//ณinformado na data informada.                                 ณ
//ณ                                                             ณ
//ณParametros:                                                  ณ
//ณParam1 - Produto                                             ณ
//ณParam2 - Armazem                                             ณ
//ณParam3 - Data                                                ณ
//ณ                                                             ณ
//ณRetorno:                                                     ณ
//ณRet1 - Saldo em quantidade                                   ณ
//ณRet2 - Custo moeda 1                                         ณ
//ณRet3 - Custo moeda 2                                         ณ
//ณRet4 - Custo moeda 3                                         ณ
//ณRet5 - Custo moeda 4                                         ณ
//ณRet6 - Custo moeda 5                                         ณ
//ณRet7 - Quantidade segunda unidade de medida                  ณ
//ณ                                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSldIni := CalcEst(cCodPro, cArm, dDtSdIni)
aSldFim := CalcEst(cCodPro, cArm, dDataAte)

aAdd(aReg5150, {})
nPos5150 := Len (aReg5150)
aAdd (aReg5150[nPos5150], "5150")		//01 - REG
aAdd (aReg5150[nPos5150], cProd)		//02 - COD_ITEM
aAdd (aReg5150[nPos5150], nCustoIni)	//03 - CUS_INI
aAdd (aReg5150[nPos5150], nSaldoIni)	//04 - ICMS_INI
aAdd (aReg5150[nPos5150], nCustoFim)	//05 - CUS_FIM
aAdd (aReg5150[nPos5150], nSaldoFim)	//06 - ICMS_FIM 
aAdd (aReg5150[nPos5150], aSldFim[1])	//07 - QUANT_PER   
aAdd (aReg5150[nPos5150], 0)			//08 - CUST_UNIT
aAdd (aReg5150[nPos5150], 0)			//09 - ICMS_UNIT
Return (lRet)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5155A5160บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApuracao do custo (ficha 5A)                                  บฑฑ
ฑฑบ          ณMovimentacao de itens (ficha 2A)                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ3 - varios por arquivo                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5155a5160(cAlias, aReg5150, aReg5155, aReg5160, cCodPro, dDataDe, dDataAte, nPos5150, cProd, aReg5150, cNumseq, cChvSD3)   
Local   nPos5160 :=	0
Local   nX       :=	0
Local	nY		 :=	0
Local	nZ		 :=	0
Local   nIcms   :=  0             
Local   lRet   	 :=	.T.
Local 	aEntr    :=	{}
Local	aDevol   :=	{}
Local	aSaid    :=	{}

Default cNumseq := ""
Default cChvSD3 := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de entrada do produto e periodo  ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEntr := BuscEntr(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de devolucao do produto e periodo ณ
//ณinformados no parametro                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDevol:= BuscDevl(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de saida do produto e periodo    ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSaid := BuscSaid(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui entradas no vetor aReg5160ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:=1 to len(aEntr)
	aAdd(aReg5160, {})
	nPos5160 := Len(aReg5160)
	aAdd (aReg5160[nPos5160], nPos5150)	       // 01 - Posicao de relacionamento com o registro 5150
	aAdd (aReg5160[nPos5160], "5160")	       // 02 - REG
	aAdd (aReg5160[nPos5160], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5160[nPos5160], aEntr[nX][1])   // 04 - DT_MOV
	aAdd (aReg5160[nPos5160], "")	           // 05 - HIST
	aAdd (aReg5160[nPos5160], aEntr[nX][11])  // 06 - TIPO_DOC
	aAdd (aReg5160[nPos5160], aEntr[nX][3])   // 07 - SER
	aAdd (aReg5160[nPos5160], aEntr[nX][2])   // 08 - NUM_DOC
	aAdd (aReg5160[nPos5160], aEntr[nx][13])  // 09 - COD_LANC				
	aAdd (aReg5160[nPos5160], aEntr[nX][6])   // 10 - IND
	aAdd (aReg5160[nPos5160], aEntr[nX][7])   // 11 - COD_ITEM
	aAdd (aReg5160[nPos5160], aEntr[nX][8])   // 12 - QUAN
	aAdd (aReg5160[nPos5160], aEntr[nX][9])   // 13 - CUST_ITEM
	aAdd (aReg5160[nPos5160], aEntr[nX][10])  // 14 - VL_ICMS
Next(nX)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui devolucoes no vetor aReg5160ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nY:=1 to len(aDevol)
	aAdd(aReg5160, {})
	nPos5160 := Len(aReg5160)
	aAdd (aReg5160[nPos5160], nPos5150)	       // 01 - Posicao de relacionamento com o registro 5150
	aAdd (aReg5160[nPos5160], "5160")	       // 02 - REG
	aAdd (aReg5160[nPos5160], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5160[nPos5160], aDevol[nY][1])  // 04 - DT_MOV
	aAdd (aReg5160[nPos5160], "")	           // 05 - HIST
	aAdd (aReg5160[nPos5160], aDevol[nY][11]) // 06 - TIPO_DOC
	aAdd (aReg5160[nPos5160], aDevol[nY][3])  // 07 - SER
	aAdd (aReg5160[nPos5160], aDevol[nY][2])  // 08 - NUM_DOC
	aAdd (aReg5160[nPos5160], aDevol[nY][13]) // 09 - COD_LANC
	aAdd (aReg5160[nPos5160], aDevol[nY][6])  // 10 - IND
	aAdd (aReg5160[nPos5160], aDevol[nY][7])  // 11 - COD_ITEM
	aAdd (aReg5160[nPos5160], aDevol[nY][8])  // 12 - QUAN
	aAdd (aReg5160[nPos5160], aDevol[nY][9])  // 13 - CUST_ITEM
	aAdd (aReg5160[nPos5160], aDevol[nY][10]) // 14 - VL_ICMS
Next(nY)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui saidas no vetor aReg5160	  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู      
nIcms := 0
For nZ:=1 to len(aSaid)
	aAdd(aReg5160, {})
	nPos5160 := Len(aReg5160)
	aAdd (aReg5160[nPos5160], nPos5150)	      // 01 - Posicao de relacionamento com o registro 5150
	aAdd (aReg5160[nPos5160], "5160")	      // 02 - REG
	aAdd (aReg5160[nPos5160], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5160[nPos5160], aSaid[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5160[nPos5160], "")	          // 05 - HIST
	aAdd (aReg5160[nPos5160], aSaid[nZ][11]) // 06 - TIPO_DOC
	aAdd (aReg5160[nPos5160], aSaid[nZ][3])  // 07 - SER
	aAdd (aReg5160[nPos5160], aSaid[nZ][2])  // 08 - NUM_DOC
	aAdd (aReg5160[nPos5160], aSaid[nZ][13]) // 09 - COD_LANC
	aAdd (aReg5160[nPos5160], aSaid[nZ][6])  // 10 - IND
	aAdd (aReg5160[nPos5160], aSaid[nZ][7])  // 11 - COD_ITEM
	aAdd (aReg5160[nPos5160], aSaid[nZ][8])  // 12 - QUAN
	aAdd (aReg5160[nPos5160], aSaid[nZ][9])  // 13 - CUST_ITEM
	aAdd (aReg5160[nPos5160], aSaid[nZ][10]) // 14 - VL_ICMS        	
    nIcms := nIcms + aSaid[nZ][10]

	//Inclui no vetor aReg5155 as informa็๕es do Insumo
	If SB1->(dbSeek(xFilial("SB1")+aSaid[nZ][7]))
		ProcEstru(SB1->B1_COD, cAlias, SB1->B1_UM, aReg5150, aReg5155, nPos5150, dDataDe, dDataAte)
	EndIf	
    
Next(nZ)                      
Return (lRet)             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5165   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura da ficha 2B                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5165(cAlias, aReg5165, cCodPro, cArm, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
Local   aSldIni :=	{}
Local   aSldFim :=	{}
Local	lRet   	:=	.T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcEst - Retorna o saldo em quantidade e o custo do produto ณ
//ณinformado na data informada.                                 ณ
//ณ                                                             ณ
//ณParametros:                                                  ณ
//ณParam1 - Produto                                             ณ
//ณParam2 - Armazem                                             ณ
//ณParam3 - Data                                                ณ
//ณ                                                             ณ
//ณRetorno:                                                     ณ
//ณRet1 - Saldo em quantidade                                   ณ
//ณRet2 - Custo moeda 1                                         ณ
//ณRet3 - Custo moeda 2                                         ณ
//ณRet4 - Custo moeda 3                                         ณ
//ณRet5 - Custo moeda 4                                         ณ
//ณRet6 - Custo moeda 5                                         ณ
//ณRet7 - Quantidade segunda unidade de medida                  ณ
//ณ                                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSldIni := CalcEst(cCodPro, cArm, dDtSdIni)
aSldFim := CalcEst(cCodPro, cArm, dDataAte)

aAdd(aReg5165, {})
nPos5165 := Len (aReg5165)
aAdd (aReg5165[nPos5165], "5165")		//01 - REG
aAdd (aReg5165[nPos5165], cProd)		//02 - COD_ITEM
aAdd (aReg5165[nPos5165], nCustoIni)	//03 - CUS_INI
aAdd (aReg5165[nPos5165], nSaldoIni)	//04 - ICMS_INI
aAdd (aReg5165[nPos5165], nCustoFim)	//05 - CUS_FIM
aAdd (aReg5165[nPos5165], nSaldoFim)	//06 - ICMS_FIM 
aAdd (aReg5165[nPos5165], aSldFim[1])	//07 - QUANT_PER   
aAdd (aReg5165[nPos5165], 0)			//08 - CUST_UNIT 
aAdd (aReg5165[nPos5165], 0)			//09 - ICMS_UNIT 
Return (lRet)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5170A5175บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApuracao do custo (ficha 5A)                                  บฑฑ
ฑฑบ          ณMovimentacao de itens (ficha 2B)                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ3 - varios por arquivo                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5170A5175(cAlias, aReg5170, aReg5175, cCodPro, dDataDe, dDataAte, nPos5165, cProd, aReg5165, cNumseq, cChvSD3)
Local   nPos5170:=	0
Local   nPos5175:=	0
Local   nX      :=	0
Local	nY		:=	0
Local	nZ		:=	0  
Local   nIcms   :=  0             
Local   nCusto  :=  0
Local   nQtde   :=  0
Local   lRet   	:=	.T.
Local 	aEntr   :=	{}
Local	aDevol  :=	{}
Local	aSaid   :=	{}
Local	cAliasSD3:= "SD3"

Default cNumseq := ""
Default cChvSD3 := ""
                                                                     
If AllTrim(cChvSD3) <> ""
    DbSelectArea(cAliasSD3)
    (cAliasSD3)->(DbGoTop ())
    If (cAliasSD3)->(DbSeek(xFilial(cAliasSD3)+cNumseq+cChvSD3+cCodPro))
		aAdd(aReg5170, {})
		nPos5170 := Len(aReg5170)
		aAdd (aReg5170[nPos5170], nPos5165)	                // 01 - Posicao de relacionamento com o registro 5165
		aAdd (aReg5170[nPos5170], "5170")	                // 02 - REG
		aAdd (aReg5170[nPos5170], cProd)	                // 03 - COD_INS
		aAdd (aReg5170[nPos5170], (cAliasSD3)->D3_QUANT)   // 04 - QUANT_INS
		aAdd (aReg5170[nPos5170], 0)                     	// 05 - CUST_UNIT
		aAdd (aReg5170[nPos5170], 0)                       // 06 - ICMS_UNIT
		aAdd (aReg5170[nPos5170], (cAliasSD3)->D3_PERDA)   // 07 - PERD_NORM
		aAdd (aReg5170[nPos5170], 0)                       // 08 - GANHO_NORM
		nCusto := (cAliasSD3)->D3_CUSTO1
		nQtde  := (cAliasSD3)->D3_QUANT                     
		nIcms  := 0
    EndIf
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de entrada do produto e periodo  ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEntr := BuscEntr(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de devolucao do produto e periodo ณ
//ณinformados no parametro                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDevol:= BuscDevl(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de saida do produto e periodo    ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSaid := BuscSaid(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui entradas no vetor aReg5175ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:=1 to len(aEntr)
	aAdd(aReg5175, {})
	nPos5175 := Len(aReg5175)
	aAdd (aReg5175[nPos5175], nPos5165)	       // 01 - Posicao de relacionamento com o registro 5165
	aAdd (aReg5175[nPos5175], "5175")	       // 02 - REG
	aAdd (aReg5175[nPos5175], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5175[nPos5175], aEntr[nX][1])   // 04 - DT_MOV
	aAdd (aReg5175[nPos5175], "")	           // 05 - HIST
	aAdd (aReg5175[nPos5175], aEntr[nX][4])   // 06 - CFOP	
	aAdd (aReg5175[nPos5175], aEntr[nX][11])  // 07 - TIPO_DOC
	aAdd (aReg5175[nPos5175], aEntr[nX][3])   // 08 - SER
	aAdd (aReg5175[nPos5175], aEntr[nX][2])   // 09 - NUM_DOC
	aAdd (aReg5175[nPos5175], aEntr[nx][5])   // 10 - COD_PART				
	aAdd (aReg5175[nPos5175], aEntr[nx][13] ) // 11 - COD_LANC				
	aAdd (aReg5175[nPos5175], aEntr[nX][6])   // 12 - IND
	aAdd (aReg5175[nPos5175], aEntr[nX][7])   // 13 - COD_ITEM
	aAdd (aReg5175[nPos5175], aEntr[nX][8])   // 14 - QUAN
	aAdd (aReg5175[nPos5175], aEntr[nX][9])   // 15 - CUST_ITEM
	aAdd (aReg5175[nPos5175], aEntr[nX][10])  // 16 - VL_ICMS
Next(nX)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui devolucoes no vetor aReg5175ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nY:=1 to len(aDevol)
	aAdd(aReg5175, {})
	nPos5175 := Len(aReg5175)
	aAdd (aReg5175[nPos5175], nPos5165)	       // 01 - Posicao de relacionamento com o registro 5165
	aAdd (aReg5175[nPos5175], "5175")	       // 02 - REG
	aAdd (aReg5175[nPos5175], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5175[nPos5175], aDevol[nY][1])  // 04 - DT_MOV
	aAdd (aReg5175[nPos5175], "")	           // 05 - HIST
	aAdd (aReg5175[nPos5175], aDevol[nY][11]) // 06 - TIPO_DOC
	aAdd (aReg5175[nPos5175], aDevol[nY][3])  // 07 - SER
	aAdd (aReg5175[nPos5175], aDevol[nY][2])  // 08 - NUM_DOC
	aAdd (aReg5175[nPos5175], aDevol[nY][13]) // 09 - COD_LANC
	aAdd (aReg5175[nPos5175], aDevol[nY][6])  // 10 - IND
	aAdd (aReg5175[nPos5175], aDevol[nY][7])  // 11 - COD_ITEM
	aAdd (aReg5175[nPos5175], aDevol[nY][8])  // 12 - QUAN
	aAdd (aReg5175[nPos5175], aDevol[nY][9])  // 13 - CUST_ITEM
	aAdd (aReg5175[nPos5175], aDevol[nY][10]) // 14 - VL_ICMS
Next(nY)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui saidas no vetor aReg5175	  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nZ:=1 to len(aSaid)
	aAdd(aReg5175, {})
	nPos5175 := Len(aReg5175)
	aAdd (aReg5175[nPos5175], nPos5165)	      // 01 - Posicao de relacionamento com o registro 5165
	aAdd (aReg5175[nPos5175], "5175")	      // 02 - REG
	aAdd (aReg5175[nPos5175], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5175[nPos5175], aSaid[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5175[nPos5175], "")	          // 05 - HIST
	aAdd (aReg5175[nPos5175], aSaid[nZ][11]) // 06 - TIPO_DOC
	aAdd (aReg5175[nPos5175], aSaid[nZ][3])  // 07 - SER
	aAdd (aReg5175[nPos5175], aSaid[nZ][2])  // 08 - NUM_DOC
	aAdd (aReg5175[nPos5175], aSaid[nZ][13]) // 09 - COD_LANC
	aAdd (aReg5175[nPos5175], aSaid[nZ][6])  // 10 - IND
	aAdd (aReg5175[nPos5175], aSaid[nZ][7])  // 11 - COD_ITEM
	aAdd (aReg5175[nPos5175], aSaid[nZ][8])  // 12 - QUAN
	aAdd (aReg5175[nPos5175], aSaid[nZ][9])  // 13 - CUST_ITEM
	aAdd (aReg5175[nPos5175], aSaid[nZ][10]) // 14 - VL_ICMS
    nIcms := nIcms + aSaid[nZ][10]                               
Next(nZ)                  
If nQtde <> 0 .And. nPos5170 <> 0
    aReg5170[nPos5170][5] := nIcms/nQtde              
    aReg5170[nPos5170][6] := nCusto/nQtde           
EndIf
Return (lRet)             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5180   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura da ficha 2C                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5180(cAlias, aReg5180, cCodPro, cArm, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
Local   aSldIni :=	{}
Local   aSldFim :=	{}
Local	lRet   	:=	.T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcEst - Retorna o saldo em quantidade e o custo do produto ณ
//ณinformado na data informada.                                 ณ
//ณ                                                             ณ
//ณParametros:                                                  ณ
//ณParam1 - Produto                                             ณ
//ณParam2 - Armazem                                             ณ
//ณParam3 - Data                                                ณ
//ณ                                                             ณ
//ณRetorno:                                                     ณ
//ณRet1 - Saldo em quantidade                                   ณ
//ณRet2 - Custo moeda 1                                         ณ
//ณRet3 - Custo moeda 2                                         ณ
//ณRet4 - Custo moeda 3                                         ณ
//ณRet5 - Custo moeda 4                                         ณ
//ณRet6 - Custo moeda 5                                         ณ
//ณRet7 - Quantidade segunda unidade de medida                  ณ
//ณ                                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSldIni := CalcEst(cCodPro, cArm, dDtSdIni)
aSldFim := CalcEst(cCodPro, cArm, dDataAte)

aAdd(aReg5180, {})
nPos5180 := Len (aReg5180)
aAdd (aReg5180[nPos5180], "5180")		//01 - REG
aAdd (aReg5180[nPos5180], cProd)		//02 - COD_ITEM
aAdd (aReg5180[nPos5180], nCustoIni)	//03 - CUS_INI
aAdd (aReg5180[nPos5180], nSaldoIni)	//04 - ICMS_INI
aAdd (aReg5180[nPos5180], nCustoFim)	//05 - CUS_FIM
aAdd (aReg5180[nPos5180], nSaldoFim)   //06 - ICMS_FIM 
Return (lRet)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5185   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMovimentacao de itens (ficha 2C)                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ3 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5185(cAlias, aReg5185, cCodPro, dDataDe, dDataAte, nPos5180, cProd, aReg5180)
Local   nPos5185:=	0
Local   nX      :=	0
Local	nY		:=	0
Local	nZ		:=	0
Local   lRet   	:=	.T.
Local 	aEntr   :=	{}
Local	aDevol  :=	{}
Local	aSaid   :=	{}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de entrada do produto e periodo  ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEntr := BuscEntr(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de devolucao do produto e periodo ณ
//ณinformados no parametro                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDevol:= BuscDevl(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de saida do produto e periodo    ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSaid := BuscSaid(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui entradas no vetor aReg5185ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:=1 to Len(aEntr)
	aAdd(aReg5185, {})
	nPos5185 := Len(aReg5185)
	aAdd (aReg5185[nPos5185], nPos5180)	       // 01 - Posicao de relacionamento com o registro 5180
	aAdd (aReg5185[nPos5185], "5185")	       // 02 - REG
	aAdd (aReg5185[nPos5185], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5185[nPos5185], aEntr[nX][1])   // 04 - DT_MOV
	aAdd (aReg5185[nPos5185], "")	           // 05 - HIST
	aAdd (aReg5185[nPos5185], aEntr[nX][11])  // 06 - TIPO_DOC
	aAdd (aReg5185[nPos5185], aEntr[nX][3])   // 07 - SER
	aAdd (aReg5185[nPos5185], aEntr[nX][2])   // 08 - NUM_DOC
	aAdd (aReg5185[nPos5185], aEntr[nx][13] ) // 09 - COD_LANC				
	aAdd (aReg5185[nPos5185], aEntr[nX][6])   // 10 - IND
	aAdd (aReg5185[nPos5185], aEntr[nX][7])   // 11 - COD_ITEM
	aAdd (aReg5185[nPos5185], aEntr[nX][8])   // 12 - QUAN
	aAdd (aReg5185[nPos5185], aEntr[nX][9])   // 13 - CUST_ITEM
	aAdd (aReg5185[nPos5185], aEntr[nX][10])  // 14 - VL_ICMS
Next(nX)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui devolucoes no vetor aReg5185ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nY:=1 to len(aDevol)
	aAdd(aReg5185, {})
	nPos5185 := Len(aReg5185)
	aAdd (aReg5185[nPos5185], nPos5180)	       // 01 - Posicao de relacionamento com o registro 5180
	aAdd (aReg5185[nPos5185], "5185")	       // 02 - REG
	aAdd (aReg5185[nPos5185], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5185[nPos5185], aDevol[nY][1])  // 04 - DT_MOV
	aAdd (aReg5185[nPos5185], "")	           // 05 - HIST
	aAdd (aReg5185[nPos5185], aDevol[nY][11]) // 06 - TIPO_DOC
	aAdd (aReg5185[nPos5185], aDevol[nY][3])  // 07 - SER
	aAdd (aReg5185[nPos5185], aDevol[nY][2])  // 08 - NUM_DOC
	aAdd (aReg5185[nPos5185], aDevol[nY][13]) // 09 - COD_LANC
	aAdd (aReg5185[nPos5185], aDevol[nY][6])  // 10 - IND
	aAdd (aReg5185[nPos5185], aDevol[nY][7])  // 11 - COD_ITEM
	aAdd (aReg5185[nPos5185], aDevol[nY][8])  // 12 - QUAN
	aAdd (aReg5185[nPos5185], aDevol[nY][9])  // 13 - CUST_ITEM
	aAdd (aReg5185[nPos5185], aDevol[nY][10]) // 14 - VL_ICMS
Next(nY)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui saidas no vetor aReg5185	  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nZ:=1 to len(aSaid)
	aAdd(aReg5185, {})
	nPos5185 := Len(aReg5185)
	aAdd (aReg5185[nPos5185], nPos5180)	      // 01 - Posicao de relacionamento com o registro 5180
	aAdd (aReg5185[nPos5185], "5185")	      // 02 - REG
	aAdd (aReg5185[nPos5185], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5185[nPos5185], aSaid[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5185[nPos5185], "")	          // 05 - HIST
	aAdd (aReg5185[nPos5185], aSaid[nZ][11]) // 06 - TIPO_DOC
	aAdd (aReg5185[nPos5185], aSaid[nZ][3])  // 07 - SER
	aAdd (aReg5185[nPos5185], aSaid[nZ][2])  // 08 - NUM_DOC
	aAdd (aReg5185[nPos5185], aSaid[nZ][13]) // 09 - COD_LANC
	aAdd (aReg5185[nPos5185], aSaid[nZ][6])  // 10 - IND
	aAdd (aReg5185[nPos5185], aSaid[nZ][7])  // 11 - COD_ITEM
	aAdd (aReg5185[nPos5185], aSaid[nZ][8])  // 12 - QUAN
	aAdd (aReg5185[nPos5185], aSaid[nZ][9])  // 13 - CUST_ITEM
	aAdd (aReg5185[nPos5185], aSaid[nZ][10]) // 14 - VL_ICMS
Next(nZ)                  
Return (lRet)          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5190   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura da ficha 2D                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
/*/
Static Function Reg5190(cAlias, aReg5190, cCodPro, cArm, dDataDe, dDataAte, nSaldoFim, nCustoFim, cProd)
Local   aSldIni :=	{}
Local   aSldFim :=	{}
Local	lRet   	:=	.T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcEst - Retorna o saldo em quantidade e o custo do produto ณ
//ณinformado na data informada.                                 ณ
//ณ                                                             ณ
//ณParametros:                                                  ณ
//ณParam1 - Produto                                             ณ
//ณParam2 - Armazem                                             ณ
//ณParam3 - Data                                                ณ
//ณ                                                             ณ
//ณRetorno:                                                     ณ
//ณRet1 - Saldo em quantidade                                   ณ
//ณRet2 - Custo moeda 1                                         ณ
//ณRet3 - Custo moeda 2                                         ณ
//ณRet4 - Custo moeda 3                                         ณ
//ณRet5 - Custo moeda 4                                         ณ
//ณRet6 - Custo moeda 5                                         ณ
//ณRet7 - Quantidade segunda unidade de medida                  ณ
//ณ                                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  
aSldIni := CalcEst(cCodPro, cArm, dDtSdIni)
aSldFim := CalcEst(cCodPro, cArm, dDataAte)

aAdd(aReg5190, {})
nPos5190 := Len (aReg5190)
aAdd (aReg5190[nPos5190], "5190")		//01 - REG
aAdd (aReg5190[nPos5190], cProd)		//02 - COD_SERV
//aAdd (aReg5190[nPos5190], aSldFim[2])	//03 - CUS_FIM 
aAdd (aReg5190[nPos5190], nCustoFim)	//03 - CUS_FIM
aAdd (aReg5190[nPos5190], nSaldoFim)	//04 - ICMS_FIM 
Return (lRet)       
/*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5195   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMovimentacao de itens (ficha 2D)                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ3 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
/*/
Static Function Reg5195(cAlias, aReg5195, cCodPro, dDataDe, dDataAte, nPos5190, cProd, aReg5190)
Local   nPos5195:=	0
Local   nX      :=	0
Local	nY		:=	0
Local	nZ		:=	0
Local   lRet   	:=	.T.
Local 	aEntr   :=	{}
Local	aDevol  :=	{}
Local	aSaid   :=	{}
   
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de entrada do produto e periodo  ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEntr := BuscEntr(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de devolucao do produto e periodo ณ
//ณinformados no parametro                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDevol:= BuscDevl(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de saida do produto e periodo    ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSaid := BuscSaid(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui entradas no vetor aReg5195ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:=1 to len(aEntr)
	aAdd(aReg5195, {})
	nPos5195 := Len(aReg5195)
	aAdd (aReg5195[nPos5195], nPos5190)	       // 01 - Posicao de relacionamento com o registro 5190
	aAdd (aReg5195[nPos5195], "5195")	       // 02 - REG
	aAdd (aReg5195[nPos5195], 0)	           // 03 - NUM_LANC
	aAdd (aReg5195[nPos5195], aEntr[nX][1])   // 04 - DT_MOV
	aAdd (aReg5195[nPos5195], "")	           // 05 - HIST
	aAdd (aReg5195[nPos5195], aEntr[nX][11])  // 06 - TIPO_DOC
	aAdd (aReg5195[nPos5195], aEntr[nX][3])   // 07 - SER
	aAdd (aReg5195[nPos5195], aEntr[nX][2])   // 08 - NUM_DOC
	aAdd (aReg5195[nPos5195], aEntr[nx][13] ) // 09 - COD_LANC				
	aAdd (aReg5195[nPos5195], aEntr[nX][7])   // 10 - COD_ITEM
	aAdd (aReg5195[nPos5195], aEntr[nX][8])   // 11 - QUAN
	aAdd (aReg5195[nPos5195], aEntr[nX][9])   // 12 - VLR_CUSTO
	aAdd (aReg5195[nPos5195], aEntr[nX][10])  // 13 - VL_ICMS
Next(nX)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui devolucoes no vetor aReg5195ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nY:=1 to len(aDevol)
	aAdd(aReg5195, {})
	nPos5195 := Len(aReg5195)
	aAdd (aReg5195[nPos5195], nPos5190)	       // 01 - Posicao de relacionamento com o registro 5190
	aAdd (aReg5195[nPos5195], "5195")	       // 02 - REG
	aAdd (aReg5195[nPos5195], 0)	           // 03 - NUM_LANC
	aAdd (aReg5195[nPos5195], aDevol[nY][1])  // 04 - DT_MOV
	aAdd (aReg5185[nPos5195], "")	           // 05 - HIST
	aAdd (aReg5195[nPos5195], aDevol[nY][11]) // 06 - TIPO_DOC
	aAdd (aReg5195[nPos5195], aDevol[nY][3])  // 07 - SER
	aAdd (aReg5195[nPos5195], aDevol[nY][2])  // 08 - NUM_DOC
	aAdd (aReg5195[nPos5195], aDevol[nY][13]) // 09 - COD_LANC
	aAdd (aReg5195[nPos5195], aDevol[nY][7])  // 10 - COD_ITEM
	aAdd (aReg5195[nPos5195], aDevol[nY][8])  // 11 - QUAN
	aAdd (aReg5195[nPos5195], aDevol[nY][9])  // 12 - CUST_ITEM
	aAdd (aReg5195[nPos5195], aDevol[nY][10]) // 13 - VL_ICMS
Next(nY)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui saidas no vetor aReg5195	  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nZ:=1 to len(aSaid)
	aAdd(aReg5195, {})
	nPos5195 := Len(aReg5195)
	aAdd (aReg5195[nPos5195], nPos5190)	      // 01 - Posicao de relacionamento com o registro 5190
	aAdd (aReg5195[nPos5195], "5195")	      // 02 - REG
	aAdd (aReg5195[nPos5195], 0)	          // 03 - NUM_LANC
	aAdd (aReg5195[nPos5195], aSaid[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5195[nPos5195], "")	          // 05 - HIST
	aAdd (aReg5195[nPos5195], aSaid[nZ][11]) // 06 - TIPO_DOC
	aAdd (aReg5195[nPos5195], aSaid[nZ][3])  // 07 - SER
	aAdd (aReg5195[nPos5195], aSaid[nZ][2])  // 08 - NUM_DOC
	aAdd (aReg5195[nPos5195], aSaid[nZ][13]) // 09 - COD_LANC
	aAdd (aReg5195[nPos5195], aSaid[nZ][7])  // 10 - COD_ITEM
	aAdd (aReg5195[nPos5195], aSaid[nZ][8])  // 11 - QUAN
	aAdd (aReg5195[nPos5195], aSaid[nZ][9])  // 12 - CUST_ITEM
	aAdd (aReg5195[nPos5195], aSaid[nZ][10]) // 13 - VL_ICMS
Next(nZ)                  
Return (lRet)          
/*/   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg52105215 บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura da ficha 2E                                          บฑฑ
ฑฑบ          ณMovimentacao da ficha 2E                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5210A5215(cAlias, aReg5210, aReg5215, cCodPro, dDataDe, dDataAte, cProd)  
Local   nPos5210:= 0
Local   nPos5215:= 0 
Local	lRet   	:=	.T.
Local   nX      :=	0
Local	nY		:=	0
Local	nZ		:=	0
Local 	aEntr   :=	{}
Local	aDevol  :=	{}
Local	aSaid   :=	{}

aAdd(aReg5210, {})
nPos5210 := Len (aReg5210)
aAdd (aReg5210[nPos5210], "5210")		//01 - REG
aAdd (aReg5210[nPos5210], cProd)		//02 - COD_ITEM

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de entrada do produto e periodo  ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEntr := BuscEntr(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de devolucao do produto e periodo ณ
//ณinformados no parametro                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDevol:= BuscDevl(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de saida do produto e periodo    ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSaid := BuscSaid(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui entradas no vetor aReg5215ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:=1 to len(aEntr)
	aAdd(aReg5215, {})
	nPos5215 := Len(aReg5215)
	aAdd (aReg5215[nPos5215], nPos5210)	       // 01 - Posicao de relacionamento com o registro 5210
	aAdd (aReg5215[nPos5215], "5215")	       // 02 - REG
	aAdd (aReg5215[nPos5215], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5215[nPos5215], aEntr[nX][1])   // 04 - DT_MOV
	aAdd (aReg5215[nPos5215], "")	           // 05 - HIST
	aAdd (aReg5215[nPos5215], aEntr[nX][11])  // 06 - TIPO_DOC
	aAdd (aReg5215[nPos5215], aEntr[nX][3])   // 07 - SER
	aAdd (aReg5215[nPos5215], aEntr[nX][2])   // 08 - NUM_DOC
	aAdd (aReg5215[nPos5215], aEntr[nx][13] ) // 09 - COD_LANC
	aAdd (aReg5215[nPos5215], aEntr[nX][6])   // 10 - IND				
	aAdd (aReg5215[nPos5215], aEntr[nX][7])   // 11 - COD_ITEM
	aAdd (aReg5215[nPos5215], aEntr[nX][8])   // 12 - QUAN
	aAdd (aReg5215[nPos5215], aEntr[nX][9])   // 13 - CUST_MERC
	aAdd (aReg5215[nPos5215], aEntr[nX][10])  // 14 - VL_ICMS 
	aAdd (aReg5215[nPos5215], 0)              // 15 - PERC_RAT
Next(nX)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui devolucoes no vetor aReg5215ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nY:=1 to len(aDevol)
	aAdd(aReg5215, {})
	nPos5215 := Len(aReg5215)
	aAdd (aReg5215[nPos5215], nPos5210)	       // 01 - Posicao de relacionamento com o registro 5210
	aAdd (aReg5215[nPos5215], "5215")	       // 02 - REG
	aAdd (aReg5215[nPos5215], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5215[nPos5215], aDevol[nY][1])  // 04 - DT_MOV
	aAdd (aReg5215[nPos5215], "")	           // 05 - HIST
	aAdd (aReg5215[nPos5215], aDevol[nY][11]) // 06 - TIPO_DOC
	aAdd (aReg5215[nPos5215], aDevol[nY][3])  // 07 - SER
	aAdd (aReg5215[nPos5215], aDevol[nY][2])  // 08 - NUM_DOC
	aAdd (aReg5215[nPos5215], aDevol[nY][13]) // 09 - COD_LANC
	aAdd (aReg5215[nPos5215], aDevol[nY][6])  // 10 - IND	
	aAdd (aReg5215[nPos5215], aDevol[nY][7])  // 11 - COD_ITEM
	aAdd (aReg5215[nPos5215], aDevol[nY][8])  // 12 - QUAN
	aAdd (aReg5215[nPos5215], aDevol[nY][9])  // 13 - CUST_ITEM
	aAdd (aReg5215[nPos5215], aDevol[nY][10]) // 14 - VL_ICMS
	aAdd (aReg5215[nPos5215], 0)              // 15 - PERC_RAT	
Next(nY)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui saidas no vetor aReg5215	  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nZ:=1 to len(aSaid)
	aAdd(aReg5215, {})
	nPos5215 := Len(aReg5215)
	aAdd (aReg5215[nPos5215], nPos5210)	      // 01- Posicao de relacionamento com o registro 5210
	aAdd (aReg5215[nPos5215], "5215")	      // 02 - REG
	aAdd (aReg5215[nPos5215], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5215[nPos5215], aSaid[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5215[nPos5215], "")	          // 05 - HIST
	aAdd (aReg5215[nPos5215], aSaid[nZ][11]) // 06 - TIPO_DOC
	aAdd (aReg5215[nPos5215], aSaid[nZ][3])  // 07 - SER
	aAdd (aReg5215[nPos5215], aSaid[nZ][2])  // 08 - NUM_DOC
	aAdd (aReg5215[nPos5215], aSaid[nZ][13]) // 09 - COD_LANC 
	aAdd (aReg5215[nPos5215], aSaid[nZ][6])  // 10 - IND 
	aAdd (aReg5215[nPos5215], aSaid[nZ][7])  // 11 - COD_ITEM
	aAdd (aReg5215[nPos5215], aSaid[nZ][8])  // 12 - QUAN
	aAdd (aReg5215[nPos5215], aSaid[nZ][9])  // 13 - CUST_MERC
	aAdd (aReg5215[nPos5215], aSaid[nZ][10]) // 14 - VL_ICMS
	aAdd (aReg5215[nPos5215], 0)              // 15 - PERC_RAT	
Next(nZ)                  
Return (lRet)          
                                                             
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5230A5240บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura da ficha 2F                                          บฑฑ
ฑฑบ          ณMovimentacao da ficha 2F                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5230A5240(cAlias, aReg5230, aReg5235, aReg5240, cCodPro, dDataDe, dDataAte, cProd)     
Local   nPos5230:= 0
Local   nPos5240:= 0 
Local   nX      :=	0
Local	nY		:=	0
Local	nZ		:=	0
Local   lRet   	:=	.T.
Local 	aEntr   :=	{}
Local	aDevol  :=	{}
Local	aSaid   :=	{}

aAdd(aReg5230, {})
nPos5230 := Len (aReg5230)
aAdd (aReg5230[nPos5230], "5230")		//01 - REG
aAdd (aReg5230[nPos5230], cProd)		//02 - COD_INSUMO_CONJ

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de entrada do produto e periodo  ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEntr := BuscEntr(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de devolucao do produto e periodo ณ
//ณinformados no parametro                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDevol:= BuscDevl(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de saida do produto e periodo    ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSaid := BuscSaid(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui entradas no vetor aReg5240ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:=1 to len(aEntr)
	aAdd(aReg5240, {})
	nPos5240 := Len(aReg5240)
	aAdd (aReg5240[nPos5240], nPos5230)	       // 01 - Posicao de relacionamento com o registro 5230
	aAdd (aReg5240[nPos5240], "5240")	       // 02 - REG
	aAdd (aReg5240[nPos5240], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5240[nPos5240], aEntr[nX][1])   // 04 - DT_MOV
	aAdd (aReg5240[nPos5240], "")	           // 05 - HIST
	aAdd (aReg5240[nPos5240], aEntr[nX][11])  // 06 - TIPO_DOC_INT
	aAdd (aReg5240[nPos5240], aEntr[nX][3])   // 07 - SER_INT
	aAdd (aReg5240[nPos5240], aEntr[nX][2])   // 08 - NUM_DOC
	aAdd (aReg5240[nPos5240], aEntr[nx][13] ) // 09 - COD_LANC
	aAdd (aReg5240[nPos5240], aEntr[nX][6])   // 10 - IND				
	aAdd (aReg5240[nPos5240], aEntr[nX][7])   // 11 - COD_ITEM
	aAdd (aReg5240[nPos5240], aEntr[nX][8])   // 12 - QUAN
	aAdd (aReg5240[nPos5240], aEntr[nX][9])   // 13 - CUSTO
	aAdd (aReg5240[nPos5240], aEntr[nX][10])  // 14 - VL_ICMS 
Next(nX)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui devolucoes no vetor aReg5240ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nY:=1 to len(aDevol)
	aAdd(aReg5240, {})
	nPos5240 := Len(aReg5240)
	aAdd (aReg5240[nPos5240], nPos5230)	       // 01 - Posicao de relacionamento com o registro 5230
	aAdd (aReg5240[nPos5240], "5240")	       // 02 - REG
	aAdd (aReg5240[nPos5240], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5240[nPos5240], aDevol[nY][1])  // 04 - DT_MOV
	aAdd (aReg5240[nPos5240], "")	           // 05 - HIST
	aAdd (aReg5240[nPos5240], aDevol[nY][11]) // 06 - TIPO_DOC_INT
	aAdd (aReg5240[nPos5240], aDevol[nY][3])  // 07 - SER_INT
	aAdd (aReg5240[nPos5240], aDevol[nY][2])  // 08 - NUM_DOC
	aAdd (aReg5240[nPos5240], aDevol[nY][13]) // 09 - COD_LANC
	aAdd (aReg5240[nPos5240], aDevol[nY][6])  // 10 - IND	
	aAdd (aReg5240[nPos5240], aDevol[nY][7])  // 11 - COD_ITEM
	aAdd (aReg5240[nPos5240], aDevol[nY][8])  // 12 - QUAN
	aAdd (aReg5240[nPos5240], aDevol[nY][9])  // 13 - CUSTO
	aAdd (aReg5240[nPos5240], aDevol[nY][10]) // 14 - VL_ICMS
Next(nY)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui saidas no vetor aReg5240	  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nZ:=1 to len(aSaid)
	aAdd(aReg5240, {})
	nPos5240 := Len(aReg5240)
	aAdd (aReg5240[nPos5240], nPos5230)	      // 01 - Posicao de relacionamento com o registro 5230
	aAdd (aReg5240[nPos5240], "5240")	      // 02 - REG
	aAdd (aReg5240[nPos5240], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5240[nPos5240], aSaid[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5240[nPos5240], "")	          // 05 - HIST
	aAdd (aReg5240[nPos5240], aSaid[nZ][11]) // 06 - TIPO_DOC_INT
	aAdd (aReg5240[nPos5240], aSaid[nZ][3])  // 07 - SER_INT
	aAdd (aReg5240[nPos5240], aSaid[nZ][2])  // 08 - NUM_DOC
	aAdd (aReg5240[nPos5240], aSaid[nZ][13]) // 09 - COD_LANC 
	aAdd (aReg5240[nPos5240], aSaid[nZ][6])  // 10 - IND 
	aAdd (aReg5240[nPos5240], aSaid[nZ][7])  // 11 - COD_ITEM
	aAdd (aReg5240[nPos5240], aSaid[nZ][8])  // 12 - QUAN
	aAdd (aReg5240[nPos5240], aSaid[nZ][9])  // 13 - CUSTO
	aAdd (aReg5240[nPos5240], aSaid[nZ][10]) // 14 - VL_ICMS
Next(nZ)                  
Return (lRet)          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5260   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura da ficha 2G                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5260(cAlias, aReg5260, cCodPro, cArm, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
Local   aSldIni :=	{}
Local   aSldFim :=	{}
Local	lRet   	:=	.T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcEst - Retorna o saldo em quantidade e o custo do produto ณ
//ณinformado na data informada.                                 ณ
//ณ                                                             ณ
//ณParametros:                                                  ณ
//ณParam1 - Produto                                             ณ
//ณParam2 - Armazem                                             ณ
//ณParam3 - Data                                                ณ
//ณ                                                             ณ
//ณRetorno:                                                     ณ
//ณRet1 - Saldo em quantidade                                   ณ
//ณRet2 - Custo moeda 1                                         ณ
//ณRet3 - Custo moeda 2                                         ณ
//ณRet4 - Custo moeda 3                                         ณ
//ณRet5 - Custo moeda 4                                         ณ
//ณRet6 - Custo moeda 5                                         ณ
//ณRet7 - Quantidade segunda unidade de medida                  ณ
//ณ                                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSldIni := CalcEst(cCodPro, cArm, dDtSdIni)
aSldFim := CalcEst(cCodPro, cArm, dDataAte)

aAdd(aReg5260, {})
nPos5260 := Len (aReg5260)
aAdd (aReg5260[nPos5260], "5260")		//01 - REG
aAdd (aReg5260[nPos5260], cProd)		//02 - COD_ITEM
aAdd (aReg5260[nPos5260], nCustoIni)	//03 - CUS_INI
aAdd (aReg5260[nPos5260], nSaldoIni)	//04 - ICMS_INI
aAdd (aReg5260[nPos5260], nCustoFIm)	//05 - CUS_FIM
aAdd (aReg5260[nPos5260], nSaldoFim)	//06 - ICMS_FIM 
Return (lRet)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5265A5275บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMovimentacao de itens (ficha 2G)                              บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ3 - varios por arquivo                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5265A5275(cAlias, aReg5265, aReg5270, aReg5275, cCodPro, dDataDe, dDataAte, nPos5260, cProd, aReg5260, cNumseq, cChvSD3)
Local   nX      :=	0
Local	nY		:=	0
Local	nZ		:=	0
Local   nIcms   :=  0             
Local   nCusto  :=  0
Local   nQtde   :=  0
Local   lRet   	:=	.T.
Local 	aEntr   :=	{}
Local	aDevol  :=	{}
Local	aSaid   :=	{}

Default cNumseq := ""
Default cChvSD3 := ""
                                                                     
If AllTrim(cChvSD3) <> ""
    DbSelectArea(cAliasSD3)
    (cAliasSD3)->(DbGoTop ())
    If (cAliasSD3)->(DbSeek(xFilial(cAliasSD3)+cNumseq+cChvSD3+cCodPro))
		aAdd(aReg5265, {})
		nPos5265 := Len(aReg5265)
		aAdd (aReg5265[nPos5265], nPos5260)	                // 01 - Posicao de relacionamento com o registro 5260
		aAdd (aReg5265[nPos5265], "5265")	                // 02 - REG
		aAdd (aReg5265[nPos5265], cProd)	                // 03 - COD_INS
		aAdd (aReg5265[nPos5265], (cAliasSD3)->D3_QUANT)   // 04 - QUANT_INS
		aAdd (aReg5265[nPos5265], 0)                     	// 05 - CUST_UNIT
		aAdd (aReg5265[nPos5265], 0)                       // 06 - ICMS_UNIT

		aAdd(aReg5270, {})
		nPos5270 := Len(aReg5270)
		aAdd (aReg5270[nPos5270], nPos5265)	                // 01 - Posicao de relacionamento com o registro 5265
		aAdd (aReg5270[nPos5270], "5270")	                // 02 - REG
		aAdd (aReg5270[nPos5270], cProd)	                // 03 - COD_INS
		aAdd (aReg5270[nPos5270], (cAliasSD3)->D3_QUANT)   // 04 - QUANT_INS
		aAdd (aReg5270[nPos5270], 0)                     	// 05 - CUST_UNIT
		aAdd (aReg5270[nPos5270], 0)                       // 06 - ICMS_UNIT
		aAdd (aReg5270[nPos5270], (cAliasSD3)->D3_PERDA)   // 07 - PERD_NORM
		aAdd (aReg5270[nPos5270], 0)                       // 08 - GANHO_NORM
		nCusto := (cAliasSD3)->D3_CUSTO1
		nQtde  := (cAliasSD3)->D3_QUANT                     
		nIcms  := 0
    EndIf
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de entrada do produto e periodo  ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEntr := BuscEntr(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de devolucao do produto e periodo ณ
//ณinformados no parametro                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDevol:= BuscDevl(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de saida do produto e periodo    ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSaid := BuscSaid(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui entradas no vetor aReg5275ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:=1 to len(aEntr)
	aAdd(aReg5275, {})
	nPos5275 := Len(aReg5275)
	aAdd (aReg5275[nPos5275], nPos5260)	       // 01 - Posicao de relacionamento com o registro 5260
	aAdd (aReg5275[nPos5275], "5275")	       // 02 - REG
	aAdd (aReg5275[nPos5275], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5275[nPos5275], aEntr[nX][1])   // 04 - DT_MOV
	aAdd (aReg5275[nPos5275], "")	           // 05 - HIST
	aAdd (aReg5275[nPos5275], aEntr[nX][4])   // 06 - CFOP	
	aAdd (aReg5275[nPos5275], aEntr[nX][11])  // 07 - TIPO_DOC
	aAdd (aReg5275[nPos5275], aEntr[nX][3])   // 08 - SER
	aAdd (aReg5275[nPos5275], aEntr[nX][2])   // 09 - NUM_DOC
	aAdd (aReg5275[nPos5275], aEntr[nx][5])   // 10 - COD_PART					
	aAdd (aReg5275[nPos5275], aEntr[nx][13] ) // 11 - COD_LANC				
	aAdd (aReg5275[nPos5275], aEntr[nX][6])   // 12 - IND
	aAdd (aReg5275[nPos5275], aEntr[nX][7])   // 13 - COD_ITEM
	aAdd (aReg5275[nPos5275], aEntr[nX][8])   // 14 - QUAN
	aAdd (aReg5275[nPos5275], aEntr[nX][9])   // 15 - CUST_ITEM
	aAdd (aReg5275[nPos5275], aEntr[nX][10])  // 16 - VL_ICMS
Next(nX)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui devolucoes no vetor aReg5275ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nY:=1 to len(aDevol)
	aAdd(aReg5275, {})
	nPos5275 := Len(aReg5275)
	aAdd (aReg5275[nPos5275], nPos5260)	       // 01 - Posicao de relacionamento com o registro 5260
	aAdd (aReg5275[nPos5275], "5275")	       // 02 - REG
	aAdd (aReg5275[nPos5275], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5275[nPos5275], aDevol[nY][1])  // 04 - DT_MOV
	aAdd (aReg5275[nPos5275], "")	           // 05 - HIST
	aAdd (aReg5275[nPos5275], aDevol[nY][4])  // 06 - CFOP
	aAdd (aReg5275[nPos5275], aDevol[nY][11]) // 07 - TIPO_DOC
	aAdd (aReg5275[nPos5275], aDevol[nY][3])  // 08 - SER
	aAdd (aReg5275[nPos5275], aDevol[nY][2])  // 09 - NUM_DOC
	aAdd (aReg5275[nPos5275], aDevol[nY][5])  // 10 - COD_PART	
	aAdd (aReg5275[nPos5275], aDevol[nY][13]) // 11 - COD_LANC
	aAdd (aReg5275[nPos5275], aDevol[nY][6])  // 12 - IND
	aAdd (aReg5275[nPos5275], aDevol[nY][7])  // 13 - COD_ITEM
	aAdd (aReg5275[nPos5275], aDevol[nY][8])  // 14 - QUAN
	aAdd (aReg5275[nPos5275], aDevol[nY][9])  // 15 - CUST_ITEM
	aAdd (aReg5275[nPos5275], aDevol[nY][10]) // 16 - VL_ICMS
Next(nY)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui saidas no vetor aReg5185	  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nZ:=1 to len(aSaid)
	aAdd(aReg5275, {})
	nPos5275 := Len(aReg5275)
	aAdd (aReg5275[nPos5275], nPos5260)	      // 01 - Posicao de relacionamento com o registro 5260
	aAdd (aReg5275[nPos5275], "5275")	      // 02 - REG
	aAdd (aReg5275[nPos5275], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5275[nPos5275], aSaid[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5275[nPos5275], "")	          // 05 - HIST
	aAdd (aReg5275[nPos5275], aSaid[nZ][4])  // 06 - CFOP	
	aAdd (aReg5275[nPos5275], aSaid[nZ][11]) // 07 - TIPO_DOC
	aAdd (aReg5275[nPos5275], aSaid[nZ][3])  // 08 - SER
	aAdd (aReg5275[nPos5275], aSaid[nZ][2])  // 09 - NUM_DOC
	aAdd (aReg5275[nPos5275], aSaid[nZ][5])  // 10 - COD_PART	
	aAdd (aReg5275[nPos5275], aSaid[nZ][13]) // 11 - COD_LANC
	aAdd (aReg5275[nPos5275], aSaid[nZ][6])  // 12 - IND
	aAdd (aReg5275[nPos5275], aSaid[nZ][7])  // 13 - COD_ITEM
	aAdd (aReg5275[nPos5275], aSaid[nZ][8])  // 14 - QUAN
	aAdd (aReg5275[nPos5275], aSaid[nZ][9])  // 15 - CUST_ITEM
	aAdd (aReg5275[nPos5275], aSaid[nZ][10]) // 16 - VL_ICMS
    nIcms := nIcms + aSaid[nZ][10]
Next(nZ)                          
If nQtde <> 0 .And. nPos5270 <> 0
    aReg5265[nPos5265][5] := nIcms/nQtde              
    aReg5265[nPos5265][6] := nCusto/nQtde           
    aReg5270[nPos5270][5] := nIcms/nQtde              
    aReg5270[nPos5270][6] := nCusto/nQtde           
EndIf
Return (lRet)          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5310   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura da ficha 3A                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5310(cAlias, aReg5310, cCodPro, cArm, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
Local   aSldIni :=	{}
Local   aSldFim :=	{}
Local	lRet   	:=	.T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcEst - Retorna o saldo em quantidade e o custo do produto ณ
//ณinformado na data informada.                                 ณ
//ณ                                                             ณ
//ณParametros:                                                  ณ
//ณParam1 - Produto                                             |
//ณParam2 - Armazem                                             ณ
//ณParam3 - Data                                                ณ
//ณ                                                             ณ
//ณRetorno:                                                     ณ
//ณRet1 - Saldo em quantidade                                   ณ
//ณRet2 - Custo moeda 1                                         ณ
//ณRet3 - Custo moeda 2                                         ณ
//ณRet4 - Custo moeda 3                                         ณ
//ณRet5 - Custo moeda 4                                         ณ
//ณRet6 - Custo moeda 5                                         ณ
//ณRet7 - Quantidade segunda unidade de medida                  ณ
//ณ                                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSldIni := CalcEst(cCodPro, cArm, dDtSdIni)
aSldFim := CalcEst(cCodPro, cArm, dDataAte)

aAdd(aReg5310, {})
nPos5310 := Len(aReg5310)
aAdd (aReg5310[nPos5310], "5310")	    //01 - REG
aAdd (aReg5310[nPos5310], cProd)	    //02 - COD_ITEM
aAdd (aReg5310[nPos5310], aSldIni[1])  //03 - QUANT_INI
aAdd (aReg5310[nPos5310], nCustoIni)   //04 - CUS_INI
aAdd (aReg5310[nPos5310], nSaldoIni)   //05 - ICMS_INI
aAdd (aReg5310[nPos5310], aSldFim[1])  //06 - QUANT_FIM   
aAdd (aReg5310[nPos5310], nCustoFim)   //07 - CUS_FIM
aAdd (aReg5310[nPos5310], nSaldoFim)    //08 - ICMS_FIM 
Return (lRet)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5315   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMovimentacao de itens (ficha 3A)                            บฑฑ
ฑฑบ          ณDevolucao de saida                                          บฑฑ
ฑฑบ          ณOperacoes geradoras de credito acumulado                    บฑฑ
ฑฑบ          ณOperacoes geradora apuradas nas ficha 6A ou 6B              บฑฑ
ฑฑบ          ณOperacoes geradora apuradas nas ficha 6C ou 6D              บฑฑ
ฑฑบ          ณDados da exportacao indireta comprovada                     บฑฑ
ฑฑบ          ณOperacoes nao geradoras de credito acumulado                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ3 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5315A5350(cAlias, aReg5315, aReg5320, aReg5325, aReg5330, aReg5335, aReg5340, aReg5350, cCodPro, dDataDe, dDataAte, nPos5310, cProd, aWizard, aReg5310)
Local   cAuxLeg     := ""
Local   nPos5315    :=	0
Local	nPos5320    :=	0  
Local	nPos5325    :=	0
Local	nPos5330    :=	0
Local	nPos5335    :=	0
Local   nPos5340    :=  0
Local	nPos5350    :=	0
Local   nX          :=	0
Local	nY	        :=	0
Local   nW          :=  0
Local	nZ	        :=	0
Local   nI          :=	0
Local   lRet   	    :=	.T.
Local 	aEntr       :=	{}
Local	aDevol      :=	{}
Local	aSaid       :=	{}
Local   aDevSda     :=	{}

DEFAULT aReg5315    :=	{} 
DEFAULT aReg5320    :=	{}
DEFAULT aReg5325    :=	{}
DEFAULT aReg5330    :=	{}
DEFAULT aReg5335    :=	{}    
DEFAULT aReg5340    :=	{}
DEFAULT aReg5350    :=	{}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de entrada do produto e periodo  ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEntr := BuscEntr(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de devolucao de compra do produto ณ
//ณe periodo informados no parametro                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDevol:= BuscDevl(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de saida do produto e periodo    ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSaid := BuscSaid(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui entradas(compras) no vetor aReg5315ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:=1 to len(aEntr)
    aAdd(aReg5315, {})
    nPos5315 := Len(aReg5315)
    aAdd (aReg5315[nPos5315], nPos5310)	      // 01 - Posicao de relacionamento com o registro 5310
    aAdd (aReg5315[nPos5315], "5315")	      // 02 - REG
	aAdd (aReg5315[nPos5315], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5315[nPos5315], aEntr[nX][1])  // 04 - DT_MOV
	aAdd (aReg5315[nPos5315], "")	          // 05 - HIST
	aAdd (aReg5315[nPos5315], aEntr[nX][11]) // 06 - TIPO_DOC
	aAdd (aReg5315[nPos5315], aEntr[nX][3])  // 07 - SER
	aAdd (aReg5315[nPos5315], aEntr[nX][2])  // 08 - NUM_DOC
	aAdd (aReg5315[nPos5315], aEntr[nX][4])  // 09 - CFOP
	aAdd (aReg5315[nPos5315], aEntr[nX][5])  // 10 - COD_PART
	aAdd (aReg5315[nPos5315], aEntr[nX][13]) // 11 - COD_LANC
	aAdd (aReg5315[nPos5315], aEntr[nX][6])  // 12 - IND
	aAdd (aReg5315[nPos5315], aEntr[nX][8])  // 13 - QUAN
	aAdd (aReg5315[nPos5315], aEntr[nX][9])  // 14 - CUST_MERC
	aAdd (aReg5315[nPos5315], aEntr[nX][10]) // 15 - VL_ICMS
	aAdd (aReg5315[nPos5315], 0)	          // 16 - PERC_CRDOUT
	aAdd (aReg5315[nPos5315], 0)	          // 17 - VALOR_CRDOUT
	aAdd (aReg5315[nPos5315], 0)	          // 18 - VALOR_DESP
Next(nX)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui devolucoes de compras no vetor aReg5315ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nY:=1 to len(aDevol)
	aAdd(aReg5315, {})
	nPos5315 := Len(aReg5315)
	aAdd (aReg5315[nPos5315], nPos5310)	       // 01 - Posicao de relacionamento com o registro 5310
	aAdd (aReg5315[nPos5315], "5315")	       // 02 - REG
	aAdd (aReg5315[nPos5315], cSeqLanc)              // 03 - NUM_LANC
	aAdd (aReg5315[nPos5315], aDevol[nY][1])  // 04 - DT_MOV
	aAdd (aReg5315[nPos5315], "")	           // 05 - HIST
	aAdd (aReg5315[nPos5315], aDevol[nY][11]) // 06 - TIPO_DOC
	aAdd (aReg5315[nPos5315], aDevol[nY][3])  // 07 - SER
	aAdd (aReg5315[nPos5315], aDevol[nY][2])  // 08 - NUM_DOC
	aAdd (aReg5315[nPos5315], aDevol[nY][4])  // 09 - CFOP
	aAdd (aReg5315[nPos5315], aDevol[nY][5])  // 10 - COD_PART
	aAdd (aReg5315[nPos5315], aDevol[nY][13]) // 11 - COD_LANC
	aAdd (aReg5315[nPos5315], aDevol[nY][6])  // 12 - IND
	aAdd (aReg5315[nPos5315], aDevol[nY][8])  // 13 - QUAN
	aAdd (aReg5315[nPos5315], aDevol[nY][9])  // 14 - CUST_MERC
	aAdd (aReg5315[nPos5315], aDevol[nY][10]) // 15 - VL_ICMS
	aAdd (aReg5315[nPos5315], 0)	           // 16 - PERC_CRDOUT
	aAdd (aReg5315[nPos5315], 0)	           // 17 - VALOR_CRDOUT
	aAdd (aReg5315[nPos5315], 0)	           // 18 - VALOR_DESP
Next(nY)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui saidas(vendas) no vetor aReg5315    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nZ:=1 to len(aSaid)
	aAdd(aReg5315, {})
	nPos5315 := Len(aReg5315)
	aAdd (aReg5315[nPos5315], nPos5310)	      // 01 - Posicao de relacionamento com o registro 5310
	aAdd (aReg5315[nPos5315], "5315")	      // 02 - REG
	aAdd (aReg5315[nPos5315], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5315[nPos5315], aSaid[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5315[nPos5315], "")	          // 05 - HIST
	aAdd (aReg5315[nPos5315], aSaid[nZ][11]) // 06 - TIPO_DOC
	aAdd (aReg5315[nPos5315], aSaid[nZ][3])  // 07 - SER
	aAdd (aReg5315[nPos5315], aSaid[nZ][2])  // 08 - NUM_DOC
	aAdd (aReg5315[nPos5315], aSaid[nZ][4])  // 09 - CFOP
	aAdd (aReg5315[nPos5315], aSaid[nZ][5])  // 10 - COD_PART
	aAdd (aReg5315[nPos5315], aSaid[nZ][13]) // 11 - COD_LANC
	aAdd (aReg5315[nPos5315], aSaid[nZ][6])  // 12 - IND
	aAdd (aReg5315[nPos5315], aSaid[nZ][8])  // 13 - QUAN
	aAdd (aReg5315[nPos5315], aSaid[nZ][9])  // 14 - CUST_MERC
	aAdd (aReg5315[nPos5315], aSaid[nZ][10]) // 15 - VL_ICMS
	aAdd (aReg5315[nPos5315], 0)              // 16 - PERC_CRDOUT
	aAdd (aReg5315[nPos5315], 0)	          // 17 - VALOR_CRDOUT
	aAdd (aReg5315[nPos5315], 0)	          // 18 - VALOR_DESP
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBusca notas fiscais de devolucao de venda da NF origi ณ
	//ณnal e periodo informados no parametro                 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aDevSda:= {}
	aDevSda:= BcDevlSda(dDataDe, dDataAte, aSaid[nZ][2], aSaid[nZ][3], cAlias)
	
	//Verifica se existe devolucao
	If len(aDevSda)>0
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera registro 5320 - Devolucoes de saida				ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nI:=1 to len(aDevSda)
			If aScan (aReg5320, {|aX| aX[6]==aDevSda[nI][3] .and. aX[5]==aDevSda[nI][4]}) == 0
				aAdd(aReg5320, {})
				nPos5320 := Len(aReg5320)
				aAdd (aReg5320[nPos5320], nPos5315)					// 01 - Posicao de relacionamento com o registro 5315
				aAdd (aReg5320[nPos5320], "5320")	                // 02 - REG
				aAdd (aReg5320[nPos5320], aDevSda[nI][1])          // 03 - DT_SAI
				aAdd (aReg5320[nPos5320], Right(aDevSda[nI][2],2)) // 04 - TIP_DOC
				aAdd (aReg5320[nPos5320], aDevSda[nI][4])          // 05 - SER
				aAdd (aReg5320[nPos5320], aDevSda[nI][3])          // 06 - NUM_DOC
			EndIf
		Next(nI)
	EndIf
    If aSaid[nZ][13] $ "317771/327771/337771/317772/327772/337772/317773/327773/337773/317774/327774/337774/317775/327775/337775"
        If Alltrim(aSaid[nZ][19])<>""
            cAuxLeg := aSaid[nZ][19]
        Else    
            cAuxLeg := SubStr (aWizard[2][1], 1, 4)
        EndIf                                           
        If cAuxLeg $ aWizard[2][1]
	 		nW := aScan(aReg5325,{|x| x[3] == cAuxLeg})
			If nW == 0 
		        aAdd(aReg5325, {})
	    	    nPos5325 := Len(aReg5325)
        	    aAdd (aReg5325[nPos5325], nPos5315)	        		      // 01 - Posicao de relacionamento com o registro 5315
			    aAdd (aReg5325[nPos5325], "5325")	                      // 02 - REG
	   		    aAdd (aReg5325[nPos5325], cAuxLeg)                       // 03 - COD_LEGAL
			    aAdd (aReg5325[nPos5325], aSaid[nZ][16]) 		          // 04 - VALOR_OP_ITEM
			    aAdd (aReg5325[nPos5325], aSaid[nZ][10])    	 	      // 05 - ICMS_GERA_ITEM
		    Else                     
		        nPos5325 := nW		
		        aReg5325[nPos5325,4] += aSaid[nZ][16]                    // 04 - VALOR_OP_ITEM
		        aReg5325[nPos5325,5] += aSaid[nZ][10]		              // 05 - ICMS_GERA_ITEM
		    EndIf
 
		    If aSaid[nZ][15]=="1" .And. aSaid[nZ][14] == 0
	    	    nW := aScan(aReg5330,{|x| x[1] == nPos5325})
	    	    If nW == 0
	    	        aAdd(aReg5330, {})
	                nPos5330 := Len(aReg5330)
	                aAdd (aReg5330[nPos5330], nPos5325)		           // 01 - Posicao de relacionamento com o registro 5325
                    aAdd (aReg5330[nPos5330], "5330")	               // 02 - REG
	                aAdd (aReg5330[nPos5330], aSaid[nZ][17])          // 03 - VALOR_BC_ITEM
	                aAdd (aReg5330[nPos5330], aSaid[nZ][18])          // 04 - ALIQ_ITEM
                    aAdd (aReg5330[nPos5330], aSaid[nZ][10])          // 05 - ICMS_DEB_ITEM
	            Else
			        nPos5330 := nW		
			        aReg5330[nPos5330,3] += aSaid[nZ][17]                    // 04 - VALOR_OP_ITEM
			        aReg5330[nPos5330,5] += aSaid[nZ][10]		              // 05 - ICMS_GERA_ITEM
	            EndIf
	        ElseIf aReg5315[nPos5315][14] > 0
    	        aAdd(aReg5335, {})
                nPos5335 := Len(aReg5335)
                aAdd (aReg5335[nPos5335], nPos5325)		           // 01 - Posicao de relacionamento com o registro 5325
                aAdd (aReg5335[nPos5335], "5335")	               // 02 - REG
	            aAdd (aReg5335[nPos5335], "")                     // 03 - NUM_DECL_EXP
	            aAdd (aReg5335[nPos5335], "1")                    // 04 - COMP_OPER
                aAdd (aReg5335[nPos5335], 0)                      // 05 - SERV_COMUN
	        Endif    
	    EndIf	
	ElseIf aReg5315[nPos5315][11]$ "317776/327776/337776"        
        aAdd(aReg5350, {})
        nPos5350 := Len (aReg5350)
        aAdd (aReg5350[nPos5350], nPos5315)	               // 01 - Posicao de relacionamento com o registro 5315
        aAdd (aReg5350[nPos5350], "5350")	               // 02 - REG
        aAdd (aReg5350[nPos5350], aSaid[nZ][16])          // 03 - VALOR_OP_ITEM
        aAdd (aReg5350[nPos5350], aSaid[nZ][17])          // 04 - VALOR_BC_ITEM
        aAdd (aReg5350[nPos5350], aSaid[nZ][18])          // 05 - ALIQ_ITEM
        aAdd (aReg5350[nPos5350], aSaid[nZ][10])          // 06 - ICMS_DEB_ITEM
        aAdd (aReg5350[nPos5350], 0)                       // 07 - ICMS_OPER_ITEM
        aAdd (aReg5350[nPos5350], 0)                       // 08 - ICMS_OPER_ITEM_CRED
    EndIf
Next(nZ)
Return (lRet)        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5360   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura da ficha 3B                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5360(cAlias, aReg5360, cCodPro, cArm, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
Local   aSldIni :=	{}
Local   aSldFim :=	{}
Local	lRet   	:=	.T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcEst - Retorna o saldo em quantidade e o custo do produto ณ
//ณinformado na data informada.                                 ณ
//ณ                                                             ณ
//ณParametros:                                                  ณ
//ณParam1 - Produto                                             ณ
//ณParam2 - Armazem                                             ณ
//ณParam3 - Data                                                ณ
//ณ                                                             ณ
//ณRetorno:                                                     ณ
//ณRet1 - Saldo em quantidade                                   ณ
//ณRet2 - Custo moeda 1                                         ณ
//ณRet3 - Custo moeda 2                                         ณ
//ณRet4 - Custo moeda 3                                         ณ
//ณRet5 - Custo moeda 4                                         ณ
//ณRet6 - Custo moeda 5                                         ณ
//ณRet7 - Quantidade segunda unidade de medida                  ณ
//ณ                                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSldIni := CalcEst(cCodPro, cArm, dDtSdIni)
aSldFim := CalcEst(cCodPro, cArm, dDataAte)

aAdd(aReg5360, {})
nPos5360 := Len (aReg5360)
aAdd (aReg5360[nPos5360], "5360") 	    //01 - REG
aAdd (aReg5360[nPos5360], cProd)	    //02 - COD_ITEM
aAdd (aReg5360[nPos5360], aSldIni[1])  //03 - QUANT_INI
aAdd (aReg5360[nPos5360], nCustoIni)   //04 - CUS_INI
aAdd (aReg5360[nPos5360], nSaldoIni)   //05 - ICMS_INI
aAdd (aReg5360[nPos5360], aSldFim[1])  //06 - QUANT_FIM   
aAdd (aReg5360[nPos5360], nCustoFim)   //07 - CUS_FIM
aAdd (aReg5360[nPos5360], nSaldoFim)   //08 - ICMS_FIM
Return (lRet)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5365A5400บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMovimentacao de itens (ficha 3B)                              บฑฑ
ฑฑบ          ณDevolucao de saida                                            บฑฑ
ฑฑบ          ณOperacoes geradoras de credito acumulado                      บฑฑ
ฑฑบ          ณOperacoes geradora apuradas nas ficha 6A ou 6B                บฑฑ
ฑฑบ          ณOperacoes geradora apuradas nas ficha 6C ou 6D                บฑฑ
ฑฑบ          ณDados da exportacao indireta comprovada                       บฑฑ
ฑฑบ          ณOperacoes nao geradoras de credito acumulado                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ3 - varios por arquivo                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5365A5400(cAlias, aReg5365, aReg5370, aReg5375, aReg5380, aReg5385, aReg5390, aReg5400, cCodPro, dDataDe, dDataAte, nPos5360, cProd, aWizard, aReg5360)
Local   cAuxLeg     := ""
Local   nPos5365:=	0
Local	nPos5370:=	0
Local	nPos5375:=	0
Local   nPos5380:=	0
Local	nPos5385:=	0
Local	nPos5390:=	0
Local	nPos5400:=	0
Local   nX      :=	0
Local	nY	    :=	0
Local   nW      :=  0
Local	nZ	    :=	0
Local   nI      :=	0
Local   lRet   	:=	.T.
Local 	aEntr   :=	{}
Local	aDevol  :=	{}
Local	aSaid   :=	{}
Local 	aDevSda	:= 	{}


DEFAULT aReg5365 :=	{}
DEFAULT aReg5370 :=	{} 
DEFAULT aReg5375 :=	{}
DEFAULT aReg5380 :=	{}
DEFAULT aReg5385 :=	{}
DEFAULT aReg5390 :=	{}    
DEFAULT aReg5400 :=	{}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de entrada do produto e periodo  ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEntr := BuscEntr(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de devolucao de compra do produto ณ
//ณe periodo informados no parametro                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDevol:= BuscDevl(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de saida do produto e periodo    ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSaid := BuscSaid(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui entradas(compras) no vetor aReg5365ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:=1 to len(aEntr)
    aAdd(aReg5365, {})
    nPos5365 := Len(aReg5365)
    aAdd (aReg5365[nPos5365], nPos5360)	      // 01 - Posicao de relacionamento com o registro 5360
    aAdd (aReg5365[nPos5365], "5365")	      // 02 - REG
	aAdd (aReg5365[nPos5365], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5365[nPos5365], aEntr[nX][1])  // 04 - DT_MOV
	aAdd (aReg5365[nPos5365], "")	          // 05 - HIST
	aAdd (aReg5365[nPos5365], aEntr[nX][11]) // 06 - TIPO_DOC
	aAdd (aReg5365[nPos5365], aEntr[nX][3])  // 07 - SER
	aAdd (aReg5365[nPos5365], aEntr[nX][2])  // 08 - NUM_DOC
	aAdd (aReg5365[nPos5365], aEntr[nX][4])  // 09 - CFOP 
	aAdd (aReg5365[nPos5365], "")            // 10 - NUM_DI 	
	aAdd (aReg5365[nPos5365], aEntr[nX][5])  // 11 - COD_PART
	aAdd (aReg5365[nPos5365], aEntr[nX][13]) // 12 - COD_LANC
	aAdd (aReg5365[nPos5365], aEntr[nX][6])  // 13 - IND
	aAdd (aReg5365[nPos5365], aEntr[nX][8])  // 14 - QUAN
	aAdd (aReg5365[nPos5365], aEntr[nX][9])  // 15 - CUST_MERC
	aAdd (aReg5365[nPos5365], aEntr[nX][10]) // 16 - VL_ICMS
	aAdd (aReg5365[nPos5365], 0)	          // 17 - PERC_CRDOUT
	aAdd (aReg5365[nPos5365], 0)	          // 18 - VALOR_CRDOUT
	aAdd (aReg5365[nPos5365], 0)	          // 19 - VALOR_DESP        
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGera registro 5370 - IPI e outros tributos na entrada ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If aEntr[nX][12] > 0	
		aAdd(aReg5370, {})
		nPos5370 := Len(aReg5370)
		aAdd (aReg5370[nPos5370], nPos5365)	         // 01 - Posicao de relacionamento com o registro 5365
		aAdd (aReg5370[nPos5370], "5370")	         // 02 - REG                                   
		aAdd (aReg5370[nPos5370], aEntr[nX][12])    // 03 - VAL_IPI
		aAdd (aReg5370[nPos5370], 0)                // 04 - VAL_TRIB
	EndIf					

Next(nX)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui devolucoes de compras no vetor aReg5365ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nY:=1 to len(aDevol)
	aAdd(aReg5365, {})
	nPos5365 := Len(aReg5365)
	aAdd (aReg5365[nPos5365], nPos5360)	       // 01 - Posicao de relacionamento com o registro 5360
	aAdd (aReg5365[nPos5365], "5365")	       // 02 - REG
	aAdd (aReg5365[nPos5365], cSeqLanc)	           // 03 - NUM_LANC
	aAdd (aReg5365[nPos5365], aDevol[nY][1])  // 04 - DT_MOV
	aAdd (aReg5365[nPos5365], "")	           // 05 - HIST
	aAdd (aReg5365[nPos5365], aDevol[nY][11]) // 06 - TIPO_DOC
	aAdd (aReg5365[nPos5365], aDevol[nY][3])  // 07 - SER
	aAdd (aReg5365[nPos5365], aDevol[nY][2])  // 08 - NUM_DOC
	aAdd (aReg5365[nPos5365], aDevol[nY][4])  // 09 - CFOP
	aAdd (aReg5365[nPos5365], "")             // 10 - NUM_DI 		
	aAdd (aReg5365[nPos5365], aDevol[nY][5])  // 11 - COD_PART
	aAdd (aReg5365[nPos5365], aDevol[nY][13]) // 12 - COD_LANC
	aAdd (aReg5365[nPos5365], aDevol[nY][6])  // 13 - IND
	aAdd (aReg5365[nPos5365], aDevol[nY][8])  // 14 - QUAN
	aAdd (aReg5365[nPos5365], aDevol[nY][9])  // 15 - CUST_MERC
	aAdd (aReg5365[nPos5365], aDevol[nY][10]) // 16 - VL_ICMS
	aAdd (aReg5365[nPos5365], 0)	           // 17 - PERC_CRDOUT
	aAdd (aReg5365[nPos5365], 0)	           // 18 - VALOR_CRDOUT
	aAdd (aReg5365[nPos5365], 0)	           // 19 - VALOR_DESP
Next(nY)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui saidas(vendas) no vetor aReg5315    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nZ:=1 to len(aSaid)
	aAdd(aReg5365, {})
	nPos5365 := Len(aReg5365)
	aAdd (aReg5365[nPos5365], nPos5360)	      // 01 - Posicao de relacionamento com o registro 5360
	aAdd (aReg5365[nPos5365], "5365")	      // 02 - REG
	aAdd (aReg5365[nPos5365], cSeqLanc)             // 03 - NUM_LANC
	aAdd (aReg5365[nPos5365], aSaid[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5365[nPos5365], "")	          // 05 - HIST
	aAdd (aReg5365[nPos5365], aSaid[nZ][11]) // 06 - TIPO_DOC
	aAdd (aReg5365[nPos5365], aSaid[nZ][3])  // 07 - SER
	aAdd (aReg5365[nPos5365], aSaid[nZ][2])  // 08 - NUM_DOC
	aAdd (aReg5365[nPos5365], aSaid[nZ][4])  // 09 - CFOP
	aAdd (aReg5365[nPos5365], "")             // 10 - NUM_DI 		
	aAdd (aReg5365[nPos5365], aSaid[nZ][5])  // 11 - COD_PART
	aAdd (aReg5365[nPos5365], aSaid[nZ][13]) // 12 - COD_LANC
	aAdd (aReg5365[nPos5365], aSaid[nZ][6])  // 13 - IND
	aAdd (aReg5365[nPos5365], aSaid[nZ][8])  // 14 - QUAN
	aAdd (aReg5365[nPos5365], aSaid[nZ][9])  // 15 - CUST_MERC
	aAdd (aReg5365[nPos5365], aSaid[nZ][10]) // 16 - VL_ICMS
	aAdd (aReg5365[nPos5365], 0)              // 17 - PERC_CRDOUT
	aAdd (aReg5365[nPos5365], 0)	          // 18 - VALOR_CRDOUT
	aAdd (aReg5365[nPos5365], 0)	          // 19 - VALOR_DESP

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGera registro 5370 - IPI e outros tributos na entrada ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If aSaid[nZ][12] > 0	
		aAdd(aReg5370, {})
		nPos5370 := Len(aReg5370)
		aAdd (aReg5370[nPos5370], nPos5365)	         // 01 - Posicao de relacionamento com o registro 5365
		aAdd (aReg5370[nPos5370], "5370")	         // 02 - REG                                   
		aAdd (aReg5370[nPos5370], aSaid[nX][12])    // 03 - VAL_IPI
		aAdd (aReg5370[nPos5370], 0)                // 04 - VAL_TRIB
	EndIf					

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBusca notas fiscais de devolucao de venda da NF origi ณ
	//ณnal e periodo informados no parametro                 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aDevSda:= {}
	aDevSda:= BcDevlSda(dDataDe, dDataAte, aSaid[nZ][2], aSaid[nZ][3], cAlias)
	
	//Verifica se existe devolucao
	If len(aDevSda)>0
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera registro 5375 - Devolucoes de saida				ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nI:=1 to len(aDevSda)
			If ( nPos5375 := aScan (aReg5375, {|aX| aX[6]==aDevSda[nI][3] .and. aX[5]==aDevSda[nI][4]}) ) == 0
				aAdd(aReg5375, {})
				nPos5375 := Len(aReg5375)
				aAdd (aReg5375[nPos5375], nPos5365)					// 01 - Posicao de relacionamento com o registro 5365
				aAdd (aReg5375[nPos5375], "5375")	                // 02 - REG
				aAdd (aReg5375[nPos5375], aDevSda[nI][1])          // 03 - DT_SAI
				aAdd (aReg5375[nPos5375], Right(aDevSda[nI][2],2)) // 04 - TIP_DOC
				aAdd (aReg5375[nPos5375], aDevSda[nI][4])          // 05 - SER
				aAdd (aReg5375[nPos5375], aDevSda[nI][3])          // 06 - NUM_DOC
			Else
				aReg5375[nPos5375][1] := nPos5365 // Controle para que o registro 5375 seja gerado ap๓s o ultimo item (5365). 	
			EndIf
		Next(nI)
	EndIf
    If aSaid[nZ][13]$ "317771/327771/337771/317772/327772/337772/317773/327773/337773/317774/327774/337774/317775/327775/337775"
        If Alltrim(aSaid[nZ][19])<>""
            cAuxLeg := aSaid[nZ][19]
        Else    
            cAuxLeg := SubStr (aWizard[2][1], 1, 4)
        EndIf                                           
        If cAuxLeg $ aWizard[2][1]
 		    nW := aScan(aReg5380,{|x| x[3] == cAuxLeg})
		    If nW == 0 
	            aAdd(aReg5380, {})
    	        nPos5380 := Len(aReg5380)
         	    aAdd (aReg5380[nPos5380], nPos5365)	        		      // 01 - Posicao de relacionamento com o registro 5315
			    aAdd (aReg5380[nPos5380], "5380")	                      // 02 - REG
		   	    aAdd (aReg5380[nPos5380], cAuxLeg)                       // 03 - COD_LEGAL
			    aAdd (aReg5380[nPos5380], aSaid[nZ][16]) 		          // 04 - VALOR_OP_ITEM
			    aAdd (aReg5380[nPos5380], aSaid[nZ][10])    	 	      // 05 - ICMS_GERA_ITEM
		    Else            
		        nPos5380 := nW
		        aReg5380[nPos5380,4] += aSaid[nZ][16]                          // 04 - VALOR_OP_ITEM
		        aReg5380[nPos5380,5] += aSaid[nZ][10]		                  // 05 - ICMS_GERA_ITEM
		    EndIf
        
		    If aSaid[nZ][15] == "1" .And. aSaid[nZ][14] == 0  
 		        nW := aScan(aReg5385,{|x| x[1] == nPos5380})
		        If nW == 0 
   	    	        aAdd(aReg5385, {})
	                nPos5385 := Len(aReg5385)
	                aAdd (aReg5385[nPos5385], nPos5380)		           // 01 - Posicao de relacionamento com o registro 5380
                    aAdd (aReg5385[nPos5385], "5385")	               // 02 - REG
	                aAdd (aReg5385[nPos5385], aSaid[nZ][17])          // 03 - VALOR_BC_ITEM
	                aAdd (aReg5385[nPos5385], aSaid[nZ][18])          // 04 - ALIQ_ITEM
                    aAdd (aReg5385[nPos5385], aSaid[nZ][10])          // 05 - ICMS_DEB_ITEM
	            Else
			        nPos5385 := nW
			        aReg5385[nPos5385,3] += aSaid[nZ][17]                          // 04 - VALOR_OP_ITEM
			        aReg5385[nPos5385,5] += aSaid[nZ][10]		                  // 05 - ICMS_GERA_ITEM
	            EndIf
	        ElseIf aSaid[nZ][14] > 0
	    	    aAdd(aReg5390, {})
	            nPos5390 := Len(aReg5390)
	            aAdd (aReg5390[nPos5390], nPos5380)		           // 01 - Posicao de relacionamento com o registro 5380
                aAdd (aReg5390[nPos5390], "5390")	               // 02 - REG
	            aAdd (aReg5390[nPos5390], "")                     // 03 - NUM_DECL_EXP
	            aAdd (aReg5390[nPos5390], "1")                    // 04 - COMP_OPER
                aAdd (aReg5390[nPos5390], 0)                      // 05 - SERV_COMUN
	        Endif
	    EndIf        
	ElseIf aSaid[nZ][13]$ "317776/327776/337776"        
        aAdd(aReg5400, {})
        nPos5400 := Len (aReg5400)
        aAdd (aReg5400[nPos5400], nPos5365)	               // 01 - Posicao de relacionamento com o registro 5365
        aAdd (aReg5400[nPos5400], "5400")	               // 02 - REG
        aAdd (aReg5400[nPos5400], aSaid[nZ][16])          // 03 - VALOR_OP_ITEM
        aAdd (aReg5400[nPos5400], aSaid[nZ][17])          // 04 - VALOR_BC_ITEM
        aAdd (aReg5400[nPos5400], aSaid[nZ][18])          // 05 - ALIQ_ITEM
        aAdd (aReg5400[nPos5400], aSaid[nZ][10])          // 06 - ICMS_DEB_ITEM
        aAdd (aReg5400[nPos5400], 0)                       // 07 - ICMS_OPER_ITEM
        aAdd (aReg5400[nPos5400], 0)                       // 08 - ICMS_OPER_ITEM_CRED
    EndIf
Next(nZ)
Return (lRet)        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5410   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAbertura da ficha 3C                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5410(cAlias, aReg5410, cCodPro, cArm, dDataDe, dDataAte, nSaldoIni, nSaldoFim, nCustoIni, nCustoFim, cProd)
Local   aSldIni :=	{}
Local   aSldFim :=	{}
Local	lRet   	:=	.T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcEst - Retorna o saldo em quantidade e o custo do produto ณ
//ณinformado na data informada.                                 ณ
//ณ                                                             ณ
//ณParametros:                                                  ณ
//ณParam1 - Produto                                             ณ
//ณParam2 - Armazem                                             ณ
//ณParam3 - Data                                                ณ
//ณ                                                             ณ
//ณRetorno:                                                     ณ
//ณRet1 - Saldo em quantidade                                   ณ
//ณRet2 - Custo moeda 1                                         ณ
//ณRet3 - Custo moeda 2                                         ณ
//ณRet4 - Custo moeda 3                                         ณ
//ณRet5 - Custo moeda 4                                         ณ
//ณRet6 - Custo moeda 5                                         ณ
//ณRet7 - Quantidade segunda unidade de medida                  ณ
//ณ                                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSldIni := CalcEst(cCodPro, cArm, dDtSdIni)
aSldFim := CalcEst(cCodPro, cArm, dDataAte)

aAdd(aReg5410, {})
nPos5410 := Len (aReg5410)
aAdd (aReg5410[nPos5410], "5410") 	    //01 - REG
aAdd (aReg5410[nPos5410], cProd)	    //02 - COD_ITEM
aAdd (aReg5410[nPos5410], aSldIni[1])  //03 - QUANT_INI
aAdd (aReg5410[nPos5410], nCustoIni)   //04 - CUS_INI
aAdd (aReg5410[nPos5410], nSaldoIni)   //05 - ICMS_INI
aAdd (aReg5410[nPos5410], aSldFim[1])  //06 - QUANT_FIM   
aAdd (aReg5410[nPos5410], nCustoFim)   //07 - CUS_FIM
aAdd (aReg5410[nPos5410], nSaldoFim)   //08 - ICMS_FIM
Return (lRet)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg5415A5440บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMovimentacao de itens (ficha 3C)                              บฑฑ
ฑฑบ          ณDevolucao de saida                                            บฑฑ
ฑฑบ          ณOperacoes geradoras de credito acumulado                      บฑฑ
ฑฑบ          ณOperacoes geradora apuradas nas ficha 6A ou 6B                บฑฑ
ฑฑบ          ณOperacoes geradora apuradas nas ficha 6C ou 6D                บฑฑ
ฑฑบ          ณDados da exportacao indireta comprovada                       บฑฑ
ฑฑบ          ณOperacoes nao geradoras de credito acumulado                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ3 - varios por arquivo                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg5415A5440(cAlias, aReg5415, aReg5420, aReg5425, aReg5430, aReg5435, aReg5440, cCodPro, dDataDe, dDataAte, nPos5410, cProd, aWizard, aReg5410)
Local   cAuxLeg     := ""
Local   nPos5415:=	0
Local	nPos5420:=	0
Local	nPos5425:=	0
Local   nPos5430:=	0
Local	nPos5435:=	0
Local	nPos5440:=	0
Local   nX      :=	0
Local	nY	    :=	0    
Local   nW      :=  0
Local	nZ	    :=	0
Local   nI      :=	0
Local   lRet   	:=	.T.
Local 	aEntr   :=	{}
Local	aDevol  :=	{}
Local	aSaid   :=	{}
Local 	aDevSda	:= 	{}

DEFAULT aReg5415 :=	{} 
DEFAULT aReg5420 :=	{}
DEFAULT aReg5425 :=	{}
DEFAULT aReg5430 :=	{}
DEFAULT aReg5435 :=	{}    
DEFAULT aReg5440 :=	{}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de entrada do produto e periodo  ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEntr := BuscEntr(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de devolucao de compra do produto ณ
//ณe periodo informados no parametro                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDevol:= BuscDevl(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca notas fiscais de saida do produto e periodo    ณ
//ณinformados no parametro                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSaid := BuscSaid(cCodPro, dDataDe, dDataAte, cProd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui entradas(compras) no vetor aReg5415ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:=1 to len(aEntr)
    aAdd(aReg5415, {})
    nPos5415 := Len(aReg5415)
    aAdd (aReg5415[nPos5415], nPos5410)	      // 01 - Posicao de relacionamento com o registro 5410
    aAdd (aReg5415[nPos5415], "5415")	      // 02 - REG
	aAdd (aReg5415[nPos5415], cSeqLanc)	          // 03 - NUM_LANC
	aAdd (aReg5415[nPos5415], aEntr[nX][1])  // 04 - DT_MOV
	aAdd (aReg5415[nPos5415], "")	          // 05 - HIST
	aAdd (aReg5415[nPos5415], aEntr[nX][11]) // 06 - TIPO_DOC
	aAdd (aReg5415[nPos5415], aEntr[nX][3])  // 07 - SER
	aAdd (aReg5415[nPos5415], aEntr[nX][2])  // 08 - NUM_DOC
	aAdd (aReg5415[nPos5415], aEntr[nX][4])  // 09 - CFOP 
	aAdd (aReg5415[nPos5415], aEntr[nX][5])  // 10 - COD_PART
	aAdd (aReg5415[nPos5415], aEntr[nX][13]) // 11 - COD_LANC
	aAdd (aReg5415[nPos5415], aEntr[nX][6])  // 12 - IND
	aAdd (aReg5415[nPos5415], aEntr[nX][8])  // 13 - QUAN
	aAdd (aReg5415[nPos5415], aEntr[nX][9])  // 14 - CUST_MERC
	aAdd (aReg5415[nPos5415], aEntr[nX][10]) // 15 - VL_ICMS
	aAdd (aReg5415[nPos5415], 0)	          // 16 - PERC_CRDOUT
	aAdd (aReg5415[nPos5415], 0)	          // 17 - VALOR_CRDOUT
	aAdd (aReg5415[nPos5415], 0)	          // 18 - VALOR_DESP
Next(nX)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui devolucoes de compras no vetor aReg5415ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nY:=1 to len(aDevol)
	aAdd(aReg5415, {})
	nPos5415 := Len(aReg5415)
	aAdd (aReg5415[nPos5415], nPos5410)	       // 01 - Posicao de relacionamento com o registro 5410
	aAdd (aReg5415[nPos5415], "5415")	       // 02 - REG
	aAdd (aReg5415[nPos5415], cSeqLanc)	           // 03 - NUM_LANC
	aAdd (aReg5415[nPos5415], aDevol[nY][1])  // 04 - DT_MOV
	aAdd (aReg5415[nPos5415], "")	           // 05 - HIST
	aAdd (aReg5415[nPos5415], aDevol[nY][11]) // 06 - TIPO_DOC
	aAdd (aReg5415[nPos5415], aDevol[nY][3])  // 07 - SER
	aAdd (aReg5415[nPos5415], aDevol[nY][2])  // 08 - NUM_DOC
	aAdd (aReg5415[nPos5415], aDevol[nY][4])  // 09 - CFOP
	aAdd (aReg5415[nPos5415], aDevol[nY][5])  // 10 - COD_PART
	aAdd (aReg5415[nPos5415], aDevol[nY][13]) // 11 - COD_LANC
	aAdd (aReg5415[nPos5415], aDevol[nY][6])  // 12 - IND
	aAdd (aReg5415[nPos5415], aDevol[nY][8])  // 13 - QUAN
	aAdd (aReg5415[nPos5415], aDevol[nY][9])  // 14 - CUST_MERC
	aAdd (aReg5415[nPos5415], aDevol[nY][10]) // 15 - VL_ICMS
	aAdd (aReg5415[nPos5415], 0)	           // 16 - PERC_CRDOUT
	aAdd (aReg5415[nPos5415], 0)	           // 17 - VALOR_CRDOUT
	aAdd (aReg5415[nPos5415], 0)	           // 18 - VALOR_DESP
Next(nY)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclui saidas(vendas) no vetor aReg5415    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nZ:=1 to len(aSaid)
	aAdd(aReg5415, {})
	nPos5415 := Len(aReg5415)
	aAdd (aReg5415[nPos5415], nPos5410)	      // 01 - Posicao de relacionamento com o registro 5410
	aAdd (aReg5415[nPos5415], "5415")	      // 02 - REG
	aAdd (aReg5415[nPos5415], cSeqLanc)	          // 03 - NUM_LANC
	aAdd (aReg5415[nPos5415], aSaid[nZ][1])  // 04 - DT_MOV
	aAdd (aReg5415[nPos5415], "")	          // 05 - HIST
	aAdd (aReg5415[nPos5415], aSaid[nZ][11]) // 06 - TIPO_DOC
	aAdd (aReg5415[nPos5415], aSaid[nZ][3])  // 07 - SER
	aAdd (aReg5415[nPos5415], aSaid[nZ][2])  // 08 - NUM_DOC
	aAdd (aReg5415[nPos5415], aSaid[nZ][4])  // 09 - CFOP
	aAdd (aReg5415[nPos5415], aSaid[nZ][5])  // 10 - COD_PART
	aAdd (aReg5415[nPos5415], aSaid[nZ][13]) // 11 - COD_LANC
	aAdd (aReg5415[nPos5415], aSaid[nZ][6])  // 12 - IND
	aAdd (aReg5415[nPos5415], aSaid[nZ][8])  // 13 - QUAN
	aAdd (aReg5415[nPos5415], aSaid[nZ][9])  // 14 - CUST_MERC
	aAdd (aReg5415[nPos5415], aSaid[nZ][10]) // 15 - VL_ICMS
	aAdd (aReg5415[nPos5415], 0)              // 16 - PERC_CRDOUT
	aAdd (aReg5415[nPos5415], 0)	          // 17 - VALOR_CRDOUT
	aAdd (aReg5415[nPos5415], 0)	          // 18 - VALOR_DESP

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBusca notas fiscais de devolucao de venda da NF origi ณ
	//ณnal e periodo informados no parametro                 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aDevSda:= {}
	aDevSda:= BcDevlSda(dDataDe, dDataAte, aSaid[nZ][2], aSaid[nZ][3], cAlias)
	
	//Verifica se existe devolucao
	If len(aDevSda)>0
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera registro 5420 - Devolucoes de saida				ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nI:=1 to len(aDevSda)
			If aScan (aReg5420, {|aX| aX[6]==aDevSda[nI][3] .and. aX[5]==aDevSda[nI][4]}) == 0
				aAdd(aReg5420, {})
				nPos5420 := Len(aReg5420)
				aAdd (aReg5420[nPos5420], nPos5415)					// 01 - Posicao de relacionamento com o registro 5415
				aAdd (aReg5420[nPos5420], "5420")	                // 02 - REG
				aAdd (aReg5420[nPos5420], aDevSda[nI][1])          // 03 - DT_SAI
				aAdd (aReg5420[nPos5420], Right(aDevSda[nI][2],2)) // 04 - TIP_DOC
				aAdd (aReg5420[nPos5420], aDevSda[nI][4])          // 05 - SER
				aAdd (aReg5420[nPos5420], aDevSda[nI][3])          // 06 - NUM_DOC
			EndIf
		Next(nI)
	EndIf
    If aSaid[nZ][13]$ "317771/327771/337771/317772/327772/337772/317773/327773/337773/317774/327774/337774/317775/327775/337775"
        If Alltrim(aSaid[nZ][19])<>""
            cAuxLeg := aSaid[nZ][19]
        Else    
            cAuxLeg := SubStr (aWizard[2][1], 1, 4)
        EndIf                                           
        If cAuxLeg $ aWizard[2][1]
 		    nW := aScan(aReg5425,{|x| x[3] == cAuxLeg})
		    If nW == 0 
	            aAdd(aReg5425, {})
    	        nPos5425 := Len(aReg5425)
        	    aAdd (aReg5425[nPos5425], nPos5415)	        		      // 01 - Posicao de relacionamento com o registro 5315
			    aAdd (aReg5425[nPos5425], "5425")	                      // 02 - REG
	   		    aAdd (aReg5425[nPos5425], cAuxLeg)                       // 03 - COD_LEGAL
			    aAdd (aReg5425[nPos5425], aSaid[nZ][16]) 		          // 04 - VALOR_OP_ITEM
			    aAdd (aReg5425[nPos5425], aSaid[nZ][10])    	 	      // 05 - ICMS_GERA_ITEM
		    Else
		        nPos5425 := nW
		        aReg5425[nPos5425,4] += aSaid[nZ][16]                    // 04 - VALOR_OP_ITEM
		        aReg5425[nPos5425,5] += aSaid[nZ][10]		              // 05 - ICMS_GERA_ITEM
		    EndIf
        
		    If aSaid[nZ][15]=="1" .And. aSaid[nZ][14] == 0
    		    nW := aScan(aReg5430,{|x| x[1] == nPos5425})
     		    If nW == 0	    	
	    	        aAdd(aReg5430, {})
	                nPos5430 := Len(aReg5430)
	                aAdd (aReg5430[nPos5430], nPos5425)		           // 01 - Posicao de relacionamento com o registro 5425
                    aAdd (aReg5430[nPos5430], "5430")	               // 02 - REG
	                aAdd (aReg5430[nPos5430], aSaid[nZ][17])          // 03 - VALOR_BC_ITEM
	                aAdd (aReg5430[nPos5430], aSaid[nZ][18])          // 04 - ALIQ_ITEM
                    aAdd (aReg5430[nPos5430], aSaid[nZ][10])          // 05 - ICMS_DEB_ITEM
	            Else
    		        nPos5430 := nW
	    	        aReg5430[nPos5430,4] += aSaid[nZ][17]                    // 04 - VALOR_OP_ITEM
		            aReg5430[nPos5430,5] += aSaid[nZ][10]		              // 05 - ICMS_GERA_ITEM
	            EndIf
	        ElseIf aSaid[nZ][14] > 0
	    	    aAdd(aReg5435, {})
	            nPos5435 := Len(aReg5435)
	            aAdd (aReg5435[nPos5435], nPos5425)		           // 01 - Posicao de relacionamento com o registro 5425
                aAdd (aReg5435[nPos5435], "5390")	               // 02 - REG
	            aAdd (aReg5435[nPos5435], "")                     // 03 - NUM_DECL_EXP
	            aAdd (aReg5435[nPos5435], "1")                    // 04 - COMP_OPER
                aAdd (aReg5435[nPos5435], 0)                      // 05 - SERV_COMUN
	        Endif
	    EndIf        
	ElseIf aSaid[nZ][13]$ "317776/327776/337776"        
        aAdd(aReg5440, {})
        nPos5440 := Len (aReg5440)
        aAdd (aReg5440[nPos5440], nPos5415)	               //Posicao de relacionamento com o registro 5415
        aAdd (aReg5440[nPos5440], "5440")	               // 01 - REG
        aAdd (aReg5440[nPos5440], aSaid[nZ][16])          // 02 - VALOR_OP_ITEM
        aAdd (aReg5440[nPos5440], aSaid[nZ][17])          // 03 - VALOR_BC_ITEM
        aAdd (aReg5440[nPos5440], aSaid[nZ][18])          // 04 - ALIQ_ITEM
        aAdd (aReg5440[nPos5440], aSaid[nZ][10])          // 05 - ICMS_DEB_ITEM
        aAdd (aReg5440[nPos5440], 0)                       // 06 - ICMS_OPER_ITEM
        aAdd (aReg5440[nPos5440], 0)                       // 07 - ICMS_OPER_ITEM_CRED
    EndIf
Next(nZ)
Return (lRet)        
       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg9900   บAutor  ณJuliana Taveira     บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGeracao e gravacao do registro 9900                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/                                                                           
Static Function Reg9900 (cAlias, aReg9900)
Local	lRet	:=	.T.
GrRegTrb(cAlias,,aReg9900,)
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg9999   บAutor  ณJuliana Taveira     บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEncerramneto do arquivo digital 			            	  บฑฑ
ฑฑบ          ณGeracao e gravacao do registro                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ0 - um por arquivo                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg9999 (cAlias)
Local	lRet	:=	.T.
Local	nPos	:=	0
Local	aReg	:= {}

aAdd(aReg, {})
nPos	:=	Len (aReg)
nTotLin := (cAlias)->(RecCount()) + 1
aAdd (aReg[nPos], "9999")					//01 - REG
aAdd (aReg[nPos], Alltrim(STR(nTotLin)))	//02 - QTD_LIN
GrRegTrb (cAlias,,aReg,)
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMontWiz   บAutor  ณJuliana Taveira     บ Data ณ  01/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta o Wizard da rotina.                                  บฑฑ
ฑฑบ          ณ Retorna .T. se finalizado com sucesso                      บฑฑ
ฑฑบ          ณ Retorna .F. se foi cancelado                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function MontWiz(cNomWiz)
Local	aTxtApre	:=	{}
Local	aPaineis	:=	{}
Local	aItens1		:=	{}
Local	aItens2		:=	{}
Local	cTitObj1	:=	""
Local	cTitObj2	:=	""
Local	lRet		:=	.T.
Local   nTamFilial  := 4
Local   nCampo	    := 240

//ฺฤฤฤฤฤฤฤฤฟ
//ณPainel 0ณ
//ภฤฤฤฤฤฤฤฤู
aAdd (aTxtApre, "Parโmetros necessแrios.")
aAdd (aTxtApre, "")
aAdd (aTxtApre, "Preencha corretamente as informa็๕es solicitadas.")
aAdd (aTxtApre, "Informa็๕es necessแrias para a gera็ใo do meio-magn้tico CAT83.")

//ฺฤฤฤฤฤฤฤฤฟ
//ณPainel 1ณ
//ภฤฤฤฤฤฤฤฤู
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informa็๕es solicitadas.")
aAdd (aPaineis[nPos], "Parโmetros para Gera็ใo")
aAdd (aPaineis[nPos], {})
//
cTitObj1	:=	"Ano/M๊s de refer๊ncia (AAAAMM)";					cTitObj2	:=	"Versใo Leiaute"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1,cTitObj2,,,,,,})
//
cTitObj1	:=	Replicate ("X", 6);									cTitObj2	:=	Replicate ("X", 2)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,6});					aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,2})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"C๓digo da Finalidade do Arquivo";					cTitObj2	:=	"Livro"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
//
aItens1	:=	{};														cTitObj2	:=	Replicate ("X", 1)
aAdd (aItens1, "00-Rem regular de arquivo")
aAdd (aItens1, "01-Rem atend ao manual do sist apuracao")
aAdd (aItens1, "02-Rem requerido por intimacao especifica")
aAdd (aItens1, "03-Rem subst arq remetido anteriormente")
aAdd (aItens1, "04-Rem arq formado conforme o item 2.6.11.")

//
aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,});						aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,1})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"Diret๓rio do Arquivo Destino";						cTitObj2	:=	"Nome do Arquivo Destino"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
//
cTitObj1	:=	Replicate ("X", 50);								cTitObj2	:=	Replicate ("X", 20)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});					aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,20})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"Op็ใo Crd. Outorgado";								cTitObj2	:=	"IE Gerador Crd. Acum. por Intima็ใo Especํfica"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
//
aItens1	:=	{};                                                    	cTitObj2	:=	Replicate ("X", 12)
aAdd (aItens1, "0-Nao optante do credito outorgado")
aAdd (aItens1, "2-Optante do credito outorgado")
//
aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,});						aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,12})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"Filial de"; 										cTitObj2	:=	"Filial at้"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});								aAdd (aPaineis[nPos][3], {0,"",,,,,,});
				

// Seta o tamanho do parametro da filial na SXG
DbSelectArea("SXG")
DbSetOrder(1)
If SXG->(DbSeek("033"))
	nTamFilial  := SXG->XG_SIZE
Endif
//

cTitObj1	:=	Replicate ("X", nTamFilial);									cTitObj2	:=	Replicate ("X", nTamFilial)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,nTamFilial});					aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,nTamFilial})
//

//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
//aAdd (aPaineis[nPos][3], {1,"",,,,,,});							aAdd (aPaineis[nPos][3], {1,"",,,,,,})

//Gestao de Empresas

//aAdd (aPaineis[nPos][3], {0,"",,,,,,});								aAdd (aPaineis[nPos][3], {0,"",,,,,,})

cTitObj1	:=	"Seleciona Filial?"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,})

cTitObj2	:=	"Aglutina CNPJ+IE?"   
aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

aItens1	:=	{} 
aAdd (aItens1, "1-Sim")
aAdd (aItens1, "2-Nใo")
aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,})

aItens2	:=	{}                                                  	
aAdd (aItens2, "1-Sim")
aAdd (aItens2, "2-Nใo")   
aAdd (aPaineis[nPos][3], {3,,,,,aItens2,,})

//ฺฤฤฤฤฤฤฤฤฟ
//ณPainel 2ณ
//ภฤฤฤฤฤฤฤฤู
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Informe o(s) c๓digo(s) de enquadramento legal referentes ao perํodo.")
aAdd (aPaineis[nPos], "Enquadramento Legal")
aAdd (aPaineis[nPos], {})
  
cTitObj1	:=	"C๓digo enquadramento Legal"						
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,})					
//
cTitObj1	:=	Replicate ("X", nCampo)									
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,nCampo})					
 
lRet	:=	xMagWizard (aTxtApre, aPaineis, cNomWiz)
Return (lRet)
                                               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGeraTrb   บAutor  ณJuliana Taveira     บ Data ณ  08/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGeracao da estrutura do TRB                                 บฑฑ
ฑฑบ          ณGeracao da estrutura do TRB utilizado em todo processamento บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณlRet -> .T.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณnTipo  -> 1=Gerar o TRB, 2=Fechar o TRB                     บฑฑ
ฑฑบ          ณcArq   -> Nome fisico do TRB criado                         บฑฑ
ฑฑบ          ณcAlias -> Alias do TRB criado                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/                           
Static Function GeraTrb (nTipo, aArq, cAlias)
Local	lRet	:=	.T.
Local	aCmp	:=	{}
Local	cArq	:=	""
Local	nI		:=	0

If (nTipo==1)
	//ฺฤฤฤฤฤฤฤฤฤฟ
	//ณTRB Geralณ
	//ภฤฤฤฤฤฤฤฤฤู
	cAlias	:=	"TRB"
	aAdd (aCmp, {"TRB_TPREG",	"C", 	004,	   			0})
	aAdd (aCmp, {"TRB_POSPAI",	"C", 	nTamTRBIt*2,		0})
	aAdd (aCmp, {"TRB_POSIC",	"C", 	nTamTRBIt*2,		0})	
	aAdd (aCmp, {"TRB_FLAG",	"C", 	001,				0})
	aAdd (aCmp, {"TRB_CONT",	"C", 	999,				0})
	cArq	:=	CriaTrab (aCmp)
	DbUseArea (.T., __LocalDriver, cArq, cAlias)
	IndRegua (cAlias, cArq, "TRB_TPREG+TRB_POSPAI+TRB_POSIC")	
	aAdd (aArq, {cAlias, cArq})
Else
	For nI := 1 To Len (aArq)
		DbSelectArea (aArq[nI][1])
		(aArq[nI][1])->(DbCloseArea ())
		Ferase (aArq[nI][2]+GetDBExtension ())
		Ferase (aArq[nI][2]+OrdBagExt ())
	Next nI
EndIf
cAlias	:=	"TRB"	//Devo sempre retornar para os casos que nao tiverem TRB proprio.
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGrRegTrb  บAutor  ณJuliana Taveira     บ Data ณ  08/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGravacao do registro no TRB                                 บฑฑ
ฑฑบ          ณGravacao do registro passado como parametro (aReg) no TRB   บฑฑ
ฑฑบ          ณque sera posteiormente lido e gerado o TXT.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณlRet -> .T.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcAlias -> Alias do TRB gerado na funcao principal           บฑฑ
ฑฑบ          ณnRelac -> Codigo de indicacao de relacionamento com outros  บฑฑ
ฑฑบ          ณ registros.                                                 บฑฑ
ฑฑบ          ณaReg -> Registro a ser gravado no TRB.                      บฑฑ
ฑฑบ          ณnItem -> Identificador de itens para um mesmo relacionamentoบฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function GrRegTrb (cAlias, nRelac, aReg, nItem, nFlag)
Local	nX			:=	0
Local	lRet		:=	.T.
Local	cDelimit	:=	"|"
Local	nZ			:=	0
Local	cLinha		:=	""
Local	cReg		:=	""
Local   cRegNmInt   := "" 

Default	nRelac	:= 0
Default	nFlag	:= 0   
Default nItem   := 0
Default nFlag   := 0

cRegNmInt := "501502/501512/506502/506511/508502/508511/510502/511502/516002/516009/517502/517511/518502/518509/519502/521502/521509/524002/524009/527502/527511/531502/531511/536502/536512/541502/541511/"
//contem os registros e os campos (ordem) em que o valor e numero inteiro (nao decimal)
//se a ordem do campo no array for alterada, essa string deve ser atualizada tambem                 
//Exemplo: de acordo com o layout, o registro 5015 e composto da seguinte forma
// 01 - REG
// 02 - NUM_LANC
// 03 - DT_MOV
// 04 - HIST
// 05 - TIPO_DOC
// 06 - SER
// 07 - NUM_DOC
// 08 - CFOP
// 09 - NUM_DI
// 10 - COD_PART
// 11 - COD_LANC				
// 12 - IND
// 13 - COD_ITEM_OUTRA_TAB
// 14 - QUAN
// 15 - CUST_MERC
// 16 - VL_ICMS
//Nesse caso, os campos de ordem 02 (NUM_LANC) e 12 (IND) sao inteiros. Por isso, "501502/501512" foram incluidos
//em cRegNmInt.
//Caso ocorra mudanca no layout em que haja inclusao ou alteracao na ordem deste tipo de campo, deve ser feito
//atualizacao em cRegNmInt  

If nFlag==0
	cFlag	:=	Iif(Valtype(nRelac)=="N",StrZero (nRelac, nTamTRBIt, 0),nRelac)
Else
	cFlag	:=	StrZero (nFlag, nTamTRBIt, 0)
EndIf

For nZ := 1 To Len (aReg)
    cLinha := ""
	//Monto cLinha para gravar no TRB
	For nX := 1 To Len (aReg[nZ])
		If (ValType (aReg[nZ][nX])="A")
			cLinha	+=	RetStr (aReg[nZ][nX][1], aReg[nZ][nX][2])+cDelimit
		Else
		    If Alltrim(aReg[nZ][1])=="0150" .And. nX == 5
		        cLinha	+=aReg[nZ][nX]+cDelimit
		    Else
			    If Alltrim(aReg[nZ][1])+Strzero(nX,2)$cRegNmInt
			        cLinha	+=	RetStr (aReg[nZ][nX],0)+cDelimit
			    Else
			       cLinha	+=	RetStr (aReg[nZ][nX])+cDelimit
		        Endif
		    EndIf
		EndIf
	Next (nX)

	cLinha := AllTrim(Left(cLinha,Len(cLinha)-1))
	cReg   := SubStr(cLinha, 1, 4)

	//Tratamento para nao permitir gerar uma string maior que o tamanho do campo TRB_CONT.
	If Len(cLinha)>Len((cAlias)->TRB_CONT)
		cLinha	:=	AllTrim(Left(cLinha,Len((cAlias)->TRB_CONT)-1))
	EndIf

	//Monto TRB
	RecLock (cAlias, .T.)
	(cAlias)->TRB_TPREG		:=	cReg
	(cAlias)->TRB_POSPAI    := cFlag
	(cAlias)->TRB_POSIC     :=StrZero (nItem, nTamTRBIt, 0)
	(cAlias)->TRB_CONT		:=	cLinha
	MsUnLock ()                  

Next (nZ)
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGrvIndMov บAutor  ณJuliana Taveira     บ Data ณ  13/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava indicador de movimento dos registros de abertura e    บฑฑ
ฑฑบ          ณencerramento do arquivo                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/    
Static Function GrvIndMov (cAlias)
Local	lRet		:=	.T.
Local	nQtd0990	:=	0
Local   nQtd5990    :=	0
Local   nQtd9990    :=	0
Local   nQtd9999    :=	0
Local	aReg9900	:=	{}
Local   nSeqLanc	:= 0
//
DbSelectArea (cAlias)
(cAlias)->(DbSetOrder(1))
(cAlias)->(DbGoTop())
//
Do While !(cAlias)->(Eof ())
	If At( cSeqLanc , (cAlias)->TRB_CONT ) > 0 
		RecLock(cAlias, .F.)
			(cAlias)->TRB_CONT := STRTRAN( (cAlias)->TRB_CONT, cSeqLanc, AllTrim(Str(++nSeqLanc)) )
		MsUnlock()
	End If
	
	If (nPos := aScan (aReg9900, {|aX| aX[2]==(cAlias)->TRB_TPREG}))==0
		aAdd (aReg9900, {"9900",(cAlias)->TRB_TPREG,"1"})
	Else
		aReg9900[nPos][3] := Alltrim(STR( Val( aReg9900[nPos][3] )+1))
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณREGISTROS - 0ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If (Left ((cAlias)->TRB_TPREG, 1)$"0")
		nQtd0990++
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณREGISTROS - 5ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"5")
		nQtd5990++
	EndIf
	
	(cAlias)->(DbSkip ())
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGravacao do indicador de movimento do bloco 0.   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
BlAbEnc ("A", cAlias, "0001", Iif (nQtd0990>0, "0", "1"),)
BlAbEnc ("E", cAlias, "0990",, nQtd0990)
aAdd (aReg9900, {"9900","0001","1"})
aAdd (aReg9900, {"9900","0990","1"})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGravacao do indicador de movimento do bloco 5.   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
BlAbEnc ("A", cAlias, "5001", Iif (nQtd5990>0, "0", "1"),)
BlAbEnc ("E", cAlias, "5990",, nQtd5990)
aAdd (aReg9900, {"9900","5001","1"})
aAdd (aReg9900, {"9900","5990","1"})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณOutros registros que devem ser totalizados       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd (aReg9900, {"9900","9001","1"})
aAdd (aReg9900, {"9900","9990","1"})
aAdd (aReg9900, {"9900","9999","1"})
aAdd (aReg9900, {"9900","9900",STR(len(aReg9900)+1)})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGravacao do bloco 9 (Totalizacao dos registros)  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Reg9900 (cAlias, aReg9900)
nQtd9990 := len(aReg9900) + 1
BlAbEnc ("A", cAlias, "9001", Iif (nQtd9990>0, "0", "1"),)
BlAbEnc ("E", cAlias, "9990",, nQtd9990)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGravacao do registro 9999 (Encerramento do arquivo) ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Reg9999 (cAlias)
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBlAbEnc   บAutor  ณJuliana Taveira     บ Data ณ  13/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao de gravacao do bloco de indicador de movimentos      บฑฑ
ฑฑบ          ณconforme passagem de parametro                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcAbEnt -> Indicador do bloco: (A)Abertura ou (E)Encerramentoบฑฑ
ฑฑบ	         ณcAlias -> Alias do TRB onde sera gravada as informacoes     บฑฑ
ฑฑบ          ณcReg   -> Codigo do registro				                  บฑฑ
ฑฑบ          ณcIndMov-> Indicador de movimento: (0)Sim ou (1)Nao          บฑฑ
ฑฑบ          ณnQtdLin-> Quantidade de linha do registro                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static function BlAbEnc (cAbEnc, cAlias, cReg, cIndMov, nQtdLin)
Local	lRet		:=	.T.
Local	aBlAbEnc	:=	{}

aAdd(aBlAbEnc, {})
nPos	:=	Len (aBlAbEnc)

If ("A"$cAbEnc)
	aAdd (aBlAbEnc[nPos], cReg)
	aAdd (aBlAbEnc[nPos], cIndMov)
Else
	aAdd (aBlAbEnc[nPos], cReg)                    
	// O + 2 para somar o registro de abertura mais o registro de encerramento
	aAdd (aBlAbEnc[nPos], Alltrim(STR(nQtdLin+2)))	
EndIf

GrRegTrb (cAlias,,aBlAbEnc,)
Return (lRet)

/*            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณInfPart   บAutor  ณJuliana Taveira     บ Data ณ  16/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca as informacoes do participante do documento fiscal    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcAlsSA -> Alias da tabela SA1, SA2 ou SA4.                  บฑฑ
ฑฑบ	         ณaReg0150 -> Array para geracao do registro 0150. Quando     บฑฑ
ฑฑบ          ณeste nao for passado, significa que nao deve ser gerado     บฑฑ
ฑฑบ          ณo registro 0150 para este participante                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function InfPart (cAlsSA, aReg0150, cAlias)
Local	aA1A2		:=	{}
Local	cA1A2		:=	SubStr (cAlsSA, 3, 1)
Local	cCodMun		:=	""
Local	cCmpCod		:=	cAlsSA+"->A"+cA1A2+"_COD"
Local	cCmpLoja	:=	cAlsSA+"->A"+cA1A2+"_LOJA"
Local	cCmpNome	:=	cAlsSA+"->A"+cA1A2+"_NOME"
Local	cCmpCgc		:=	cAlsSA+"->A"+cA1A2+"_CGC"
Local	cCmpEst		:=	cAlsSA+"->A"+cA1A2+"_EST"
Local	cCmpInsc	:=	cAlsSA+"->A"+cA1A2+"_INSCR"
Local	cCmpCodM	:=	cAlsSA+"->A"+cA1A2+"_COD_MUN"
Local	cCmpEnd		:=	cAlsSA+"->A"+cA1A2+"_END"
Local	cCmpBairro	:=	cAlsSA+"->A"+cA1A2+"_BAIRRO"
Local	cCmpCdPais	:=	cAlsSA+"->A"+cA1A2+"_CODPAIS"
Local 	cCmpInscM	:= 	cAlsSA+"->A"+cA1A2+"_INSCRM"
Local   cUf         :=  cAlsSA+"->A"+cA1A2+"_EST"
Local   cCep        :=  cAlsSA+"->A"+cA1A2+"_CEP"
Local   cFone       :=  cAlsSA+"->A"+cA1A2+"_TEL"
Local   cTipo       :=  cAlsSA+"->A"+cA1A2+"_TIPO"
Local	nX			:=	0
Local   cAuxCgc     := ""               

If cAlsSA == "SA4"
	aAdd (aA1A2, "SA4"+cFilAnt+SA4->A4_COD)						 											//02	-	COD_PART
	aAdd (aA1A2, SA4->A4_NOME)																				//03	-	NOME
	aAdd (aA1A2, Iif(SA4->(FieldPos("A4_CODPAIS"))>0,AllTrim (SA4->A4_CODPAIS),"01058"))					//04	-	COD_PAIS
	aAdd (aA1A2, "")																		  				//05	-	CNPJ
	aAdd (aA1A2, "")																			 			//06	-	IE
  	aAdd (aA1A2, "")																			  			//08	-	UF
	aAdd (aA1A2, "")																			  			//09	-	CEP
	aAdd (aA1A2, "")																			  			//10	-	END
	aAdd (aA1A2, "")																			  			//11	-	NUM
	aAdd (aA1A2, "")																			  			//12	-	COMPL
	aAdd (aA1A2, "")																			  			//13	-	BAIRRO
	aAdd (aA1A2, "")																			  			//14	-	COD_MUN
	aAdd (aA1A2, "")																			  			//15	-	FONE
	//
	If "1058" $ aA1A2[3]
		aA1A2[04] := ConvType(VldIE(SA4->A4_CGC,,.F.))									   		 			//05	-	CNPJ
		aA1A2[05] := ConvType(VldIE(SA4->A4_INSEST))											  			//06	-	IE
		aA1A2[06] := Alltrim(SA4->A4_EST)																	//07	-	UF
		aA1A2[07] := Alltrim(SA4->A4_CEP)																	//08	-	CEP
		aA1A2[08] := ConvType(MyGetEnd(SA4->A4_END,cAlsSA)[1])												//09	-	END
		aA1A2[09] := Iif (!Empty(MyGetEnd(SA4->A4_END,cAlsSA)[2]),MyGetEnd(SA4->A4_END,cAlsSA)[3],"SN")	//10	-	NUM
		aA1A2[10] := ConvType(MyGetEnd(SA4->A4_END,cAlsSA)[4])	 											//11	-	COMPL
		aA1A2[11] := Alltrim(SA4->A4_BAIRRO)																//12	-	BAIRRO
		
		If SA4->(FieldPos("A4_COD_MUN")) > 0
			If Upper(SA4->A4_EST) == "EX"
				aA1A2[12]	:=	"9999999"																   	//13	-	COD_MUN
			ElseIf Len(Alltrim(SA4->A4_COD_MUN))<=5
				aA1A2[12]	:=	UfCdIBGE(SA4->A4_EST)+Alltrim(SA4->A4_COD_MUN)				  			//13	-	COD_MUN
			Else
				aA1A2[12]	:=	Alltrim(SA4->A4_COD_MUN)													//13	-	COD_MUN
			EndIf
		EndIf
		aA1A2[13] := ConvType(SA4->A4_TEL)																	//14	-	FONE
		
	Else
		aA1A2[04] := ""																	   		 			//05	-	CNPJ
	EndIf
Else
	aAdd (aA1A2, cAlsSA+cFilAnt+&(cCmpCod)+&(cCmpLoja)) 											  		//02	-	COD_PART
	aAdd (aA1A2, &(cCmpNome))																		  		//03	-	NOME
	aAdd (aA1A2, Iif((cAlsSA)->(FieldPos(SubStr(cCmpCdPais,6)))>0,&(cCmpCdPais),"01058"))					//04	-	COD_PAIS
	If Alltrim(&cTipo)=="X"
    	aAdd (aA1A2, "")	//05	-	CNPJ
    	aAdd (aA1A2, "")	//06	-	IE
    	aAdd (aA1A2, "")	//07	-	UF
    	aAdd (aA1A2, "")	//08	-	CEP
    	aAdd (aA1A2, "")	//09	-	END
    	aAdd (aA1A2, "")	//10	-	NUM
	    aAdd (aA1A2, "")	//11	-	COMPL
	    aAdd (aA1A2, "")	//12	-	BAIRRO
		aAdd (aA1A2, "")	//13	-	COD_MUN	                                                                 			//14	-	FONE
		aAdd (aA1A2, "")    //14	-	FONE		                                                                 			//14	-	FONE
	Else   	
		cAuxCgc := ConvType(VldIE(&(cCmpCgc),,.F.))
		If Len(Alltrim(cAuxCgc))==11
	        cAuxCgc := "   " + cAuxCgc 
		EndIf	
    	aAdd (aA1A2, cAuxCgc)		                													//05	-	CNPJ
    	aAdd (aA1A2, ConvType(VldIE(&(cCmpInsc))))																//06	-	IE
    	aAdd (aA1A2, Alltrim(&cUf))																				//07	-	UF
    	aAdd (aA1A2, Alltrim(&cCep))																			//08	-	CEP
    	aAdd (aA1A2, ConvType(MyGetEnd(&(cCmpEnd),cAlsSA)[1]))													//09	-	END
    	aAdd (aA1A2, Iif (!Empty(MyGetEnd(&(cCmpEnd),cAlsSA)[2]),MyGetEnd(&(cCmpEnd),cAlsSA)[3],"SN"))		//10	-	NUM
	    aAdd (aA1A2, ConvType(MyGetEnd(&(cCmpEnd),cAlsSA)[4])) 												//11	-	COMPL
	    aAdd (aA1A2, ConvType(&(cCmpBairro)))											   						//12	-	BAIRRO
	
		If !("1058"$aA1A2[3])
			aA1A2[04] := ""																	   		 			//05	-	CNPJ
			aAdd (aA1A2, "9999999") 														   					//13	-	COD_MUN
			aAdd (aA1A2, "")		                                                                 			//14	-	FONE
		Else
			//Tratamento para o codigo de municipio, se nao possuir o codigo do estado, tenho de colocar
			If Len(Alltrim(&(cCmpCodM)))<=5
	    		aAdd (aA1A2, UfCdIBGE(&(cCmpEst),.F.)+Alltrim(&(cCmpCodM)))										//13	-	COD_MUN
				//Se possuir, considero como esta, desde que o estado nao seja "EX"
			Else
				aAdd (aA1A2, Iif (Upper(&(cCmpEst)) == "EX","9999999", &(cCmpCodM)))							//13	-	COD_MUN
			EndIf
			aAdd (aA1A2, ConvType(&cFone))																		//14	-	FONE
		EndIf
	EndIf			
EndIf

If ValType(aReg0150) == "A"
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณREGISTRO 0150 - TABELA DE CADASTRO DE PARTICIPANTESณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If (nPos := aScan (aReg0150, {|aX| aX[2]==aA1A2[1]})==0)
		Reg0150 (@aReg0150, aA1A2)
	EndIf
EndIf
Return (aA1A2)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณMyGetEnd  ณ Autor ณ Liber De Esteban             ณ Data ณ 19/03/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Verifica se o participante e do DF, ou se tem um tipo de endereco ณฑฑ
ฑฑณ          ณ que nao se enquadra na regra padrao de preenchimento de endereco  ณฑฑ
ฑฑณ          ณ por exemplo: Enderecos de Area Rural (essa verific็ใo e feita     ณฑฑ
ฑฑณ          ณ atraves do campo ENDNOT).                                         ณฑฑ
ฑฑณ          ณ Caso seja do DF, ou ENDNOT = 'S', somente ira retornar o campo    ณฑฑ
ฑฑณ          ณ Endereco (sem numero ou complemento). Caso contrario ira retornar ณฑฑ
ฑฑณ          ณ o padrao do FisGetEnd                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Obs.     ณ Esta funcao so pode ser usada quando ha um posicionamento de      ณฑฑ
ฑฑณ          ณ registro, pois serแ verificado o ENDNOT do registro corrente      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAFIS                                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function MyGetEnd(cEndereco,cAlias)
Local cCmpEndN	:= SubStr(cAlias,2,2)+"_ENDNOT"
Local cCmpEst	:= SubStr(cAlias,2,2)+"_EST"
Local aRet		:= {"",0,"",""}

//Campo ENDNOT indica que endereco participante mao esta no formato <logradouro>, <numero> <complemento>
//Se tiver com 'S' somente o campo de logradouro sera atualizado (numero sera SN)
If (&(cAlias+"->"+cCmpEst) == "DF") .Or. ((cAlias)->(FieldPos(cCmpEndN)) > 0 .And. &(cAlias+"->"+cCmpEndN) == "1")
	aRet[1] := cEndereco
	aRet[3] := "SN"
Else
	aRet := FisGetEnd(cEndereco)
EndIf
Return aRet
                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGrRegDep  บAutor  ณJuliana Taveira     บ Data ณ  22/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGravo registros dependentes                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณTratamento para cabecalho/itens, onde posso ter varios itensบฑฑ
ฑฑบ          ณpor cabe็alho, neste caso a primeira posicao do registro    บฑฑ
ฑฑบ          ณfilho indica a posicao do registro pai. Procuro por filhos  บฑฑ
ฑฑบ          ณque tenham na primeira posicao a posicao lida do pai.       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GrRegDep (cAlias, aRegPai, aRegFilho, lRegPaiDup, nRegEcf, lCtdtem, nFlag)
Local	lRet	:=	.T.
Local	aReg	:=	{}
Local	nCtd	:=	1
Local	nZ		:=	0
Local	nX		:=	0
Local 	bRblSort:= {|x,y|x[1]<y[1]}
Local 	nTamReg1:= 0

DEFAULT lRegPaiDup 	:= .F.
DEFAULT nRegEcf		:=  0
DEFAULT lCtdtem		:=	.T.
DEFAULT nFlag		:=	0

For nZ := 1 To Len (aRegPai)
	If !lRegPaiDup
		GrRegTrb (cAlias, nZ, {aRegPai[nZ]},0,nFlag)
	Endif
	
	If Len(aRegFilho)>=1  .AND. nCtd <= Len(aRegFilho)
		Do While nCtd<=Len (aRegFilho) .And. (aRegFilho[nCtd][1]==nZ)
			aReg	:=	{}
			For nX := 2 To Len (aRegFilho[nCtd])
				aAdd (aReg, aRegFilho[nCtd][nX])
			Next (nX)
			GrRegTrb (cAlias, nZ, {aReg}, Iif(lCtdtem,nCtd,aRegFilho[nCtd][1]), nFlag) 
			nCtd++
		EndDo
	EndIf	
Next (nZ)
Return (lRet)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFuncoes de tratamento de caracteres especiais copiadas do NFESEFAZ  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function ConvType(xValor,nTam)
Local cNovo := ""

If nTam==Nil
	xValor := AllTrim(xValor)
EndIf

Default nTam := 60
cNovo := AllTrim(EnCodeUtf8(NoAcento(SubStr(xValor,1,nTam))))
Return(cNovo)


Static Function VldIE(cInsc,lContr,lIsent)
Local 		cRet	:=	""
Local 		nI		:=	1
Default 	lContr  :=	.T.
Default		lIsent	:=	.T.

For nI:=1 To Len(cInsc)
	If Isdigit(Subs(cInsc,nI,1)) .Or. IsAlpha(Subs(cInsc,nI,1))
		cRet+=Subs(cInsc,nI,1)
	Endif
Next
cRet := AllTrim(cRet)

If lIsent
	If "ISENT"$Upper(cRet)
		cRet := ""
	EndIf
	If !(lContr) .And. !Empty(cRet)
		cRet := "ISENTA"
	EndIf
EndIf
Return(cRet)

Static Function NoAcento(cString)
Local cChar  := ""
Local nX     := 0 
Local nY     := 0
Local cVogal := "aeiouAEIOU"
Local cAgudo := "แ้ํ๓๚"+"มษอำฺ"
Local cCircu := "โ๊๎๔๛"+"ยสฮิÛ"
Local cTrema := "ไ๋๏๖ü"+"ฤหฯึÜ"
Local cCrase := "เ่์๒๙"+"ภศฬาู" 
Local cTio   := "ใ๕"
Local cCecid := "็ว"

For nX:= 1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
		nY:= At(cChar,cAgudo)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCircu)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cTrema)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCrase)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf		
		nY:= At(cChar,cTio)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("ao",nY,1))
		EndIf		
		nY:= At(cChar,cCecid)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("cC",nY,1))
		EndIf
	Endif
Next                                                                                                                                                      
For nX:=1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	If Asc(cChar) < 32 .Or. Asc(cChar) > 123 .Or. cChar $ '&'
		cString:=StrTran(cString,cChar,".")
	Endif
Next nX
cString := _NoTags(cString)
Return cString

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณOrgTxt    บAutor  ณJuliana Taveira     บ Data ณ  23/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGravacao do TRB em meio magnetico                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcAlias -> Alias do TRB gerado na funcao principal           บฑฑ
ฑฑบ	         ณcFile  -> Nome do arquivo magnetico a ser gerado            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/                  
Static Function OrgTxt (cAlias, cFile)
Local	lRet		:=	.T.
Local	lGravaReg9	:=	.F.
Local	nHandle		:=	-1
Local	cRelac		:=	""
Local	cRelac1		:=	""
Local	cRelac2		:=	""
Local	cChave		:=	"" 
Local   cChave1     := ""
Local   cChave2     := ""
Local   aAreaLoc	:= {}
Local   aArea2		:= {}
                  
If (File (cFile))
	FErase (cFile)
Endif
nHandle	:=	MsFCreate (cFile)

DbSelectArea (cAlias)
(cAlias)->(DbSetOrder (1))
ProcRegua ((cAlias)->(RecCount ()))
(cAlias)->(DbGoTop ())
   
Do While !(cAlias)->(Eof ())
	IncProc(STR0004) // "Gerando arquivo texto"
	
	If (Empty ((cAlias)->TRB_FLAG))
		aAreaLoc :=	(cAlias)->(GetArea ())
		
		If ("0150"$(cAlias)->TRB_TPREG)
			cRelac :=(cAlias)->TRB_POSPAI
			cChave := "0150"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "0151", cRelac)
					(cAlias)->(DbSkip ())
				EndDo
			EndIf
			
		ElseIf ("0200"$(cAlias)->TRB_TPREG)
		    cRelac :=(cAlias)->TRB_POSPAI
			cChave	:=	"0200"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "0205", cRelac)
					(cAlias)->(DbSkip ())
				EndDo
			EndIf   
			
		ElseIf ("5010"$(cAlias)->TRB_TPREG)
			GravaLinha (nHandle, cAlias)
			cRelac :=(cAlias)->TRB_POSPAI
			cChave :="5015"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					aArea2	:=	(cAlias)->(GetArea ())
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "5020", (cAlias)->TRB_POSIC)
					RestArea (aArea2)
					(cAlias)->(DbSkip ())
					cChave	:="5015"+cRelac
				EndDo
			EndIf
		
		ElseIf ("5060"$(cAlias)->TRB_TPREG)
			GravaLinha (nHandle, cAlias)
			cRelac :=(cAlias)->TRB_POSPAI
			cChave :="5065"+cRelac   
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					aArea2	:=	(cAlias)->(GetArea ())
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "5070", (cAlias)->TRB_POSIC)
					RestArea (aArea2)
					(cAlias)->(DbSkip ())
					cChave	:="5065"+cRelac
				EndDo
			EndIf
			
		ElseIf ("5080"$(cAlias)->TRB_TPREG)
			GravaLinha (nHandle, cAlias)
			cRelac :=(cAlias)->TRB_POSPAI
			cChave :="5085"+cRelac  
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					aArea2	:=	(cAlias)->(GetArea ())
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "5090", (cAlias)->TRB_POSIC)
					RestArea (aArea2)
					(cAlias)->(DbSkip ())
					cChave	:="5085"+cRelac
				EndDo
			EndIf  
			
		ElseIf ("5100"$(cAlias)->TRB_TPREG)
			GravaLinha (nHandle, cAlias)
			cRelac := (cAlias)->TRB_POSPAI
			cChave := "5105"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					GravaLinha (nHandle, cAlias)
					(cAlias)->(DbSkip ())
				EndDo
			EndIf  

		ElseIf ("5110"$(cAlias)->TRB_TPREG)
		    GravaLinha (nHandle, cAlias)
			cRelac := (cAlias)->TRB_POSPAI
			cChave := "5115"+cRelac   
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					GravaLinha (nHandle, cAlias)
					(cAlias)->(DbSkip ())
				EndDo
			EndIf          
			
		ElseIf ("5150"$(cAlias)->TRB_TPREG)
			cRelac := (cAlias)->TRB_POSPAI
			cChave := "5150"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					aArea2	:=	(cAlias)->(GetArea ())
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "5155", cRelac, (cAlias)->TRB_POSIC)
					RegPorNf (nHandle, cAlias, "5160", cRelac, (cAlias)->TRB_POSIC)
					RestArea (aArea2)
					(cAlias)->(DbSkip ())
				EndDo
			EndIf
			
		ElseIf ("5165"$(cAlias)->TRB_TPREG)
			cRelac := (cAlias)->TRB_POSPAI
			cChave := "5165"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					aArea2	:=	(cAlias)->(GetArea ())
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "5170", cRelac, (cAlias)->TRB_POSIC)
					RegPorNf (nHandle, cAlias, "5175", cRelac, (cAlias)->TRB_POSIC)
					RestArea (aArea2)
					(cAlias)->(DbSkip ())
				EndDo              
			EndIf

		ElseIf ("5180"$(cAlias)->TRB_TPREG)
			GravaLinha (nHandle, cAlias)
			cRelac := (cAlias)->TRB_POSPAI
			cChave := "5185"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					GravaLinha (nHandle, cAlias)
					(cAlias)->(DbSkip ())
				EndDo
			EndIf                    
			
		ElseIf ("5190"$(cAlias)->TRB_TPREG)
			GravaLinha (nHandle, cAlias)
			cRelac := (cAlias)->TRB_POSPAI
			cChave := "5195"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					GravaLinha (nHandle, cAlias)
					(cAlias)->(DbSkip ())
				EndDo
			EndIf             
			
		ElseIf ("5210"$(cAlias)->TRB_TPREG)
			GravaLinha (nHandle, cAlias)
			cRelac :=(cAlias)->TRB_POSPAI
			cChave	:=	"5215"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					GravaLinha (nHandle, cAlias)
					(cAlias)->(DbSkip ())
				EndDo
			EndIf
			
		ElseIf ("5230"$(cAlias)->TRB_TPREG)
			cRelac :=(cAlias)->TRB_POSPAI
			cChave	:=	"5230"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					aArea2	:=	(cAlias)->(GetArea ())
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "5235", cRelac, (cAlias)->TRB_POSIC)
					RegPorNf (nHandle, cAlias, "5240", cRelac, (cAlias)->TRB_POSIC)
					RestArea (aArea2)
					(cAlias)->(DbSkip ())
				EndDo
			EndIf                    
			
		ElseIf ("5260"$(cAlias)->TRB_TPREG)
			GravaLinha (nHandle, cAlias)			
			cRelac := (cAlias)->TRB_POSPAI
			aArea2 := (cAlias)->(GetArea ())
			cChave := "5265"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					aArea2	:=	(cAlias)->(GetArea ())
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "5270", (cAlias)->TRB_POSIC)
					RestArea (aArea2)
					(cAlias)->(DbSkip ())
					cChave := "5265"+cRelac
				EndDo
				//Retorna ao 5260
				RestArea (aArea2)
				RegPorNf (nHandle, cAlias, "5275", (cAlias)->TRB_POSIC)
			EndIf                    
		
		ElseIf ("5310"$(cAlias)->TRB_TPREG)
 			GravaLinha (nHandle, cAlias)
			cRelac :=(cAlias)->TRB_POSPAI
			cChave	:=	"5315"+cRelac                 
			aArea2	:=	(cAlias)->(GetArea ())
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
	   			    GravaLinha (nHandle, cAlias)      		            
   		            cRelac1	:= (cAlias)->TRB_POSIC      
					RegPorNf (nHandle, cAlias, "5320", (cAlias)->TRB_POSIC)
					aArea2	:= (cAlias)->(GetArea ())
					cChave1	:="5325"+cRelac1
					If ((cAlias)->(DbSeek (cChave1)))
					    Do While !(cAlias)->(Eof ()) .And. cChave1==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
						    GravaLinha (nHandle, cAlias)
						    RegPorNf (nHandle, cAlias, "5330", (cAlias)->TRB_POSIC)
						    RegPorNf (nHandle, cAlias, "5335", (cAlias)->TRB_POSIC)
						    (cAlias)->(DbSkip ())	
					    EndDo                         
					EndIf
				    RestArea (aArea2)					  
					cRelac2  := (cAlias)->TRB_POSPAI
					cChave2	:= "5350"+cRelac2
					If ((cAlias)->(DbSeek (cChave2)))
						Do While !(cAlias)->(Eof ()) .And. cChave2==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
							GravaLinha (nHandle, cAlias)
							(cAlias)->(DbSkip ())	
						EndDo
					EndIf
				    RestArea (aArea2)
					(cAlias)->(DbSkip ())
				EndDo
			EndIf
        ElseIf ("5360"$(cAlias)->TRB_TPREG)
 			
 			GravaLinha (nHandle, cAlias)
			cRelac :=(cAlias)->TRB_POSPAI   //posi็ใo pai do 5360
			
			cChave	:=	"5365"+cRelac                 			              

			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave == (cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					If AT("SA1",(cAlias)->TRB_CONT) = 0 
		   				GravaLinha (nHandle, cAlias)  
		   				cRelac2 := TRB->TRB_POSIC    		            
   						(cAlias)->(DbSkip ())	
   						
						aArea2	:= (cAlias)->(GetArea ())
						cChave1	:="5370"+cRelac2
						If ((cAlias)->(DbSeek (cChave1)))
							Do While !(cAlias)->(Eof ()) .And. cChave1==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
							    RegPorNf (nHandle, cAlias, "5370", (cAlias)->TRB_POSIC)
				   			    GravaLinha (nHandle, cAlias)      		            
							   	(cAlias)->(DbSkip ())	
							EndDo 
						EndIf
						
						RestArea (aArea2)		
						Loop
					Else
						// Grava linha do 5365.
						GravaLinha (nHandle, cAlias)
							
		   				cRelac2 := TRB->TRB_POSIC    		 		   			    
						aArea2	:= (cAlias)->(GetArea ())
						cChave1	:="5375"+cRelac2
						
						If ((cAlias)->(DbSeek (cChave1)))
							Do While !(cAlias)->(Eof ()) .And. cChave1==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
							    RegPorNf (nHandle, cAlias, "5375", (cAlias)->TRB_POSIC)
				   			    GravaLinha (nHandle, cAlias)      		            
							   	(cAlias)->(DbSkip ())	
							EndDo 
						EndIf
						
						RestArea (aArea2)								
						(cAlias)->(DbSkip ())
						
						aArea2	:= (cAlias)->(GetArea ())
						cChave2	:="5400"+cRelac2
						
						If ((cAlias)->(DbSeek (cChave2)))
							Do While !(cAlias)->(Eof ()) .And. cChave2==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
								GravaLinha (nHandle, cAlias)
								(cAlias)->(DbSkip ())	
							EndDo
						EndIf 
						                  
						RestArea (aArea2)											
	
					EndIf
				EndDo
		
				//jแ foi gravado no arquivo obedecendo a hierarquia. 
				If ("5375"$(cAlias)->TRB_TPREG)
					(cAlias)->(DbSkip ())	
					Loop
				EndIf 
      		            
				aArea2	:= (cAlias)->(GetArea ())
				cChave1	:="5380"+cRelac1

				If ((cAlias)->(DbSeek (cChave1)))
				    Do While !(cAlias)->(Eof ()) .And. cChave1==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					    GravaLinha (nHandle, cAlias)
					    RegPorNf (nHandle, cAlias, "5385", (cAlias)->TRB_POSIC)
					    RegPorNf (nHandle, cAlias, "5390", (cAlias)->TRB_POSIC)
					    (cAlias)->(DbSkip ())	
			 	    EndDo                  
				EndIf
				
				RestArea (aArea2)		
				
				//jแ foi gravado no arquivo obedecendo a hierarquia. 
				If ("5400"$(cAlias)->TRB_TPREG)
					(cAlias)->(DbSkip ())	
					Loop
				EndIf 
      		            					
			EndIf

		ElseIf ("5410"$(cAlias)->TRB_TPREG)
			GravaLinha (nHandle, cAlias)
			cRelac :=(cAlias)->TRB_POSPAI
			cChave	:="5415"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					aArea2	:=	(cAlias)->(GetArea ())
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "5420", (cAlias)->TRB_POSIC)
					cChave1	:=	"5425" + (cAlias)->TRB_POSIC
					If ((cAlias)->(DbSeek (cChave1)))
						Do While !(cAlias)->(Eof ()) .And. cChave1==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
							GravaLinha (nHandle, cAlias)
							RegPorNf (nHandle, cAlias, "5430", (cAlias)->TRB_POSIC)
							RegPorNf (nHandle, cAlias, "5435", (cAlias)->TRB_POSIC)
							(cAlias)->(DbSkip ())
						EndDo
					EndIf					
					//Retorna ao 5415
					RestArea (aArea2)
					RegPorNf (nHandle, cAlias, "5440", (cAlias)->TRB_POSIC)
					(cAlias)->(DbSkip ())
					cChave	:="5415"+cRelac
				EndDo
			EndIf           
			
		ElseIf ("5550"$(cAlias)->TRB_TPREG)
			GravaLinha (nHandle, cAlias)
			cRelac :=(cAlias)->TRB_POSPAI
			cChave := "5555"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					GravaLinha (nHandle, cAlias)
					(cAlias)->(DbSkip ())
				EndDo
			EndIf   
			
		ElseIf ("5590"$(cAlias)->TRB_TPREG)
			GravaLinha (nHandle, cAlias)      
			cRelac :=(cAlias)->TRB_POSPAI
			cChave	:=	"5590"+cRelac
			If ((cAlias)->(DbSeek (cChave)))
				Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
					GravaLinha (nHandle, cAlias)
					(cAlias)->(DbSkip ())
				EndDo
			EndIf
		ElseIf ( "9" $ Substr((cAlias)->TRB_TPREG,1,1))
			lGravaReg9 := .T.
		Else
			GravaLinha (nHandle, cAlias)
		EndIf
		RestArea (aAreaLoc)
	EndIf
	(cAlias)->(DbSkip ())
EndDo

If lGravaReg9
	(cAlias)->(DbSeek("9"))
	Do While !(cAlias)->(Eof ()) .And. Substr((cAlias)->TRB_TPREG,1,1) == "9"
		If (Empty ((cAlias)->TRB_FLAG))
			GravaLinha (nHandle, cAlias)
		EndIf
		(cAlias)->(DbSkip ())
	EndDo
EndIf

If (nHandle>=0)
	FClose (nHandle)
Endif
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  |GravaLinhaณ Autor ณLiber De Esteban       ณ Data ณ26.05.2008ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ                                                            ณฑฑ
ฑฑณ          ณ      GRAVACAO DE UM REGISTRO E MARCA COMO GRAVADO          ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณObservacaoณGravo o registro posicionado do TRB e marco ele como ja gra-ณฑฑ
ฑฑณ          ณ vado evitanto duplicidade.                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณNivel HierณNenhum                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณlRet -> .T.                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametros|nHandle -> Handle do arquivo txt aberto.                    ณฑฑ
ฑฑณ          |cAlias -> Alias do TRB criado atraves da funcao principal.  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿/*/
Static Function GravaLinha (nHandle, cAlias)
Local	cConteudo := AllTrim ((cAlias)->TRB_CONT)+Chr (13)+Chr (10)	//+"**"+(cAlias)->TRB_RELAC+"**"

If (cAlias)->TRB_FLAG == "*"
	Return
End

FWrite (nHandle, cConteudo, Len (cConteudo))
RecLock (cAlias, .F.)
(cAlias)->TRB_FLAG	:=	"*"           
MsUnLock ()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  |RegPorNf  ณ Autor ณLiber De Esteban       ณ Data ณ26.05.2008ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ                                                            ณฑฑ
ฑฑณ          ณ   GRAVACAO DE UM REGISTRO RELACIONADO COM SEU SUPERIOR     ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณObservacaoณPosiciono no registro com a chave passada como parametro e  ณฑฑ
ฑฑณ          ณ gero o TXT na funcao Gravalinha                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณNivel HierณNenhum                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณlRet -> .T.                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametros|nHandle -> Handle do arquivo txt aberto.                    ณฑฑ
ฑฑณ          |cAlias -> Alias do TRB criado atraves da funcao principal.  ณฑฑ
ฑฑณ          |cTpReg -> Tipo de registro que compoe a chave de pesquisa.  ณฑฑ
ฑฑณ          |cRelac -> Relacionamento do registro que compoe a chave de  ณฑฑ
ฑฑณ          | pesquisa                                                   ณฑฑ
ฑฑณ          |nItem -> Item por relacionamento.                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿/*/
Static Function RegPorNf (nHandle, cAlias, cTpReg, cRelac, nItem)
Local	lRet		:=	.T.
Local	cChave		:=	cTpReg+cRelac
Local	aAreaLoc	:=	(cAlias)->(GetArea ())

If ((cAlias)->(DbSeek (cChave)))
	Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_POSPAI
		GravaLinha (nHandle, cAlias)
		(cAlias)->(DbSkip ())
	EndDo
EndIf
RestArea (aAreaLoc)
Return (lRet)
       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetStr    บAutor  ณJuliana Taveira     บ Data ณ  23/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecebe, transforma e retorna a string no formato exigido    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณxValor -> Conteudo a ser padronizado                        บฑฑ
ฑฑบ          ณnDec   -> Quantidade de decimais para valores numericos     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณxRet -> A string ou valor no padrao do layout               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function RetStr (xValor, nDec)
Local	xRet

If (ValType (xValor)=="N")
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณTodas as variaveis numericas que nao tiverem definicao de casas decimais     |
	//ณserao convertidas para apresentarem 2 decimais                               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nDec == 0
	   xRet	:=	Alltrim(Str(xValor))	
	ElseIf nDec == NIL
		xRet	:=	AllTrim (StrTran (Str (xValor,,2), ".", ","))
	Else
		xRet	:=	AllTrim (StrTran (Str (xValor,,nDec), ".", ","))
	EndIf
ElseIf (ValType (xValor)=="C")
	xRet	:=	AllTrim (xValor)
ElseIf (ValType (xValor)=="D")
	xRet	:=	StrZero (Day (xValor), 2)+StrZero (Month (xValor), 2)+StrZero (Year (xValor), 4)
Else
	xRet	:=	""
EndIf
Return (xRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTipoNot   บAutor  ณJuliana Taveira     บ Data ณ  29/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o codigo do tipo de documento fiscal de acordo com  บฑฑ
ฑฑบ          ณa tabela 4.2 do manual da CAT83/09                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametro ณcEspecie - Especie do documento fiscal		       	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TipoNot(cEspecie)
Local cCodigo:="001" // Default Nota Fiscal ou Nota Fiscal Fatura
	
Do Case
	Case Alltrim(cEspecie)=="CA"		
		cCodigo:="012" // Conh.Aereo
	Case Alltrim(cEspecie)=="CTA" 	
		cCodigo:="011" // Conh.Transp.Aquaviario
	Case Alltrim(cEspecie)=="CTF" 	
		cCodigo:="013" // Conh.Transp.Ferroviario
	Case Alltrim(cEspecie)=="CTR" 	
		cCodigo:="009" // Conh.Transp.Rodoviario
	Case Alltrim(cEspecie)=="NFCEE" 
		cCodigo:="007" // Conta de Energia Eletrica
	Case Alltrim(cEspecie)=="NFE" 	
		cCodigo:="001" // NF Entrada
	Case Alltrim(cEspecie)=="NFPS" 	
		cCodigo:="   " // NF Prestacao de Servico  
	Case Alltrim(cEspecie)=="NFS" 	
		cCodigo:="   " // NF Servico 
	Case Alltrim(cEspecie)=="NFST" 	
		cCodigo:="008" // NF Servico de Transporte
	Case Alltrim(cEspecie)=="NFSC" 	
		cCodigo:="021" // NF Servico de Comunicacao
	Case Alltrim(cEspecie)=="NTSC" 	
		cCodigo:="021" // NF Servico de Comunicacao
	Case Alltrim(cEspecie)=="NTST" 	
		cCodigo:="022" // NF Servico de Telecomunicacoes
	Case Alltrim(cEspecie)=="NFCF" 	
		cCodigo:="003" // NF de venda a Consumidor Final
	Case Alltrim(cEspecie)=="NFP" 	
		cCodigo:="006" // NF de Produtor
	Case Alltrim(cEspecie)=="RMD" 	
		cCodigo:="019" // Resumo Movimento Diario		
	Case Alltrim(cEspecie)=="CTM" 	
		cCodigo:="026" // Conh.Transp.Multimodal
	Case Alltrim(cEspecie)=="CF" .OR. Alltrim(cEspecie)=="ECF"
		cCodigo:="003" // Cupon Fiscal gerado pelo SIGALOJA
	Case Alltrim(cEspecie)=="RPS" 
		cCodigo:="   " // Recibo Provisorio de Servicos - Nota Fiscal Eletronica de Sao Paulo 			
	Case Alltrim(cEspecie)=="SPED" 	
		cCodigo:="031" // Nota fiscal eletronica do SEFAZ.
	Case Alltrim(cEspecie)=="NFFA" 	
		cCodigo:="029" // Nota fiscal de fornecimento de agua
	Case Alltrim(cEspecie)=="NFCFG"
		cCodigo:="028" // Nota fiscal/conta de fornecimento de gas
	Case Alltrim(cEspecie)=="CTE"
		cCodigo:="032" // Conhecimento de Transporte Eletronico
	Case Alltrim(cEspecie)=="DE0"
		cCodigo:="100" // Movimenta็ใo Interna de Entrada
	Case Alltrim(cEspecie)=="RE0"
		cCodigo:="200" // Movimenta็ใo Interna de Saํda
EndCase
Return (cCodigo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBuscEntr  บAutor  ณJuliana Taveira     บ Data ณ  26/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca notas fiscais de entrada com tributacao de ICMS       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcCodPro  - Produto a ser considerado na busca               บฑฑ
ฑฑบ          ณdDataDe  - Periodo inicial a ser considerado na busca       บฑฑ
ฑฑบ          ณdDataAte - Periodo final a ser considerado na busca         บฑฑ
ฑฑบ          ณcProd    - Produto formatado conforme registro 0200 - itens บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BuscEntr(cCodPro, dDataDe, dDataAte, cProd)
Local aDados	:= {} 
Local cAlias 	:= GetNextAlias()
Local aPartDoc  := {}
Local cIndex   	:= ""    
Local cEspecie  := ""
Local cDtDig    := ""  
Local nIndex	:= 0
Local nPos      := 0

#IFDEF TOP                              
	If TcSrvType()<>"AS/400"							          		 
        cAlias := GetNextAlias()   
        BeginSql Alias cAlias
			COLUMN D1_DTDIGIT AS DATE   
			COLUMN D1_EMISSAO AS DATE 
			SELECT SD1.D1_FILIAL, SD1.D1_DTDIGIT, SD1.D1_DOC, SD1.D1_SERIE, SD1.D1_FORNECE, SD1.D1_LOJA,
			       SD1.D1_COD, SD1.D1_ITEM, SD1.D1_QUANT, SD1.D1_EMISSAO, SD1.D1_VALIPI, SD1.D1_VALICM, 
			       SD1.D1_BASEICM, SD1.D1_TOTAL, SD1.D1_VALFRE, SD1.D1_SEGURO, SD1.D1_DESPESA, SD1.D1_VALDESC, 
			       SD1.D1_TIPO, SD1.D1_BRICMS, SD1.D1_CF, SD1.D1_TES, SD1.D1_CUSTO, SF1.F1_ESPECIE, SD1.D1_CODLAN
   		    FROM %table:SD1% SD1 
   		    JOIN %table:SF4% SF4 ON SF4.F4_FILIAL = %xFilial:SF4%
									AND SF4.F4_CODIGO = SD1.D1_TES
									AND SF4.F4_ICM = 'S' AND SF4.%NotDel%       		  
			JOIN %table:SF1% SF1 ON SF1.F1_FILIAL = %xFilial:SF1%
									AND SF1.F1_DOC = SD1.D1_DOC
									AND SF1.F1_SERIE = SD1.D1_SERIE
									AND SF1.F1_FORNECE = SD1.D1_FORNECE 
									AND SF1.F1_LOJA = SD1.D1_LOJA
									AND SF1.F1_TIPO = SD1.D1_TIPO								
									AND SF1.%NotDel%       		  																
	        WHERE SD1.D1_FILIAL = %xFilial:SD1% AND
		          SD1.D1_DTDIGIT >=%Exp:dDataDe% AND
       			  SD1.D1_DTDIGIT <=%Exp:dDataAte% AND
	    	      SD1.D1_TIPO IN('N','C','I') AND      
	    	      SD1.D1_COD = %Exp:cCodPro% AND        
	    	      SD1.D1_CODLAN <> %Exp:''% AND 	    	      
	        	  SD1.%NotDel%
		    ORDER BY 1,2
    	EndSql        		
		dbSelectArea(cAlias)         
	Else	                  
#ENDIF        
cIndex	:= CriaTrab(NIL,.F.)
cFiltro	:= "D1_FILIAL == '" + xFilial("SD1") + "' .AND. "
cFiltro += "dtos(D1_DTDIGIT) >= '"+dtos(dDataDe)+"' .AND. " 
cFiltro += "dtos(D1_DTDIGIT) <= '"+dtos(dDataAte)+"' .AND. "  
cFiltro += "D1_TIPO $ 'NCI' .AND. D1_COD = '"+cCodPro+ ' "
		
IndRegua (cAlias, cIndex, (cAlias)->(IndexKey ()),, cFiltro)
nIndex := RetIndex(cAlias)
#IFNDEF TOP
	DbSetIndex (cIndex+OrdBagExt ())
#ENDIF			
DbSelectArea (cAlias)
DbSetOrder (nIndex)
#IFDEF TOP
	Endif
#ENDIF
	
DbSelectArea(cAlias)
(cAlias)->(DbGoTop())
ProcRegua((cAlias)->(RecCount()))
While !(cAlias)->(Eof())
	//Busca modelo da nota fiscal
	cEspecie :=	TipoNot((cAlias)->F1_ESPECIE)
	
	//Busca Participante
	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))
	If SA2->(dbSeek(xFilial("SA2")+(cAlias)->D1_FORNECE+(cAlias)->D1_LOJA))
		aPartDoc :=	InfPart("SA2", @aReg0150, cAlias)
	EndIf

	cDtDig := dtos((cAlias)->D1_DTDIGIT)
	aAdd(aDados,{})
	nPos :=	Len(aDados)
	aAdd (aDados[nPos], substr(cDtDig,7,2)+substr(cDtDig,5,2)+substr(cDtDig,1,4)) //01 - DT DIGITACAO
	aAdd (aDados[nPos], Alltrim((cAlias)->D1_DOC))				                    //02 - NUM NF
	aAdd (aDados[nPos], Alltrim((cAlias)->D1_SERIE))			                    //03 - SERIE
	aAdd (aDados[nPos], Alltrim((cAlias)->D1_CF))				                    //04 - CFOP
	aAdd (aDados[nPos], aPartDoc[1])					                            //05 - PARTICIPANTE
	aAdd (aDados[nPos], "0")	                                                    //06 - IND MOVIMENTO
	aAdd (aDados[nPos], cProd)                                                     //07 - PRODUTO
	aAdd (aDados[nPos], (cAlias)->D1_QUANT)	                                    //08 - QUANTIDADE
	aAdd (aDados[nPos], (cAlias)->D1_CUSTO)					                    //09 - CUSTO
	aAdd (aDados[nPos], (cAlias)->D1_VALICM)                      		            //10 - VL ICMS
	aAdd (aDados[nPos], cEspecie)                                                  //11 - TIPO DOC
	aAdd (aDados[nPos], (cAlias)->D1_VALIPI)                                       //12 - VL IPI
    aAdd (aDados[nPos], (cAlias)->D1_CODLAN)                                       //13 - COD LANCTO 
	(cAlias)->(DbSkip())
EndDo
DbSelectArea(cAlias)
(cAlias)->(DbCloseArea())
Return(aDados)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBuscDevl  บAutor  ณJuliana Taveira     บ Data ณ  26/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca notas fiscais de devolucao  	                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcCodPro  - Produto a ser considerado na busca               บฑฑ
ฑฑบ          ณdDataDe  - Periodo inicial a ser considerado na busca       บฑฑ
ฑฑบ          ณdDataAte - Periodo final a ser considerado na busca         บฑฑ
ฑฑบ          ณcProd    - Produto formatado conforme registro 0200 - itens บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/                    
Static Function BuscDevl(cCodPro, dDataDe, dDataAte, cProd)
Local aDados	:= {} 
Local cAlias 	:= GetNextAlias()
Local aPartDoc  := {}
Local cIndex   	:= ""    
Local cEspecie  := ""
Local cDtEmiss  := ""
Local nIndex	:= 0
Local nPos      := 0

#IFDEF TOP
	If TcSrvType()<>"AS/400"	 
        cAlias := GetNextAlias()       	           
       	BeginSql Alias cAlias
			COLUMN D2_EMISSAO AS DATE   
			SELECT SD2.D2_FILIAL, SD2.D2_EMISSAO, SD2.D2_DOC, SD2.D2_SERIE, SD2.D2_CLIENTE, SD2.D2_LOJA, SD2.D2_COD, SD2.D2_ITEM,
				   SD2.D2_QUANT, SD2.D2_CF, SD2.D2_PICM, SD2.D2_VALICM, SD2.D2_BASEICM, SD2.D2_TIPO, SD2.D2_CUSTO1,      
				   SD2.D2_NFORI, SD2.D2_SERIORI, SD2.D2_ITEMORI, SD2.D2_TES, SF2.F2_ESPECIE, SD2.D2_CODLAN 
			FROM %table:SD2% SD2
			JOIN %table:SF4% SF4 ON SF4.F4_FILIAL = %xFilial:SF4% AND
									SF4.F4_CODIGO = SD2.D2_TES AND
									SF4.F4_ICM = 'S' AND SF4.%NotDel%       		  
			JOIN %table:SF2% SF2 ON SF2.F2_FILIAL = %xFilial:SF2%
									AND SF2.F2_DOC = SD2.D2_DOC
									AND SF2.F2_SERIE = SD2.D2_SERIE
									AND SF2.F2_CLIENTE = SD2.D2_CLIENTE 
									AND SF2.F2_LOJA = SD2.D2_LOJA							
									AND SF2.%NotDel%       		  																				
        	WHERE SD2.D2_FILIAL = %xFilial:SD2% AND		                     
			      SD2.D2_EMISSAO >=%Exp:dDataDe% AND
       			  SD2.D2_EMISSAO <=%Exp:dDataAte% AND				      
 				  SD2.D2_TIPO = 'D' AND
 				  SD2.D2_COD = %Exp:cCodPro% AND
  	    	      SD2.D2_CODLAN <> %Exp:''% AND
				  SD2.%NotDel%        
			ORDER BY 1,2			 				  				  		            
    	EndSql               
		dbSelectArea(cAlias)         
	Else	                  
#ENDIF        
cIndex	:= CriaTrab(NIL,.F.)
cFiltro	:= "D2_FILIAL == '" + xFilial("SD2") + "' .AND. "
cFiltro += "dtos(D2_EMISSAO) >= '"+dtos(dDataDe)+"' .AND. " 
cFiltro += "dtos(D2_EMISSAO) <= '"+dtos(dDataAte)+"' .AND. "  
cFiltro += "D2_TIPO == 'D' .AND. D2_COD = '"+cCodPro+ ' "
		
IndRegua (cAlias, cIndex, (cAlias)->(IndexKey ()),, cFiltro)
nIndex := RetIndex(cAlias)
#IFNDEF TOP
	DbSetIndex (cIndex+OrdBagExt ())
#ENDIF			
DbSelectArea (cAlias)
DbSetOrder (nIndex)
#IFDEF TOP
	Endif
#ENDIF          

DbSelectArea(cAlias)
(cAlias)->(DbGoTop())
ProcRegua((cAlias)->(RecCount()))
While !(cAlias)->(Eof())
	//Busca modelo da nota fiscal
	cEspecie :=	TipoNot((cAlias)->F2_ESPECIE)
	
	//Busca Participante
	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))
	If SA2->(dbSeek(xFilial("SA2")+(cAlias)->D2_CLIENTE+(cAlias)->D2_LOJA))
		aPartDoc :=	InfPart("SA2", @aReg0150, cAlias)
	EndIf

	cDtEmiss := dtos((cAlias)->D2_EMISSAO)
	aAdd(aDados,{})
	nPos :=	Len(aDados)
	aAdd (aDados[nPos], substr(cDtEmiss,7,2)+substr(cDtEmiss,5,2)+substr(cDtEmiss,1,4)) //01 - DT DIGITACAO
	aAdd (aDados[nPos], Alltrim((cAlias)->D2_DOC))					                      //02 - NUM NF
	aAdd (aDados[nPos], Alltrim((cAlias)->D2_SERIE))			                          //03 - SERIE
	aAdd (aDados[nPos], Alltrim((cAlias)->D2_CF))				                          //04 - CFOP
	aAdd (aDados[nPos], aPartDoc[1])						                              //05 - PARTICIPANTE
	aAdd (aDados[nPos], "1")	                                                          //06 - IND MOVIMENTO
	aAdd (aDados[nPos], cProd)                                                           //07 - PRODUTO
	aAdd (aDados[nPos], (cAlias)->D2_QUANT)	                                          //08 - QUANTIDADE
	aAdd (aDados[nPos], (cAlias)->D2_CUSTO1)					                          //09 - CUSTO
	aAdd (aDados[nPos], (cAlias)->D2_VALICM)                      			              //10 - VL ICMS
	aAdd (aDados[nPos], cEspecie)                                                        //11 - TIPO DOC
	aAdd (aDados[nPos], 0)					                                              //12 - VL IPI
	aAdd (aDados[nPos], (cAlias)->D2_CODLAN)                                             //13 - COD LANCTO 
    (cAlias)->(DbSkip())
EndDo
DbSelectArea(cAlias)
(cAlias)->(DbCloseArea())
Return(aDados)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBuscSaid  บAutor  ณJuliana Taveira     บ Data ณ  26/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca notas fiscais de saida		 		                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcCodPro  - Produto a ser considerado na busca               บฑฑ
ฑฑบ          ณdDataDe  - Periodo inicial a ser considerado na busca       บฑฑ
ฑฑบ          ณdDataAte - Periodo final a ser considerado na busca         บฑฑ
ฑฑบ          ณcProd    - Produto formatado conforme registro 0200 - itens บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/                    
Static Function BuscSaid(cCodPro, dDataDe, dDataAte, cProd)
Local aDados	:= {} 
Local cAlias 	:= GetNextAlias()
Local aPartDoc  := {}
Local cIndex   	:= ""    
Local cEspecie  := ""
Local cDtEmiss  := ""     
Local cLegal    := ""
Local nIndex	:= 0
Local nPos      := 0

#IFDEF TOP
	If TcSrvType()<>"AS/400"	 
        cAlias := GetNextAlias()       	           
       	BeginSql Alias cAlias
			COLUMN D2_EMISSAO AS DATE   
			SELECT SD2.D2_FILIAL, SD2.D2_EMISSAO, SD2.D2_DOC, SD2.D2_SERIE, SD2.D2_CLIENTE, SD2.D2_LOJA, SD2.D2_COD, SD2.D2_ITEM,
				   SD2.D2_QUANT, SD2.D2_CF, SD2.D2_PICM, SD2.D2_VALICM, SD2.D2_BASEICM, SD2.D2_TIPO, SD2.D2_CUSTO1,      
				   SD2.D2_TES, SF2.F2_ESPECIE, SD2.D2_CODLAN, SD2.D2_DESCZFR, SD2.D2_TOTAL, SF4.F4_CRDACUM 
			FROM %table:SD2% SD2
			JOIN %table:SF4% SF4 ON SF4.F4_FILIAL = %xFilial:SF4% AND
									SF4.F4_CODIGO = SD2.D2_TES AND
									SF4.F4_ICM = 'S' AND SF4.%NotDel%       		  
			JOIN %table:SF2% SF2 ON SF2.F2_FILIAL = %xFilial:SF2%
									AND SF2.F2_DOC = SD2.D2_DOC
									AND SF2.F2_SERIE = SD2.D2_SERIE
									AND SF2.F2_CLIENTE = SD2.D2_CLIENTE 
									AND SF2.F2_LOJA = SD2.D2_LOJA							
									AND SF2.%NotDel%       		  																				
        	WHERE SD2.D2_FILIAL = %xFilial:SD2% AND		                     
			      SD2.D2_EMISSAO >=%Exp:dDataDe% AND
       			  SD2.D2_EMISSAO <=%Exp:dDataAte% AND				      
 				  SD2.D2_TIPO IN ( 'N', 'I', 'C' ) AND
 				  SD2.D2_COD = %Exp:cCodPro% AND
  	    	      SD2.D2_CODLAN <> %Exp:''% AND
				  SD2.%NotDel%        
			ORDER BY 1,2,3			 				  				  		            
    	EndSql               
		dbSelectArea(cAlias)         
	Else	                  
#ENDIF        
cIndex	:= CriaTrab(NIL,.F.)
cFiltro	:= "D2_FILIAL == '" + xFilial("SD2") + "' .AND. "
cFiltro += "dtos(D2_EMISSAO) >= '"+dtos(dDataDe)+"' .AND. " 
cFiltro += "dtos(D2_EMISSAO) <= '"+dtos(dDataAte)+"' .AND. "  
cFiltro += "D2_TIPO $ 'NIC' .AND. D2_COD = '"+cCodPro+ ' "
		
IndRegua (cAlias, cIndex, (cAlias)->(IndexKey ()),, cFiltro)
nIndex := RetIndex(cAlias)
#IFNDEF TOP
	DbSetIndex (cIndex+OrdBagExt ())
#ENDIF			
DbSelectArea (cAlias)
DbSetOrder (nIndex)
#IFDEF TOP
	Endif
#ENDIF          

DbSelectArea(cAlias)
(cAlias)->(DbGoTop())
ProcRegua((cAlias)->(RecCount()))
While !(cAlias)->(Eof())
	//Busca modelo da nota fiscal
	cEspecie :=	TipoNot((cAlias)->F2_ESPECIE)
	
	//Busca Participante
	DbSelectArea("SA1")
	SA1->(DbSetOrder(1))
	If SA1->(dbSeek(xFilial("SA1")+(cAlias)->D2_CLIENTE+(cAlias)->D2_LOJA))
		aPartDoc :=	InfPart("SA1", @aReg0150, cAlias)
	EndIf
		
	cDtEmiss := dtos((cAlias)->D2_EMISSAO)
	aAdd(aDados,{})
	nPos :=	Len(aDados)
	aAdd (aDados[nPos], substr(cDtEmiss,7,2)+substr(cDtEmiss,5,2)+substr(cDtEmiss,1,4))	//01 - DT DIGITACAO
	aAdd (aDados[nPos], Alltrim((cAlias)->D2_DOC))  					                    //02 - NUM NF
	aAdd (aDados[nPos], Alltrim((cAlias)->D2_SERIE))					                    //03 - SERIE
	aAdd (aDados[nPos], Alltrim((cAlias)->D2_CF))   				  	                    //04 - CFOP
	aAdd (aDados[nPos], aPartDoc[1])       		 			                                //05 - PARTICIPANTE
	aAdd (aDados[nPos], "1")	                                                            //06 - IND MOVIMENTO
	aAdd (aDados[nPos], cProd)                                                              //07 - PRODUTO
	aAdd (aDados[nPos], (cAlias)->D2_QUANT)	                                            //08 - QUANTIDADE
	aAdd (aDados[nPos], (cAlias)->D2_CUSTO1)						                        //09 - CUSTO
	aAdd (aDados[nPos], (cAlias)->D2_VALICM)                      				            //10 - VL ICMS
	aAdd (aDados[nPos], cEspecie)                                                          //11 - TIPO DOC
	aAdd (aDados[nPos], 0)					                                                //12 - VL IPI
	aAdd (aDados[nPos], (cAlias)->D2_CODLAN)                                               //13 - COD.LANCTO 
    DbSelectArea("SF4")
    SF4->(DbSetOrder(1))
	If SF4->(dbSeek(xFilial("SF4") + (cAlias)->D2_TES))
    	If SF4->F4_ICM = 'S'
            //Codigo de Enquadramento Legal para gerar 5325, 5380, 5425
	        If SF4->(FieldPos("F4_CODLEG")) > 0 
		        cLegal := F4_CODLEG
	        EndIf
	        aAdd (aDados[nPos], (cAlias)->D2_DESCZFR)                                     //14 - DESC.ZONA FRANA 
       	    aAdd (aDados[nPos], Iif(SF4->F4_CRDACUM=="1", "1", "2"))                      //15 - CREDITO ACUMULADO 
    	    aAdd (aDados[nPos], (cAlias)->D2_TOTAL)                                       //16 - VALOR TOTAL 
            aAdd (aDados[nPos], (cAlias)->D2_BASEICM)                                     //17 - BASE ICMS
            aAdd (aDados[nPos], (cAlias)->D2_PICM)                                        //18 - ALIQUOTA ICMS
            aAdd (aDados[nPos], cLegal)                                                    //19 - COD ENQ.LEGAL
        Else     
    	    aAdd (aDados[nPos], 0)                                                         //14 - DESC.ZONA FRANA 
        	aAdd (aDados[nPos], "2")                                                       //15 - CREDITO ACUMULADO 
  	        aAdd (aDados[nPos], 0)                                                         //16 - VALOR TOTAL 
            aAdd (aDados[nPos], 0)                                                         //17 - BASE ICMS
            aAdd (aDados[nPos], 0)                                                         //18 - ALIQUOTA ICMS
            aAdd (aDados[nPos], "    ")                                                    //19 - COD ENQ.LEGAL
        Endif
    Else
	    aAdd (aDados[nPos], 0)                                                             //14 - DESC.ZONA FRANA 
     	aAdd (aDados[nPos], "2")                                                           //15 - CREDITO ACUMULADO 
	    aAdd (aDados[nPos], 0)                                                             //16 - VALOR TOTAL 
        aAdd (aDados[nPos], 0)                                                             //17 - BASE ICMS
        aAdd (aDados[nPos], 0)                                                              //18 - ALIQUOTA ICMS
        aAdd (aDados[nPos], "    ")                                                         //19 - COD ENQ.LEGAL
    EndIf
    DbSelectArea(cAlias)
    (cAlias)->(DbSkip())
EndDo
DbSelectArea(cAlias)
(cAlias)->(DbCloseArea())
Return(aDados)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEntEnCom  บAutor  ณJuliana Taveira     บ Data ณ  26/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca notas fiscais de entrada de energia eletrica, Servi   บฑฑ
ฑฑบ          ณcos de comunicacao entre outros                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณdDataDe  - Periodo inicial a ser considerado na busca       บฑฑ
ฑฑบ          ณdDataAte - Periodo final a ser considerado na busca         บฑฑ
ฑฑบ          ณcEspecie - Especie da nota fiscal utilizada na busca        บฑฑ
ฑฑบ          ณcCodPro  - Codigo do produto utilizado na busca   	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function EntEnCom(dDataDe, dDataAte, cEspecie, cCodPro, cProd)
Local aDados	:= {} 
Local cAlias 	:= GetNextAlias()
Local aPartDoc  := {}
Local cIndex   	:= ""    
Local cDtDig    := "" 
Local nIndex	:= 0
Local nPos      := 0

#IFDEF TOP                              
	If TcSrvType()<>"AS/400"							          		 
        cAlias := GetNextAlias()   
        BeginSql Alias cAlias
			COLUMN D1_DTDIGIT AS DATE   
			COLUMN D1_EMISSAO AS DATE 
			SELECT SD1.D1_FILIAL, SD1.D1_COD, SD1.D1_DTDIGIT, SD1.D1_DOC, SD1.D1_SERIE, SD1.D1_FORNECE, 
			       SD1.D1_LOJA, SD1.D1_COD, SD1.D1_LOCAL, SD1.D1_ITEM, SD1.D1_QUANT, SD1.D1_EMISSAO, SD1.D1_VALIPI, 
			       SD1.D1_BASEICM, SD1.D1_VALICM, SD1.D1_TOTAL, SD1.D1_VALFRE, SD1.D1_SEGURO, SD1.D1_DESPESA,
			       SD1.D1_VALDESC, SD1.D1_TIPO, SD1.D1_BRICMS, SD1.D1_CF, SD1.D1_TES, SD1.D1_CUSTO, SF1.F1_ESPECIE,
                   SD1.D1_CODLAN 
   		    FROM %table:SD1% SD1 
   		    JOIN %table:SF4% SF4 ON SF4.F4_FILIAL = %xFilial:SF4%
									AND SF4.F4_CODIGO = SD1.D1_TES
									AND SF4.F4_ICM = 'S' AND SF4.%NotDel%       		  
			JOIN %table:SF1% SF1 ON SF1.F1_FILIAL = %xFilial:SF1%
									AND SF1.F1_DOC = SD1.D1_DOC
									AND SF1.F1_SERIE = SD1.D1_SERIE
									AND SF1.F1_FORNECE = SD1.D1_FORNECE 
									AND SF1.F1_LOJA = SD1.D1_LOJA
									AND SF1.F1_ESPECIE IN (%Exp:cEspecie%)
									AND SF1.%NotDel%       		  																
	        WHERE SD1.D1_FILIAL = %xFilial:SD1% AND
		          SD1.D1_DTDIGIT >=%Exp:dDataDe% AND
       			  SD1.D1_DTDIGIT <=%Exp:dDataAte% AND
       			  SD1.D1_COD =%Exp:cCodPro% AND
	    	      SD1.D1_TIPO IN('N','C', 'I') AND      
   	    	      SD1.D1_CODLAN <> %Exp:''% AND
	        	  SD1.%NotDel%
		    ORDER BY 1,2
    	EndSql        		
		dbSelectArea(cAlias)         
	Else	                  
#ENDIF        
cIndex	:= CriaTrab(NIL,.F.)
cFiltro	:= "D1_FILIAL == '" + xFilial("SD1") + "' .AND. "
cFiltro += "dtos(D1_DTDIGIT) >= '"+dtos(dDataDe)+"' .AND. " 
cFiltro += "dtos(D1_DTDIGIT) <= '"+dtos(dDataAte)+"' .AND. "
cFiltro += "D1_COD = '"+cCodPro+"' .AND. "  
cFiltro += "D1_TIPO $ 'NCI' .AND. F1_ESPECIE $ '"+cEspecie+ ' "
		
IndRegua (cAlias, cIndex, (cAlias)->(IndexKey ()),, cFiltro)
nIndex := RetIndex(cAlias)
#IFNDEF TOP
	DbSetIndex (cIndex+OrdBagExt ())
#ENDIF			
DbSelectArea (cAlias)
DbSetOrder (nIndex)
#IFDEF TOP
	Endif
#ENDIF

DbSelectArea(cAlias)
(cAlias)->(DbGoTop())
ProcRegua((cAlias)->(RecCount()))
While !(cAlias)->(Eof())
	//Busca modelo da nota fiscal
	cEsp :=	TipoNot((cAlias)->F1_ESPECIE)
	
	//Busca Participante
	DbSelectArea("SA2")      
	SA2->(DbSetOrder(1))
	If SA2->(dbSeek(xFilial("SA2")+(cAlias)->D1_FORNECE+(cAlias)->D1_LOJA))
		aPartDoc :=	InfPart("SA2", @aReg0150, cAlias)
	EndIf               
	
	cDtDig := dtos((cAlias)->D1_DTDIGIT)
	aAdd(aDados,{})
	nPos :=	Len(aDados)               
	aAdd (aDados[nPos], cProd)    	    				                            //01 - PRODUTO
	aAdd (aDados[nPos], substr(cDtDig,7,2)+substr(cDtDig,5,2)+substr(cDtDig,1,4)) //02 - DT DIGITACAO
	aAdd (aDados[nPos], Alltrim((cAlias)->D1_DOC))					                //03 - NUM NF
	aAdd (aDados[nPos], Alltrim((cAlias)->D1_SERIE))				                //04 - SERIE
	aAdd (aDados[nPos], Alltrim((cAlias)->D1_CF))					                //05 - CFOP
	aAdd (aDados[nPos], aPartDoc[1])						                        //06 - PARTICIPANTE
	aAdd (aDados[nPos], "0") 	                                                    //07 - IND MOVIMENTO
	aAdd (aDados[nPos], (cAlias)->D1_QUANT)	                                    //08 - QUANTIDADE
	aAdd (aDados[nPos], (cAlias)->D1_CUSTO)						                //09 - CUSTO
	aAdd (aDados[nPos], (cAlias)->D1_VALICM)                      			        //10 - VL ICMS
	aAdd (aDados[nPos], cEsp)                                                      //11 - TIPO DOC
    aAdd (aDados[nPos], 0)                                                         //12 - VL OUTROS TRIBUTOS  
    aAdd (aDados[nPos], (cAlias)->D1_CODLAN)                                       //13 - COD LANCTO 
	(cAlias)->(DbSkip())
EndDo
DbSelectArea(cAlias)	
(cAlias)->(DbCloseArea())
Return(aDados)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณServTrans บAutor  ณJuliana Taveira     บ Data ณ  26/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca notas fiscais de saida de Servico de Transporte       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณdDataDe  - Periodo inicial a ser considerado na busca       บฑฑ
ฑฑบ          ณdDataAte - Periodo final a ser considerado na busca         บฑฑ
ฑฑบ          ณcEspecie - Especie a ser considerado na busca               บฑฑ
ฑฑบ          ณcCodPro  - Codigo do produto a ser considerado na busca     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ServTrans(dDataDe, dDataAte, cEspecie, cCodPro)
Local aDados	:= {} 
Local cAlias 	:= GetNextAlias()
Local aPartDoc  := {}
Local cIndex   	:= ""    
Local cDtDig    := ""
Local nIndex	:= 0
Local nPos      := 0    

#IFDEF TOP                              
	If TcSrvType()<>"AS/400"							          		 
        cAlias := GetNextAlias()   
        BeginSql Alias cAlias
			COLUMN D1_DTDIGIT AS DATE   
			COLUMN D1_EMISSAO AS DATE 
			SELECT SD1.D1_FILIAL, SD1.D1_COD, SD1.D1_DTDIGIT, SD1.D1_DOC, SD1.D1_SERIE, SD1.D1_FORNECE, 
			       SD1.D1_LOJA, SD1.D1_COD, SD1.D1_LOCAL, SD1.D1_ITEM, SD1.D1_QUANT, SD1.D1_EMISSAO, SD1.D1_VALIPI, 
			       SD1.D1_BASEICM, SD1.D1_VALICM, SD1.D1_TOTAL, SD1.D1_VALFRE, SD1.D1_SEGURO, SD1.D1_DESPESA,
			       SD1.D1_VALDESC, SD1.D1_TIPO, SD1.D1_BRICMS, SD1.D1_CF, SD1.D1_TES, SD1.D1_CUSTO, SF1.F1_ESPECIE,
                   SD1.D1_CODLAN 
   		    FROM %table:SD1% SD1 
   		    JOIN %table:SF4% SF4 ON SF4.F4_FILIAL = %xFilial:SF4%
									AND SF4.F4_CODIGO = SD1.D1_TES
									AND SF4.F4_ICM = 'S' AND SF4.%NotDel%       		  
			JOIN %table:SF1% SF1 ON SF1.F1_FILIAL = %xFilial:SF1%
									AND SF1.F1_DOC = SD1.D1_DOC
									AND SF1.F1_SERIE = SD1.D1_SERIE
									AND SF1.F1_FORNECE = SD1.D1_FORNECE 
									AND SF1.F1_LOJA = SD1.D1_LOJA        
									AND SF1.F1_ESPECIE IN (%Exp:cEspecie%)
									AND SF1.%NotDel%       		  																
	        WHERE SD1.D1_FILIAL = %xFilial:SD1% AND
		          SD1.D1_DTDIGIT >=%Exp:dDataDe% AND
       			  SD1.D1_DTDIGIT <=%Exp:dDataAte% AND
       			  SD1.D1_COD =%Exp:cCodPro% AND
	    	      SD1.D1_TIPO IN('N','C', 'I') AND      
   	    	      SD1.D1_CODLAN <> %Exp:''% AND
	        	  SD1.%NotDel%
		    ORDER BY 1,2
    	EndSql        		
		dbSelectArea(cAlias)         
	Else	                  
#ENDIF        
cIndex	:= CriaTrab(NIL,.F.)
cFiltro	:= "D1_FILIAL == '" + xFilial("SD1") + "' .AND. "
cFiltro += "dtos(D1_DTDIGIT) >= '"+dtos(dDataDe)+"' .AND. " 
cFiltro += "dtos(D1_DTDIGIT) <= '"+dtos(dDataAte)+"' .AND. "
cFiltro += "D1_COD = '"+cCodPro+"' .AND. "  
cFiltro += "D1_TIPO $ 'NCI' .AND. F1_ESPECIE $ '"+cEspecie+ ' "
		
IndRegua (cAlias, cIndex, (cAlias)->(IndexKey ()),, cFiltro)
nIndex := RetIndex(cAlias)
#IFNDEF TOP
	DbSetIndex (cIndex+OrdBagExt ())
#ENDIF			
DbSelectArea (cAlias)
DbSetOrder (nIndex)
#IFDEF TOP
	Endif
#ENDIF

DbSelectArea(cAlias)
(cAlias)->(DbGoTop())
ProcRegua((cAlias)->(RecCount()))
While !(cAlias)->(Eof())
	//Busca modelo da nota fiscal
	cEsp :=	TipoNot((cAlias)->F1_ESPECIE)
	
	//Busca Participante
	DbSelectArea("SA2")      
	SA2->(DbSetOrder(1))
	If SA2->(dbSeek(xFilial("SA2")+(cAlias)->D1_FORNECE+(cAlias)->D1_LOJA))
		aPartDoc :=	InfPart("SA2", @aReg0150, cAlias)
	EndIf               
	
	cDtDig := dtos((cAlias)->D1_DTDIGIT)
	aAdd(aDados,{})
	nPos :=	Len(aDados)               
	aAdd (aDados[nPos], cProd)   	    				                            //01 - PRODUTO
	aAdd (aDados[nPos], substr(cDtDig,7,2)+substr(cDtDig,5,2)+substr(cDtDig,1,4)) //02 - DT DIGITACAO
	aAdd (aDados[nPos], Alltrim((cAlias)->D1_DOC))					                //03 - NUM NF
	aAdd (aDados[nPos], Alltrim((cAlias)->D1_SERIE))				                //04 - SERIE
	aAdd (aDados[nPos], Alltrim((cAlias)->D1_CF))					                //05 - CFOP
	aAdd (aDados[nPos], aPartDoc[1])						                        //06 - PARTICIPANTE
	aAdd (aDados[nPos], "0") 	                                                    //07 - IND MOVIMENTO
	aAdd (aDados[nPos], (cAlias)->D1_QUANT)	                                    //08 - QUANTIDADE
	aAdd (aDados[nPos], (cAlias)->D1_CUSTO)						                //09 - CUSTO
	aAdd (aDados[nPos], (cAlias)->D1_VALICM)                      			        //10 - VL ICMS
	aAdd (aDados[nPos], cEsp)                                                      //11 - TIPO DOC
    aAdd (aDados[nPos], 0)                                                         //12 - VL OUTROS TRIBUTOS  
    aAdd (aDados[nPos], (cAlias)->D1_CODLAN)                                       //13 - COD LANCTO 
	(cAlias)->(DbSkip())
EndDo
DbSelectArea(cAlias)	
(cAlias)->(DbCloseArea())

#IFDEF TOP                              
	If TcSrvType()<>"AS/400"							          		 
        cAlias := GetNextAlias()   
        BeginSql Alias cAlias
			COLUMN D2_DTDIGIT AS DATE   
			COLUMN D2_EMISSAO AS DATE 
			SELECT SD2.D2_FILIAL, SD2.D2_COD, SD2.D2_DTDIGIT, SD2.D2_DOC, SD2.D2_SERIE, SD2.D2_CLIENTE, 
			       SD2.D2_LOJA, SD2.D2_COD, SD2.D2_LOCAL, SD2.D2_ITEM, SD2.D2_QUANT, SD2.D2_EMISSAO, SD2.D2_VALIPI, 
			       SD2.D2_BASEICM, SD2.D2_VALICM, SD2.D2_TOTAL, SD2.D2_VALFRE, SD2.D2_SEGURO, SD2.D2_DESPESA,
			       SD2.D2_TIPO,SD2.D2_CF, SD2.D2_TES, SD2.D2_CUSTO1, SF2.F2_ESPECIE, SD2.D2_PICM, SD2.D2_CODLAN 
   		    FROM %table:SD2% SD2 
   		    JOIN %table:SF4% SF4 ON SF4.F4_FILIAL = %xFilial:SF4%
									AND SF4.F4_CODIGO = SD2.D2_TES
									AND SF4.F4_ICM = 'S' AND SF4.%NotDel%       		  
			JOIN %table:SF2% SF2 ON SF2.F2_FILIAL = %xFilial:SF2%
									AND SF2.F2_DOC = SD2.D2_DOC
									AND SF2.F2_SERIE = SD2.D2_SERIE
									AND SF2.F2_CLIENTE = SD2.D2_CLIENTE 
									AND SF2.F2_LOJA = SD2.D2_LOJA        
									AND SF2.F2_ESPECIE IN (%Exp:cEspecie%)
									AND SF2.%NotDel%       		  																
	        WHERE SD2.D2_FILIAL = %xFilial:SD2% AND
		          SD2.D2_EMISSAO >=%Exp:dDataDe% AND
       			  SD2.D2_EMISSAO <=%Exp:dDataAte% AND
	    	      SD2.D2_TIPO IN('N','C','I')  AND      
       			  SD2.D2_COD =%Exp:cCodPro% AND
	    	      SD2.D2_CODLAN <> %Exp:''% AND       			  
	        	  SD2.%NotDel%
		    ORDER BY 1,2
    	EndSql        		
		dbSelectArea(cAlias)         
	Else	                  
#ENDIF        
cIndex	:= CriaTrab(NIL,.F.)
cFiltro	:= "D2_FILIAL == '" + xFilial("SD2") + "' .AND. "
cFiltro += "dtos(D2_EMISSAO) >= '"+dtos(dDataDe)+"' .AND. " 
cFiltro += "dtos(D2_EMISSAO) <= '"+dtos(dDataAte)+"' .AND. "  
cFiltro += "D2_COD = '"+cCodPro+"' .AND. "  
cFiltro += "D2_TIPO $ 'NCI' .AND. F2_ESPECIE $ '"+cEspecie+ ' "
		
IndRegua (cAlias, cIndex, (cAlias)->(IndexKey ()),, cFiltro)
nIndex := RetIndex(cAlias)
#IFNDEF TOP
	DbSetIndex (cIndex+OrdBagExt ())
#ENDIF			
DbSelectArea (cAlias)
DbSetOrder (nIndex)
#IFDEF TOP
	Endif
#ENDIF

DbSelectArea(cAlias)
(cAlias)->(DbGoTop())
ProcRegua((cAlias)->(RecCount()))
While !(cAlias)->(Eof())
	//Busca modelo da nota fiscal
	cEspecie :=	TipoNot((cAlias)->F2_ESPECIE)
	
	//Busca Participante
	DbSelectArea("SA1")      
	SA1->(DbSetOrder(1))
	If SA1->(dbSeek(xFilial("SA1")+(cAlias)->D2_FORNECE+(cAlias)->D2_LOJA))
		aPartDoc :=	InfPart("SA1", @aReg0150, cAlias)
	EndIf               

	cDtDig := dtos((cAlias)->D2_DTDIGIT)
	aAdd(aDados,{})
	nPos :=	Len(aDados)               
	aAdd (aDados[nPos], cProd)	        				                              //01 - PRODUTO
	aAdd (aDados[nPos], substr(cDtDig,7,2)+substr(cDtDig,5,2)+substr(cDtDig,1,4))   //02 - DT DIGITACAO
	aAdd (aDados[nPos], Alltrim((cAlias)->D2_DOC))					                  //03 - NUM NF
	aAdd (aDados[nPos], Alltrim((cAlias)->D2_SERIE))				                  //04 - SERIE
	aAdd (aDados[nPos], Alltrim((cAlias)->D2_CF))					                  //05 - CFOP
	aAdd (aDados[nPos], cEspecie)                                                    //06 - TIPO DOC
    aAdd (aDados[nPos], "")	    	   	   			                                  //07 - REMETENTE
	aAdd (aDados[nPos], "")                                                          //08 - DESTINATARIO  
    aAdd (aDados[nPos], "")                                                          //09 - UF INICIO  
	aAdd (aDados[nPos], "")                                                          //10 - UF FIM  
    aAdd (aDados[nPos], aPartDoc[1])                                                 //11 - COD.TOMADOR
    aAdd (aDados[nPos], (cAlias)->D2_PICM) 	                                      //12 - ALIQUOTA
	aAdd (aDados[nPos], (cAlias)->D2_ALIQ)	                                          //13 - QUANTIDADE
	aAdd (aDados[nPos], (cAlias)->D2_CUSTO)						                  //14 - CUSTO
	aAdd (aDados[nPos], (cAlias)->D2_VALICM)                      			          //15 - VL ICMS
    aAdd (aDados[nPos], (cAlias)->D2_CODLAN)                                         //16 - COD LANCTO 
	(cAlias)->(DbSkip())
EndDo
DbSelectArea(cAlias)	
(cAlias)->(DbCloseArea())
Return(aDados)
/*/  
             
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBcDevlSda บAutor  ณJuliana Taveira     บ Data ณ  26/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca notas fiscais de devolucao de venda para uma determi  บฑฑ
ฑฑบ          ณnada nota fiscal de venda                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณdDataDe  - Periodo inicial a ser considerado na busca       บฑฑ
ฑฑบ          ณdDataAte - Periodo final a ser considerado na busca         บฑฑ
ฑฑบ          ณcNumNf   - Numero da NF a ser considerado na busca          บฑฑ
ฑฑบ          ณcSer     - Serie da NF a ser considerada na busca		      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BcDevlSda(dDataDe, dDataAte, cNumNf, cSer, cAlias1)
Local aDados	:= {} 
Local cAlias 	:= GetNextAlias()
Local aPartDoc  := {}
Local cIndex   	:= ""    
Local cDtDig    := ""      
Local nIndex	:= 0
Local nPos      := 0

#IFDEF TOP                              
	If TcSrvType()<>"AS/400"							          		 
        cAlias := GetNextAlias()   
        BeginSql Alias cAlias
			COLUMN D1_DTDIGIT AS DATE   
			SELECT SD1.D1_FILIAL, SD1.D1_DTDIGIT, SD1.D1_DOC, SD1.D1_SERIE, SD1.D1_FORNECE, SD1.D1_LOJA,
			       SD1.D1_TIPO, SF1.F1_ESPECIE, SF1.F1_VALICM, SD1.D1_CODLAN, SD1.D1_TES
   		    FROM %table:SD1% SD1 
			JOIN %table:SF1% SF1 ON SF1.F1_FILIAL = %xFilial:SF1%
									AND SF1.F1_DOC = SD1.D1_DOC
									AND SF1.F1_SERIE = SD1.D1_SERIE
									AND SF1.F1_FORNECE = SD1.D1_FORNECE 
									AND SF1.F1_LOJA = SD1.D1_LOJA
									AND SF1.F1_TIPO = SD1.D1_TIPO								
									AND SF1.%NotDel%       		  																
	        WHERE SD1.D1_FILIAL = %xFilial:SD1% AND
		          SD1.D1_DTDIGIT >= %Exp:dDataDe% AND
       			  SD1.D1_DTDIGIT <= %Exp:dDataAte% AND
	    	      SD1.D1_TIPO = 'D' AND 
	    	      SD1.D1_NFORI = %Exp:cNumNf% AND
	    	      SD1.D1_SERIORI = %Exp:cSer% AND 	    	      	    	      
	        	  SD1.%NotDel%
		    ORDER BY 1,2
    	EndSql        		
		dbSelectArea(cAlias)         
	Else	                  
#ENDIF        
cIndex	:= CriaTrab(NIL,.F.)
cFiltro	:= "D1_FILIAL == '" + xFilial("SD1") + "' .AND. "
cFiltro += "dtos(D1_DTDIGIT) >= '"+dtos(dDataDe)+"' .AND. " 
cFiltro += "dtos(D1_DTDIGIT) <= '"+dtos(dDataAte)+"' .AND. "  
cFiltro += "D1_TIPO = 'D' .AND. D1_NFORI = '"+cNumNf+"' .AND. "
cFiltro += "D1_SERIORI = '"+cSer+"' "           
		
IndRegua (cAlias, cIndex, (cAlias)->(IndexKey ()),, cFiltro)
nIndex := RetIndex(cAlias)
#IFNDEF TOP
	DbSetIndex (cIndex+OrdBagExt ())
#ENDIF			
DbSelectArea (cAlias)
DbSetOrder (nIndex)
#IFDEF TOP
	Endif
#ENDIF
	
DbSelectArea(cAlias)
(cAlias)->(DbGoTop())
ProcRegua((cAlias)->(RecCount()))
While !(cAlias)->(Eof())
	//Busca modelo da nota fiscal
	cEspecie :=	TipoNot((cAlias)->F1_ESPECIE)
	
	//Busca Participante
	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))
	If SA2->(dbSeek(xFilial("SA2")+(cAlias)->D1_FORNECE+(cAlias)->D1_LOJA))
		aPartDoc :=	InfPart("SA2", @aReg0150, cAlias)
	EndIf
	
	cDtDig := dtos((cAlias)->D1_DTDIGIT)
	aAdd(aDados,{})
	nPos :=	Len(aDados)
	aAdd (aDados[nPos], substr(cDtDig,7,2)+substr(cDtDig,5,2)+substr(cDtDig,1,4))	//01 - DT DIGITACAO
	aAdd (aDados[nPos], cEspecie)                                                  //02 - TIPO DOC
	aAdd (aDados[nPos], Alltrim((cAlias)->D1_DOC))					                //03 - NUM NF
	aAdd (aDados[nPos], Alltrim((cAlias)->D1_SERIE))				                //04 - SERIE
	aAdd (aDados[nPos], (cAlias)->F1_VALICM)					                    //05 - VL_ICMS	
    aAdd (aDados[nPos], (cAlias)->D1_CODLAN)                                       //06 - COD LANCTO 
	(cAlias)->(DbSkip())
EndDo
DbSelectArea(cAlias)
(cAlias)->(DbCloseArea())
Return(aDados)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCSaldos   บAutor  ณJuliana Taveira     บ Data ณ  04/29/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca saldos de ICMS.                                       บฑฑ
ฑฑบ          ณObs.: Caso seja o primeiro processamento, o usuario tera de บฑฑ
ฑฑบ          ณinformar o saldo inicial manualmente na tabela CDU, e       บฑฑ
ฑฑบ          ณapartir dos proximos processamentos, o sistema gravara os   บฑฑ
ฑฑบ          ณsaldos do periodo atraves da geracao da portaria CAT83/09   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcFicha    - Ficha a ser considerado na busca                บฑฑ
ฑฑบ          ณcCodPro   - Produto a ser considerado na busca              บฑฑ
ฑฑบ          ณdDataDe   - Periodo inicial a ser considerado na busca      บฑฑ
ฑฑบ          ณdDataAte  - Periodo final a ser considerado na busca        บฑฑ   
ฑฑบ          ณnSaldoIni - Saldo inicial                                   บฑฑ   
ฑฑบ          ณnCustoIni - Custo inicial                                   บฑฑ   
ฑฑบ          ณnSaldoFim - Saldo final                                     บฑฑ   
ฑฑบ          ณnCustoFim - Custo final                                     บฑฑ   
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function CSaldos(cFicha, cCodPro, dDataDe, dDataAte) 
Local nMes      := 0
Local nAno      := 0
Local cPeri     := ""
Local cPerf     := ""
Local cAliasCDU := "CDU"
Local lRet 		:= .T.
Local lTabCDU 	:=	AliasIndic("CDU")
 
//periodo anterior
//Regride um mes 
nMes := Month(dDataDe) - 1
nAno := Year(dDataDe)
If nMes == 0
	nMes := 12
	nAno := nAno - 1
EndIf
cPeri := StrZero(nAno,4)+StrZero(nMes,2)

//periodo atual 
nMes := Month(dDataAte) 
nAno := Year(dDataAte)
cPerf := StrZero(nAno,4)+StrZero(nMes,2)

If lTabCDU
	DbSelectArea(cAliasCDU)
	(cAliasCDU)->(DbSetOrder(1))
	If (cAliasCDU)->(DbSeek(xFilial(cAliasCDU)+cPeri+cFicha+cCodPro))
		nSaldoIni := (cAliasCDU)->CDU_VALICM
	    nCustoIni := (cAliasCDU)->CDU_VALCUS
	Else
		nSaldoIni := 0
		nCustoIni := 0
	EndIf		
	If (cAliasCDU)->(DbSeek(xFilial(cAliasCDU)+cPerf+cFicha+cCodPro))
		nSaldoFim := (cAliasCDU)->CDU_VALICM
	    nCustoFim := (cAliasCDU)->CDU_VALCUS
	Else
		nSaldoFim := 0
		nCustoFim := 0
	EndIf		
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFichaCodLctoบAutor  ณJuliana Taveira     บ Data ณ  29/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta relacionamento Ficha x Cod.Lacnto                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FichaCodLcto()

Local cAliasCCU :=	"CCU"
                         
DbSelectArea (cAliasCCU)
(cAliasCCU)->(DbSetOrder(1))
(cAliasCCU)->(DbGoTop()) 
While !(cAliasCCU)->(Eof())      
   Do Case
      Case (cAliasCCU)->CCU_FICHA == "11"		
	   	   cFicha1A := cFicha1A + (cAliasCCU)->CCU_CODLAN
	  Case (cAliasCCU)->CCU_FICHA == "12" 	
	       cFicha1B := cFicha1B + (cAliasCCU)->CCU_CODLAN
	  Case (cAliasCCU)->CCU_FICHA == "13" 	
		   cFicha1C := cFicha1C + (cAliasCCU)->CCU_CODLAN
	  Case (cAliasCCU)->CCU_FICHA == "14" 	
		   cFicha1D := cFicha1D + (cAliasCCU)->CCU_CODLAN
	  Case (cAliasCCU)->CCU_FICHA == "15" 
		   cFicha1E := cFicha1E + (cAliasCCU)->CCU_CODLAN
	  Case (cAliasCCU)->CCU_FICHA == "21" 	
		   cFicha2A := cFicha2A + (cAliasCCU)->CCU_CODLAN
	  Case (cAliasCCU)->CCU_FICHA == "22" 	
		   cFicha2B := cFicha2B + (cAliasCCU)->CCU_CODLAN  
	  Case (cAliasCCU)->CCU_FICHA == "23" 	
		   cFicha2C := cFicha2C + (cAliasCCU)->CCU_CODLAN 
	  Case (cAliasCCU)->CCU_FICHA == "24" 	
		   cFicha2D := cFicha2D + (cAliasCCU)->CCU_CODLAN
	  Case (cAliasCCU)->CCU_FICHA == "25" 	
		   cFicha2E := cFicha2E + (cAliasCCU)->CCU_CODLAN
	  Case (cAliasCCU)->CCU_FICHA == "26" 	
		   cFicha2F := cFicha2F + (cAliasCCU)->CCU_CODLAN
	  Case (cAliasCCU)->CCU_FICHA == "27" 	
		   cFicha2G := cFicha2G + (cAliasCCU)->CCU_CODLAN
	  Case (cAliasCCU)->CCU_FICHA == "31" 	
		   cFicha3A := cFicha3A + (cAliasCCU)->CCU_CODLAN
	  Case (cAliasCCU)->CCU_FICHA == "32" 	
		   cFicha3B := cFicha3B + (cAliasCCU)->CCU_CODLAN
	  Case (cAliasCCU)->CCU_FICHA == "33" 	
		   cFicha3C := cFicha3C + (cAliasCCU)->CCU_CODLAN		
   EndCase
   (cAliasCCU)->(DbSkip())
EndDo                            
(cAliasCCU)->(DbCloseArea())
Return()
    
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  |UfCdIBGE  ณ Autor ณMicrosiga              ณ Data ณ16.03.2011ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณFuncao que retorna o codigo da UF do participante, de acordoณฑฑ
ฑฑณ          ณcom a tabela disponibilizada pelo IBGE.                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณcCod -> Codigo da UF                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametros|cUf  -> Sigla da UF do cliente/fornecedor                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function UfCdIBGE(cUf,lForceUF)
Local nX         := 0
Local cRetorno   := ""
Local aUF        := {}

DEFAULT lForceUF := .T.

aadd(aUF,{"RO","11"})
aadd(aUF,{"AC","12"})
aadd(aUF,{"AM","13"})
aadd(aUF,{"RR","14"})
aadd(aUF,{"PA","15"})
aadd(aUF,{"AP","16"})
aadd(aUF,{"TO","17"})
aadd(aUF,{"MA","21"})
aadd(aUF,{"PI","22"})
aadd(aUF,{"CE","23"})
aadd(aUF,{"RN","24"})
aadd(aUF,{"PB","25"})
aadd(aUF,{"PE","26"})
aadd(aUF,{"AL","27"})
aadd(aUF,{"SE","28"})
aadd(aUF,{"BA","29"})
aadd(aUF,{"MG","31"})
aadd(aUF,{"ES","32"})
aadd(aUF,{"RJ","33"})
aadd(aUF,{"SP","35"})
aadd(aUF,{"PR","41"})
aadd(aUF,{"SC","42"})
aadd(aUF,{"RS","43"})
aadd(aUF,{"MS","50"})
aadd(aUF,{"MT","51"})
aadd(aUF,{"GO","52"})
aadd(aUF,{"DF","53"})

If !Empty(cUF)
	nX := aScan(aUF,{|x| x[1] == cUF})
	If nX == 0
		nX := aScan(aUF,{|x| x[2] == cUF})
		If nX <> 0
			cRetorno := aUF[nX][1]
		EndIf
	Else
		cRetorno := aUF[nX][2]
	EndIf
Else
	cRetorno := IIF(lForceUF,"",aUF)
EndIf

Return(cRetorno)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  |ProcEstru ณ Autor ณGustavo G. Rueda       ณ Data ณ25.08.2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ            PROCESSAMENTO DA ESTRUTURA PRODUTO              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณObservacaoณFuncao recursiva para processamento da estrutura do produto.ณฑฑ
ฑฑณ          ณ Copiado da cotepe35                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณNivel HierณNenhum                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณlRet -> .T.                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametros|cProd -> Codigo do produto a ser estruturado                ณฑฑ
ฑฑณ          ณcAlias -> Alias do TRB para gravacao pela funcao GrvRegTrb  ณฑฑ
ฑฑณ          ณnRelac -> codigo de relacionamento de registros             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ProcEstru(cProd, cAlias, cUm, aReg5150, aReg5155, nPos5150, dDTI, dDTF)
	Local aArea := GetArea()
	
	DbSelectArea("SG1")
	aArea	:= GetArea()
	If (SG1->(DbSeek(xFilial("SG1")+cProd)))
		Do While !SG1->(Eof()) .And. (SG1->G1_FILIAL+SG1->G1_COD==xFilial("SG1")+cProd)
			ProcReg(cAlias, cUm, @aReg5150, aReg5155, nPos5150, dDTI, dDTF)
			ProcEstru(SG1->G1_COMP, cAlias, cUm, aReg5150, aReg5155, nPos5150, dDTI, dDTF)
			SG1->(DbSkip())
		Enddo
	Endif
	RestArea(aArea)
Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  |ProcReg   ณ Autor ณGustavo G. Rueda       ณ Data ณ25.08.2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ              GRAVACAO DA ESTRUTURA PRODUTO                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณObservacaoณFuncao para gravacao da estrutura do produto montada no TRB.ณฑฑ
ฑฑณ          ณ Copiado da cotepe35                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณNivel HierณNenhum                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณlRet -> .T.                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametros|cAlias -> Alias do TRB para gravacao pela funcao GrvRegTrb  ณฑฑ
ฑฑณ          ณnRelac -> codigo de relacionamento de registros             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ProcReg(cAlias, cUm, aReg5150, aReg5155, nPos5150, dDTI, dDTF)
	Local	aArea 		:=	GetArea()
	Local	cCodEstr	:=	SG1->G1_COMP
	Local	cDtIni		:=	SG1->G1_INI
	Local	cDtFim		:=	SG1->G1_FIM
	Local	nQtdEstr	:=	0
	Local	nCusto		:=	0
	Local	nICMS		:=	0
	Local	nGanho		:=	0
	Local	nPerda		:=	0
	Local	nPos		:=	0	
	//Valida o Componente da Estrutura
	If (CheckComp(cCodEstr))
		//Processa Cadastro de Produtos
		DbSelectArea("SB1")
		SB1->(DbSetOrder(1))
		If SB1->(MsSeek(xFilial("SB1")+cCodEstr))
			//Posiciona no SD3
			DbSelectArea("SD3")
			DbSetOrder(3)
			If MsSeek(xFilial("SD3")+cCodEstr)
				While !EOF() .And. D3_COD==cCodEstr
					If D3_EMISSAO>=dDTI .And. D3_EMISSAO<=dDTF
						If D3_CF=='DE1'
							nPerda		+= D3_QUANT 
						Else
							nQtdEstr	+= D3_QUANT
							nCusto		+= D3_CUSTO1 / D3_QUANT
							nGanho		+= 0 //D3_QTGANHO
						Endif	
					Endif						
					DbSkip()
				Enddo	 
			Endif			
			//Posiciona no SD1
			DbSelectArea("SD1")
			DbSetOrder(2)
			If MsSeek(xFilial("SD1")+cCodEstr)
				While !EOF() .And. D1_COD==cCodEstr
					If D1_EMISSAO>=dDTI .And. D1_EMISSAO<=dDTF
						nICMS		+= D1_VALICM / D1_QUANT
					Endif						
					DbSkip()
				Enddo	 
			Endif
			//Grava Componentes do Produtos
			nPos := AScan(aReg5155,{ |x| x[3] == cCodEstr})
			If nPos == 0		
				aAdd(aReg5155, {})
				nPos := Len(aReg5155)
				aAdd(aReg5155[nPos], nPos5150)	//01 - Posicao de relacionamento com o registro 5150
				aAdd(aReg5155[nPos], "5155")	//02 - REG
				aAdd(aReg5155[nPos], cCodEstr)	//03 - COD_ITEM_COMP
				aAdd(aReg5155[nPos], nQtdEstr)	//04-qde insumo
				aAdd(aReg5155[nPos], nCusto)	//05-custo
				aAdd(aReg5155[nPos], nICMS)		//06-icms
				aAdd(aReg5155[nPos], nPerda)	//07-perda
				aAdd(aReg5155[nPos], nGanho)	//08-ganho			
			Else
				aReg5155[nPos][4] += nQtdEstr	
				aReg5155[nPos][5] += nCusto
				aReg5155[nPos][6] += nICMS
				aReg5155[nPos][7] += nPerda
				aReg5155[nPos][8] += nGanho
			Endif
			//Totaliza campos do registro 5150
			aReg5150[nPos5150][8] += nCusto	
			aReg5150[nPos5150][9] += nICMS				
		Endif
	Endif
	RestArea(aArea)
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  |CheckComp ณ Autor ณGustavo G. Rueda       ณ Data ณ25.08.2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ          VERIFICACAO DO COMPONENTE DA ESTRUTURA            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณObservacaoณVerificacao do componente da estrutura, pois ocorre casos deณฑฑ
ฑฑณ          ณser componente e possuir outros componentes na estrutura tb.ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณNivel HierณNenhum                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณlRet -> .T.                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametros|cComps -> Codigo do componente.                             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function CheckComp(cComp)
	Local aArea	:= GetArea()
	Local lRet		:= .T.
	//Verifica se o componente e produzido ou comprado
	DbSelectArea("SG1")
	SG1->(DbSetOrder(1))
	If (SG1->(DbSeek(xFilial("SG1")+cComp)))
		lRet := .F.
	Endif	
	RestArea(aArea)
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBuscMovInt  บAutor  ณMauro A. Goncalves บ Data ณ  11/11/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca as movimentacoes internas                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcCodPro  - Produto a ser considerado na busca               บฑฑ
ฑฑบ          ณdDataDe  - Periodo inicial a ser considerado na busca       บฑฑ
ฑฑบ          ณdDataAte - Periodo final a ser considerado na busca         บฑฑ
ฑฑบ          ณcProd    - Produto formatado conforme registro 0200 - itens บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BuscMovInt(cCodPro, dDataDe, dDataAte, cProd)
Local aDados	:= {} 
Local cAlias 	:= ""
Local cDtDig	:= ""
Local nPos		:= 0

aPartDoc :=	InfPart("SA1", @aReg0150, cAlias)

#IFDEF TOP                              
	If TcSrvType()<>"AS/400"							          		 
		cAlias := GetNextAlias()   
		BeginSql Alias cAlias
			COLUMN D3_EMISSAO AS DATE 
			SELECT SD3.D3_FILIAL, SD3.D3_DOC, SD3.D3_COD, SD3.D3_ITEM, SD3.D3_QUANT, SD3.D3_EMISSAO, 
			       SD3.D3_TIPO, SD3.D3_CF, SD3.D3_CUSTO1, SD3.D3_CODLAN
			FROM %table:SD3% SD3 
			WHERE	SD3.D3_FILIAL = %xFilial:SD3% AND
					SD3.D3_EMISSAO >=%Exp:dDataDe% AND
					SD3.D3_EMISSAO <=%Exp:dDataAte% AND
					SD3.D3_COD = %Exp:cCodPro% AND        
					SD3.D3_CODLAN <> %Exp:''% AND 	    	      
					SD3.D3_DOC <> %Exp:''% AND 	    	      
					SD3.%NotDel%
		    ORDER BY 1,2
    	EndSql        		
		dbSelectArea(cAlias)         
	Endif	                  
#ENDIF        

DbSelectArea(cAlias)
ProcRegua((cAlias)->(RecCount()))
While !(cAlias)->(Eof())
	cDtDig := (cAlias)->(StrZero(Day(D3_EMISSAO),2)+StrZero(Month(D3_EMISSAO),2)+StrZero(Year(D3_EMISSAO),4))
	aAdd(aDados,{})
	nPos :=	Len(aDados)
	aAdd (aDados[nPos], cDtDig)									//01 - DT DIGITACAO
	aAdd (aDados[nPos], Alltrim((cAlias)->D3_DOC))			//02 - NUM NF
	aAdd (aDados[nPos], "")										//03 - SERIE
	aAdd (aDados[nPos], "")										//04 - CFOP
	aAdd (aDados[nPos], "")										//05 - PARTICIPANTE
	aAdd (aDados[nPos], "0")										//06 - IND MOVIMENTO
	aAdd (aDados[nPos], cProd)									//07 - PRODUTO
	aAdd (aDados[nPos], (cAlias)->D3_QUANT)					//08 - QUANTIDADE
	aAdd (aDados[nPos], (cAlias)->D3_CUSTO1)					//09 - CUSTO
	aAdd (aDados[nPos], 0)										//10 - VL ICMS
	aAdd (aDados[nPos], TipoNot((cAlias)->D3_CF))				//11 - TIPO DOC
	aAdd (aDados[nPos], 0)										//12 - VL IPI
	aAdd (aDados[nPos], (cAlias)->D3_CODLAN)					//13 - COD LANCTO 
	(cAlias)->(DbSkip())
EndDo
DbSelectArea(cAlias)
(cAlias)->(DbCloseArea())
Return(aDados)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReg0400   บAutor  ณMauro A. Goncalves  บ Data ณ  19/11/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTABELA DE IDENTIFICAวรO DE DOCUMENTO OU RELATำRIO INTERNO   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบNivel Hierณ2 - varios por arquivo                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Reg0400(cAlias, aReg0400, cCodDoc)
Local	nPos		:= 0
Local	cDscDoc	:= ""

Do Case
	Case cCodDoc=="100"		
		cDscDoc := "Movimenta็ใo Interna Entrada"
	Case cCodDoc=="200" 	
		cDscDoc := "Movimenta็ใo Interna Saํda"
EndCase

If aScan (aReg0400, {|aX| aX[2]==cCodDoc}) == 0
	aAdd(aReg0400, {})
	nPos := Len (aReg0400)
	aAdd (aReg0400[nPos], "0400")								//01 - REG
	aAdd (aReg0400[nPos], cCodDoc)								//02 - C๓digo chave e ๚nico de identifica็ใo do documento
	aAdd (aReg0400[nPos], cDscDoc)								//03 - Descri็ใo do documento
	aAdd (aReg0400[nPos], "")									//04 - C๓digo do documento ou relat๓rio de uso interno
EndIf     

GrRegTrb (cAlias, cCodDoc, {aReg0400[nPos]})
       
Return .T.