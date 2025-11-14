#INCLUDE "MDTA845.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 3 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTA845  ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para Retorno das Opcoes dos CheckLists Executados ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Objetivo  ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTA845()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Local GetList:={},i,nx
Local aCposAlter := {}, nI := 0
Local aPosCpo := {}
Local lRet := .F.   
  

If !NGCADICBASE("TBB_MODULO","A","TBB",.F.)

	If !NGCADICBASE("TJK_CODPLA","A","TJK",.F.)
		If !NGINCOMPDIC("UPDMDT38","TDGQ95")
			Return .F.
		Endif
	Endif

	Private oDlg3, oGet, cCodAnt, nnOPCA, nOk
	Private aRotina := MenuDef()
	Private aSize := MsAdvSize(,.f.,430), aObjects := {}
	Aadd(aObjects,{050,050,.t.,.t.})
	Aadd(aObjects,{020,020,.t.,.t.})
	Aadd(aObjects,{100,100,.t.,.t.})
	aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
	aPosObj := MsObjSize(aInfo, aObjects,.t.)

	ccALIAS := ALIAS()

	DbSelectArea("TJR")
	DbSetOrder(1)
	DbSeek(xFilial("TJR")+(cAliasCE)->TJU_ORDEM+(cAliasCE)->TJU_PLANO)

	cordem		:= TJR->TJR_CODORD
	cplano     	:= TJR->TJR_CODPLAN
	csequenc		:= TJR->TJR_SEQUEN
	ccodchk     := (cAliasCE)->TJU_CHKLIS

	DbSelectArea("TJM")
	DbSetOrder(1)
	If DbSeek(xFilial("TJM")+ccodchk) .and. !Empty((cAliasCE)->TJU_OK)

		If TJM->TJM_TIPOPC <> "1"

      		If TJM->TJM_TIPOPC = "2"
         	ctopcao  := STR0005 //"Exclusiva"
         	ltpopcao := "2"
      		Else
         		ctopcao := STR0002 //"Varias "
         		ltpopcao := "3"
      		Endif

      		cnomchk := substr(TJM->TJM_DESCHK,1,80)

	    	  M->TJV_RESPOS := SPACE(10)
    		  M->TJH_TIPRES := "2"
		      LEOPCAO       := .F.	
		      nOpcx:=3

		      DbSelectArea("TJN")
    
	      DbSetOrder(1)
    	  If DbSeek(xFilial("TJN")+ccodchk)

    	     nOpcx:=3
	         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	     //³ Montando aHeader                                             ³
	         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	     DbSelectArea("SX3")
	         DbSetOrder(2)
    	     nUsado:=0
        	 aHeader:={}

	         DbSeek("TJI_OK")
    	     nUsado:=nUsado+1
        	 AADD(aHeader,{ "  ",x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } )
	         DbSeek("TJH_OPCAO")
    	     nUsado:=nUsado+1
        	 AADD(aHeader,{ TRIM(x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,X3_VALID,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,.F.} )

	         DbSeek("TJN_DESOPC")
    	     nUsado:=nUsado+1
        	 AADD(aHeader,{ STR0003,x3_campo,x3_picture,x3_tamanho,x3_decimal,X3_VALID,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when} ) //"Descrição"

	         DbSeek("TJV_RESPOS")
    	     nUsado:=nUsado+1
        	 AADD(aHeader,{ STR0004,x3_campo,x3_picture,x3_tamanho,x3_decimal,"ValInf()",x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } ) //"Resposta"
	         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	     //³ Agrega no array aHeader os campos de Usuarios...     ³
        	 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	         If Len(aCposAlter) > 0
    	        DbSelectArea("SX2")
        	    DbSeek("TJV")

	            DbSelectArea("SX3")
    	        DbSetOrder(1)
        	    DbSeek("TJV")
            	While !Eof() .And. X3_ARQUIVO == "TJV"
	               IF X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .And. (Ascan(aCposAlter,AllTrim(X3_CAMPO))>0)
    	              nUsado++
        	          Aadd(aHeader,{TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,X3_TAMANHO,X3_DECIMAL,;
            	      X3_VALID, X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT})
	               EndIf
    	           DbSkip()
        	    End
	         EndIf

				//Inclui coluna de registro atraves de funcao generica
				ADHeadRec("TJV",aHeader)
				nUsado := nUsado + 2

			nOk     	:= aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TJI_OK" })
			nnOPCA  	:= aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TJH_OPCAO" })
			ndesOpc	:= aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TJN_DESOPC" })
			nRESPOS 	:= aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TJV_RESPOS" })

			DbSetOrder(1)

			DbSelectArea("TJN")
	       DbSetOrder(1)
			DbSeek(xFilial("TJN")+ccodchk)

        	 nCnt   := 0
	        nItens := 0

	         While !Eof() .And. TJN->TJN_FILIAL == xFilial("TJN") .And.;
				ccodchk == TJN->TJN_CODCHK
				nCnt := nCnt + 1
				Dbskip()
	         End

    	     If nCnt > 0
        	
            	aCols:=Array(nCnt,nUsado+1)

	            DbSelectArea("TJN")
    	        DbSetOrder(1)
        	    DbSeek(xFilial("TJN")+ccodchk)

            	nCnt := 0
	            nUsado:=0
    	        While !Eof() .And. TJN->TJN_FILIAL == xFilial("TJN") .And.;
        	       ccodchk == TJN->TJN_CODCHK

            	   nCnt := nCnt + 1
	               nUsado := nUsado + 1

	              //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	          //³ Montando aCols                                               ³
	              //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	           DbSelectArea("TJV")
        	       DbSetOrder(1)
	               DbSeek(xFilial("TJV")+cordem+cplano+ccodchk)
    	           cRes := " "
        	       While !Eof() .and. TJV->TJV_ORDEM == cOrdem .and.;
            	      TJV->TJV_PLANO == cPlano .and. TJV->TJV_CHKLIS == ccodchk

                	  If AllTrim(TJV->TJV_OPCAO) == AllTrim(TJN->TJN_CODOPC)
	                     cRes := TJV->TJV_RESPOS
    	              EndIf
        	          DbSelectArea("TJV")
            	      DbSkip()
	               End
    	           aCOLS[nCnt][nnOPCA] := TJN->TJN_CODOPC
        	       aCOLS[nCnt][nDesOpc] := TJN->TJN_DESOPC

	               aCOLS[nCnt][nOK] := SPACE(01)

    	           If TJN->TJN_TIPRES = "1"
        	          DbSelectArea("TJV")
            	      DbSetOrder(2)
                	  If DbSeek(xFilial("TJV")+cordem+ccodchk+TJN->TJN_CODOPC)
                    	 aCOLS[nCnt][nOK] := "X"
	                  Endif
    	           Endif

        	       If !Empty(cRes)
            	      aCOLS[nCnt][nOK] := "X"
                	  aCOLS[nCnt][nRESPOS] := cRes
	               Else
    	              aCOLS[nCnt][nRESPOS] := Space(10)
        	       EndIf

	               If Len(aCposAlter) > 0
    	              For nI := 1 To Len(aCposAlter)
        	             nPosCpo := Ascan(aHeader,{|x| AllTrim(x[2])==aCposAlter[nI]})
            	         Aadd(aPosCpo,{aCposAlter[nI],nPosCpo})
                	     aCOLS[nCnt][nPosCpo] := CriaVar(aCposAlter[nI])
	                  Next nI
    	           EndIf

	              	aCols[nCnt][Len(aHeader)-1] := "TJV"
					aCols[nCnt][Len(aHeader)] := TJV->(Recno())
        	       aCOLS[nCnt][Len(aHeader)+1] := .F.

	               nItens := nItens + 1
    	           lRefresh := .t.
        	       DbSelectArea( "TJN" )
            	   DbSkip()
	            End
    	     Endif

        	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	         //³ Variaveis do Rodape do Modelo 2                              ³
    	     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	         nLinGetD:=0
    	     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        	 //³ Titulo da Janela                                             ³
	         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	     cTitulo := STR0001 //"Retorno Opções CheckList"

	         cTudoOk  :="MDT845Tudo()"
    	     cLinhaOk :="MDT845LinOk()"

				nOPCAO := 0
				DEFINE MSDIALOG oDlg3 TITLE OemToAnsi(cTitulo) From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL
			
				@ 1.5,1		SAY OemToAnsi(STR0006) //"Ordem"
				@ 1.5,4.8		MSGET cordem When .f.
				@ 1.5,11   	SAY OemToAnsi(STR0007) //"Plano"
				@ 1.5,13.2  	MSGET cplano  When .f.
				@ 1.5,20  	SAY OemToAnsi(STR0008) //"Opcao"
				@ 1.5,22.4  	MSGET ctopcao When .f.
			
				@ 2.7,1   	SAY OemToAnsi(STR0009) //"CheckList"
				@ 2.7,4.8   	MSGET ccodchk  When .f.
				@ 2.7,11   	SAY OemToAnsi(STR0010) //"Nome"
				@ 2.7,13.2  	MSGET cnomchk When .f.
			
				oGet := MSGetDados():New(50,1,aSize[4],aSize[3],nOpcx,"MDT845LinOk","MDT845Tudo","",.F.,,,,nItens)

				
				ACTIVATE MSDIALOG oDlg3 ON INIT EnchoiceBar(oDlg3,{||nopcao:=1,If(!MDT845Tudo(),nOPCAO := 0,oDlg3:End())},{||oDlg3:End()})
			
				If nOPCAO == 1
					lRet := .T.
					DbSelectArea(cAliasOC)
					If DbSeek((cAliasCE)->TJU_CHKLIS)
						While !eof() .and. (cAliasOC)->TJN_CODCHK == (cAliasCE)->TJU_CHKLIS
							RecLock(AliasOC,.F.)
							DbDelete()
							MsUnLock(cAliasOC)
						
							DbSelectArea(cAliasOC)
							Dbskip(1)
						End
					Endif
				
					For nx := 1 to nItens
						If !empty(aCols[nx][nOK])
							DbSelectArea(cAliasOC)
							If !DbSeek(ccodchk+aCols[nx][nnOPCA])
								DbSelectArea("TJN")
								DbSetOrder(1)
								If DbSeek(xFilial("TJN")+ccodchk+aCols[nx][nnOPCA])
									DbSelectArea(cAliasOC)
									RecLock(cAliasOC,.T.)
									DbSelectArea("TJN")
									For i := 1 TO FCount()
										x   := "TJN->" + FieldName(i)
										y   := "(cAliasOC)->" + FieldName(i)
										Replace &y. with &x.
									Next i
								
									(cAliasOC)->TJN_RESPOS := aCols[nx][nRESPOS]
									(cAliasOC)->TJN_OK     := "XX"
								
									If Len(aCposAlter) > 0
										For nI := 1 To Len(aCposAlter)
											nPosCpo := Ascan(aHeader,{|x| AllTrim(x[2])==aCposAlter[nI]})
											(cAliasOC)->(FieldPut(FieldPos(aCposAlter[nI]),aCols[nx][nPosCpo]))
										Next nI
									Endif
									MsUnLock(cAliasOC)
								Endif
							Endif
						Endif
					Next
				Else
					RecLock("cAliasCE",.F.)
					(cAliasCE)->TJU_OK := " "
					MsUnLock(cAliasCE)
				Endif
	      Endif
	   Endif
	Else
	   DbSelectArea(cAliasOC)
	   DbSetOrder(1)
	   If DbSeek(ccodchk)
    	  While !Eof() .And. (cAliasOC)->TJN_CODCHK = ccodchk
        	 (cAliasOC)->TJN_RESPOS := Space(Len((cAliasOC)->TJN_RESPOS))
	         (cAliasOC)->TJN_OK     := Space(2)  
    	     Dbskip()
	      End
	   Endif
	Endif
	DbSelectArea(ccALIAS)	
Else 

	SGAA215()

Endif



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT845Tudo³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencia final                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Objetivo  ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT845Tudo()
Local yx
For yx := 1 to nItens
	dbSelectArea("TJN")
	dbSetOrder(1)
	If dbSeek(xFilial("TJN")+cCodChk+aCols[yx][nnOPCA])
		If !Empty(aCols[yx][nOK]) .and. TJN->TJN_TIPRES == "2" .and. Empty(aCols[yx][nRESPOS])
	     MsgInfo(STR0011+AllTrim(aCols[yx][nnOPCA]),STR0012) //"Informe a resposta do item "###"Atenção"
   	  Return .f.
	  	Endif
	EndIf
Next

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT845LinOk Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencia da linha                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Objetivo  ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MDT845LinOk
If n > nItens
   Return .f.
Endif
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ValOk    ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Marca,  desmarca consistencia de leitura de campos          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Objetivo  ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValOk
Local xx := 0
nn := n

If !Empty(aCols[nn][nOK])
    M->TJI_OK := space(1)
Else
    M->TJI_OK := "X"
Endif

aCols[nn][nOK] := M->TJI_OK
lRefresh := .t.
If ltpopcao = "2"
   If !Empty(M->TJI_OK)
      For xx := 1 to nItens
        If xx <> nn
           If !empty(aCols[xx][nOK])
              HELP(" ",1,"NGMUOPCEXC") //"Somente uma opcao podera ser marcada na etapa exclusiva.. "###"Atencao"

              M->TJI_OK := space(1)
              aCols[nn][nOK] := M->TJI_OK
              lRefresh := .t.
              n := nn
              Return .f.
           Endif
        Endif
      Next
   Else
	   DbSelectArea("TJN")
		DbSetOrder(1)
		If DbSeek(xFilial("TJN")+cCodChk)
      	If TJN->TJN_TIPRES == "2"
         	aCols[nn][nRESPOS] := Space(len(TJH->TJH_CONDIN))
	         lRefresh := .t.
   	   Endif
   	EndIf
   Endif
Else
	DbSelectArea("TJN")
	DbSetOrder(1)
	If DbSeek(xFilial("TJN")+cCodChk)
   	If Empty(M->TJI_OK) .and. TJN->TJN_TIPRES == "2"
      	aCols[nn][nRESPOS] := Space(len(TJH->TJH_CONDIN))
	      lRefresh := .t.
   	Endif
 	EndIf
Endif

ValInf()
Return .F.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValInf    ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia de leitura de campos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Objetivo  ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValInf
DbSelectArea("TJN")
DbSetOrder(1)
If DbSeek(xFilial("TJN")+ccodchk+aCols[n][2])
	If TJN->TJN_TIPRES == "1" .or.  Empty(aCols[n][nOK]) .and. TJN->TJN_TIPRES == "2"
	   Return .f.
	EndIf
Endif
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef  ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Utilizacao de Menu Funcional.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina :=	{{ STR0013, "AxPesqui" , 0 , 1},; //"Pesquisar"
                   { STR0014,"NGCAD02"  , 0 , 2},; //"Visualizar"
                   { STR0015,   "MDTA845"  , 0 , 3}} //"Incluir"

Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   MDT845Inf  ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para validar o GetDados.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT845Inf()

dbSelectArea("TJN")
dbSetOrder(1)
dbSeek(xFilial("TJN")+(cAliasCE)->TJU_CHKLIS+aCols[n][nnOPCA])

If Empty(aCols[n][nOK]) .Or. TJN->TJN_TIPRES == "1"
   Return .F.
Endif

Return .T.
