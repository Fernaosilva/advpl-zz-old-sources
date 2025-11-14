#Include "rwmake.ch"
#Include "TbiConn.ch"
#Include "TbiCode.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Rcomw13  ºAutor  ³ Valdir Faria       º Data ³  Dez/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta um job e envia ao comprador avisando todos os itens  º±±
±± que o fornecedor nao confirmou o prazo entrega. EEXCEDIDOS.HTM         º±±
±±                                               - ENAORESPONDIDOS.HTM    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Crown - MR - Inntecnet                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³22/07/08³ Correcao da query                            ³±±
±±³Luiz Cesar     ³28/07/08³ Mudanca do titulo do e-mail                  ³±±
±±³Luiz Cesar     ³28/10/08³ Nao considerar AE                            ³±±
±±³Fernando Avelar³24/05/11³ Enviar e-mail com copia oculta               ³±±
±±³Fernando Avelar³22/01/13³ Exclui fornecedor estrangeiro do WF CH 255489³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Rcomw13(aParams, oProcess)

If ValType(aParams) == 'A'
	_lViaMenu := .f.
	WfPrepEnv(aParams[1], aParams[2])
	cFilAnt := aParams[2]
	CHKFILE("SC7")
	CHKFILE("SX6")	
	OkProc(aParams)
Else
	_lViaMenu := .t.
	aParams := { cEmpAnt, cFilAnt }
	Processa( { || OkProc(aParams) }, 'Processando Solicitações...' )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OkProc   ºAutor  ³ Valdir Faria       º Data ³  Nov/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processamento do programa.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Rcomw13.prw                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function OkProc(aParams)

Local  _nStart := 0
Local _cNumero
Local _cMailComp
Local _lProcesso := .f.
Local _aTipoProd:=&(GETMV("CE_TPPRO3"))
Local _nHoras:=GETMV("CE_HORASPD") 

// Luiz Cesar - 28/10/2008 - Nao considerar AE
Local _cTpAe := alltrim(GETMV("CE_TPAE"))

If Select("TRC13") > 0
	DbSelectArea("TRC13")
	DbcloseArea("TRC13")
EndIf 

/* Luiz Cesar - 22/07/2008 - Correcao da query
*/

//Fernando Avelar  - 22/01/2013 - inclusao da validacao do fornecedor estrangeiro (A2_EST)

	_cQ13 := " SELECT '  ' AS TROK,SA2.A2_NREDUZ,SA2.A2_TEL,SC7.C7_FILIAL,SC7.C7_NUM,SC7.C7_ITEM,C7_WFID,SC7.C7_COMPRAD, "+Chr(13)+Chr(10)
	_cQ13 += " SC7.R_E_C_N_O_ AS NREC,SC7.C7_PRODUTO,SC7.C7_DESC1,SC7.C7_UM,SC7.C7_QUANT, SC7.C7_CEULTHO,SC7.C7_CULTH2, SC7.C7_USER, "+Chr(13)+Chr(10)
	_cQ13 += " SC7.C7_PRECO,SC7.C7_TOTAL,SC7.C7_DATPRF  "+Chr(13)+Chr(10)
	_cQ13 += " FROM  "+RetSqlName("SC7")+" SC7, "+RetSqlName("SA2")+" SA2 "+Chr(13)+Chr(10)
	_cQ13 += " WHERE SA2.A2_FILIAL          =  '"+xFilial("SA2")+"'  "+Chr(13)+Chr(10)
	_cQ13 += " AND   SA2.A2_EST <> 'EX' "+Chr(13)+Chr(10)
	_cQ13 += " AND   SA2.A2_COD             =  SC7.C7_FORNECE        "+Chr(13)+Chr(10)
	_cQ13 += " AND   SA2.A2_LOJA               =  SC7.C7_LOJA           "+Chr(13)+Chr(10)
	_cQ13 += " AND   SA2.D_E_L_E_T_         =  ' '                   "+Chr(13)+Chr(10)
	_cQ13 += " AND   SC7.C7_FILIAL          =  '"+xFilial("SC7")+"'  "+Chr(13)+Chr(10)
//    _cQ13 += " AND   SC7.C7_CEDATA2         =  ' '                   "+Chr(13)+Chr(10)
    _cQ13 += " AND   SC7.C7_CECONFD         <> 'S'                   "+Chr(13)+Chr(10)
    _cQ13 += " AND   SC7.C7_RESIDUO         <> 'S'                   "+Chr(13)+Chr(10)
    _cQ13 += " AND   SC7.C7_WFID            <>  ' '            
    _cQ13 += " AND   SC7.C7_QUJE            <  SC7.C7_QUANT          "+Chr(13)+Chr(10) 
    _cQ13 += " AND   SC7.C7_CE_FERW         =   ' '                  "+Chr(13)+Chr(10) 
//    _cQ13 += " AND   Substr(SC7.C7_CULTH2,1,8) <  '"+DtoS(dDataBase)+"' "+Chr(13)+Chr(10) 

	_nPrimeiro:=1
	For _ii:=1 to Len(_aTipoProd)
	    _cQ13 += IF(_nPrimeiro=1," and("," or ")+" Substr(SC7.C7_PRODUTO,1,"+STRZERO(Len(ALLTRIM(_aTipoProd[_II])),2,0)+")= '"+ALLTRIM(_aTipoProd[_II])+"' "+Chr(13)+Chr(10)
	    _nPrimeiro:=_nPrimeiro+1
	Next
	_cQ13 += " ) AND   SC7.D_E_L_E_T_     =  ' '             "+Chr(13)+Chr(10)

// Luiz Cesar - 28/10/2008 - Nao considerar AE
    _cQ13 += " AND   SC7.C7_TIPO <> '"+_ctpAE+"' "+Chr(13)+Chr(10) 
	_cQ13 += " ORDER BY C7_FILIAL, C7_NUM, C7_ITEM "
	
    memowrite("RESPWF.SQL",_cQ13)
	
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQ13),"TRC13",.F.,.T.)

IF _lViaMenu
   If !MarcaBRW()
    	If Select("TRC13") > 0
	  	   DbSelectArea("TRC13")
		   DbcloseArea("TRC13")
	    EndIf
	    Return
   EndIf
Endif
DbSelectArea("TRC13")
DbGoTop()

While !Eof()
  If _nHoras>=U_FCALHORWF(TRC13->C7_CULTH2)
     DbSkip()
     loop
  Endif
	_cNumero  := TRC13->C7_NUM
	_lProcesso:= .t.
	_lPD      := .f. 
			_cAgora:=U_fAgoraWF()
	_cMailComp := TRC13->C7_COMPRAD
	DbSelectArea("TRC13")
	While !Eof() .And. TRC13->C7_NUM == _cNumero 
		If !_lPD
			_lPD := .t. 
			CWFID:=TRC13->C7_WFID
			oProcess:= TWFProcess():New( "000005", "Pedidos não confirmados" )
			oProcess:NewVersion(.T.)
			oProcess:NewTask( "RELAÇÃO DE PDs s/ Confirmação do Fornecedor", "\WORKFLOW\HTML\ENAORESPONDIDO.HTM" )
			oHtml   := oProcess:oHTML
			/*** Preenche os dados do cabecalho ***/
			oHtml:ValByName( "CROWN" , SM0->M0_NOMECOM  )
       	    AAdd( (oHtml:ValByName( "t1.9"     )),TRC13->A2_NREDUZ )    	  // fornecedor
       	    AAdd( (oHtml:ValByName( "t1.10"     )), TRC13->A2_TEL)    	 // fornecedor telefone comercial
       	    AAdd( (oHtml:ValByName( "t1.11"     )), TRC13->C7_NUM)    	  // pedido
       	    AAdd( (oHtml:ValByName( "t1.1"     )), TRC13->C7_ITEM)    	  // item
       	    AAdd( (oHtml:ValByName( "t1.2"     )), TRC13->C7_PRODUTO)    	  // codigo
       	    AAdd( (oHtml:ValByName( "t1.3"     )), TRC13->C7_DESC1)    	  // descricao
       	    AAdd( (oHtml:ValByName( "t1.4"     )), TRC13->C7_UM)    	  // unidade
       	    AAdd( (oHtml:ValByName( "t1.5"     )), Transform(TRC13->C7_QUANT,"@E 999,999.99"))    	  // quantidade
       	    AAdd( (oHtml:ValByName( "t1.6"     )), Transform(TRC13->C7_PRECO,"@E 999,999.99"))    	  // unitario
       	    AAdd( (oHtml:ValByName( "t1.7"     )), Transform(TRC13->C7_TOTAL,"@E 999,999.99"))    	  // valor
       	    AAdd( (oHtml:ValByName( "t1.8"     )), DTOC(STOD(TRC13->C7_DATPRF )))    	  // data de entrega

           aArea:=GetArea()
           PswOrder(2)
           If PswSeek(_cMailComp)
             _cMailComp:=PswRet(1)[1][14]
           EndIf
           RestArea(aArea)
           IF Empty(Alltrim(_cMailComp)) 
	    		ConOut('SEM EMAIL '+_cNumero)
    			DbSelectArea("TRC13")
    			DbSkip()
    			Loop
		    Endif     
               cExec := " UPDATE " +RetSqlName('SC7')+" SET C7_CULTH2 = '"+_cAgora+"' "
           	   cExec += " WHERE C7_FILIAL = '"+TRC13->C7_FILIAL+"' "
           	   cExec += " AND   C7_ITEM    = '"+TRC13->C7_ITEM+"' "
           	   cExec += " AND   C7_NUM    = '"+TRC13->C7_NUM+"' "
           	   cExec += " AND   D_E_L_E_T_<> '*' "
           	   cExec += " AND   C7_WFID  = '"+TRIM(cWFID)+"' "	   
           	   TcSqlExec( cExec )
           	   TcSqlExec( "COMMIT" )
		    
			DbSelectArea("TRC13")
		EndIf
		DbSelectArea('TRC13')
		DbSkip()
		
	EndDo
	
	
	If _lPD
		_nStart ++
		ConOut('WPD :: ENVIANDO WF '+_cNumero+' PARA '+_cMailComp)
		oProcess:cTo      := _cMailComp

	    *---------------------------------------------------------------*
	    *Alterado por Fernando Avelar em 24/05/11 - Enviar copia oculta *
	    *---------------------------------------------------------------*
		oProcess:cBCC := GetMv("CE_WFCBCC")		   
	    *---------------------------------------------------------------*

/*  Luiz Cesar - 28/07/08 - Mudanca do titulo do e-mail
*/
		oProcess:cSubject := "Prazo de Entrega não confirmados pelo fornecedor!"
		oProcess:cCC:=nil
		oProcess:cBCC:=nil
		oProcess:Start()
		oProcess:Finish()		
	EndIf
 // Endif  
 		DbSelectArea('TRC13')
EndDo

If Select("TRC13") > 0
	DbSelectArea("TRC13")
	DbcloseArea("TRC13")
EndIf


If !_lProcesso
	ConOut('Nao Houve Processamento')
Else
	ConOut('E-Mails Enviados: '+Str(_nStart))
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MarcaBrw ³ Autor ³ Sergio Oliveira       ³ Data ³Dez/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Marcar as Solicitacoes as serem enviadas.                   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw05.prw                                                ³±±
±±³Adaptado por Valdir Faria - Inntecnet                        DEZ/2007  ³±±
±±³Uso       ³ Confirme_w13 para Rcomw13.prw                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MarcaBrw()

Local _cSelect := "", _cArqDBF := CriaTrab(Nil,.f.)
Private _lVai := .f.

DbSelectArea('TRC13')
DbGoTop()
If Eof()
	Aviso('Sem Dados','Nao ha Dados a Serem Enviados.',{'Ok'})
	Return(.f.)
EndIf

Copy To &_cArqDBF

Vai(_cArqDbf)

Return(_lVai)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Vai      ³ Autor ³ Sergio Oliveira       ³ Data ³Dez/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Exibe as informacoes para a selecao.                        ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw05.prw                                                ³±±
±±³Adaptado por Valdir Faria - Inntecnet                        Dez/2007  ³±±
±±³Uso       ³ Confirme_w13 para Rcomw13.prw                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Vai( pcDbf )

aRotina   := { { "Mark/Desmk"   ,'U_MarkD_w13()' , 0 , 4} }


   Aadd( aRotina, { "Reenvio", 'U_Conf_w13()' , 0 , 4} )


_aCampos  := {}
AADD(_aCampos,{"TROK"      ,"","  ",""})
AADD(_aCampos,{"C7_NUM"    ,"","Solicitacao",""})
AADD(_aCampos,{"C7_ITEM"   ,"","Item",""})
AADD(_aCampos,{"C7_PRODUTO","","Produto",""})
AADD(_aCampos,{"C7_DESC1" ,"","Descricao",""})
AADD(_aCampos,{"C7_DATPRF" ,"","Data Necessid",""})
AADD(_aCampos,{"C7_QUANT" ,"","Quantidade","@E 999,999.99"})

U_UsarDbf( pcDbf+GetDbExtension(), "TRC13" ) // Funcao esta no fonte Rcomw02


_xArqInd := Left(pcDbf, 7) + 'A'

IndRegua("TRC13",_xArqInd,"C7_NUM",,,"Indexando...")

lInvert   := .f.
cCadastro := "Selecao das Solicitações de Compras em Aberto"
_cMarca   := GetMark()
MarkBrow("TRC13","TROK",,_aCampos,.F.,_cMarca)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Confirme  ³ Autor ³ Sergio Oliveira       ³ Data ³Dez/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Enviar os dados Selecionados.                               ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw05.prw                                                ³±±
±±³Adaptado por Valdir Faria - Inntecnet                        Dez/2007  ³±±
±±³Uso       ³ Confirme_w13 para Rcomw13.prw                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Conf_w13(pcId)

DbSelectArea('TRC13')
DbGoTop()
ProcRegua(RecCount())

While !Eof()
	
	IncProc()
	
	If Empty(TRC13->TROK)
		DbSelectArea('TRC13')
		RecLock('TRC13',.f.)
		DbDelete()
		MsUnLock()
	Else
		_lVai := .t.
	EndIf
	
	DbSkip()
	
EndDo

If _lVai == .f.
	Aviso('Nao Houve Processamento','Selecione pelo menos um Item. Acesse novamente esta rotina.',{'Ok'})
EndIf

oMBrow := GetMBrowse()
oMBrow:End()

Return
***************************************************************************************************************
User Function MarkD_w13()
***************************************************************************************************************
aOp  := {"Todos","Atual","Cancelar"}
cTit := "Marcacao x Remarcacao"
cMsg := 'Escolha uma das Opcoes abaixo:'
nOp  := Aviso(cTit,cMsg,aOp)

DbSelectArea('TRC13')
Procregua(1)
IncProc('Estabelecendo Selecao...')
If nOp == 1      // Marcar/Desmarcar todos
	DbGoTop()
	While !Eof()
		RecLock('TRC13',.f.)
		If !Empty(TRC13->TROK)  // Esta Marcado. Desmarcar.
			Field->TROK := '  '
		Else                  // Nao esta Marcado. Marcar.
			Field->TROK := _cMarca
		EndIf
		MsUnLock()
		DbSkip()
	EndDo
ElseIf nOp == 2  // Marcar/Desmarcar somente o Atual
	RecLock('TRC13',.f.)
	If !Empty(TRC13->TROK)  // Esta Marcado. Desmarcar.
		Field->TROK := '  '
	Else                  // Nao esta Marcado. Marcar.
		Field->TROK := _cMarca
	EndIf
	MsUnLock()
Else             // Cancelar
	Return
EndIf

Return
