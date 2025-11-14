#include "PROTHEUS.CH"
#include "QIEXFUN.CH"

#define  Confirma 1
#define  Redigita 2
#define  Abandona 3

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ QIEXFUN  ³ Autor ³ Vera Lucia S. Simoes  ³ Data ³ 18/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ STR		 ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Paulo Emidio³17/07/00³------³ Retirada da funcao QIEXDEER.			  ³±±
±±³Paulo Emidio³17/07/00³------³ Criacao da Funcao qRetApeNom.	          ³±±
±±³Paulo Emidio³20/09/00³------³ Remocao da funcao QE_CHKSIX().		  	  ³±±
±±³Cleber Souza³20/05/03³------³ Alteração na rotina qAtuPlAmEn para que a³±±
±±³            ³        ³------³ mesma identifique notas de Dev./Benef.   ³±±
±±³            ³        ³------³ e geração da tabela QF6 (Prod x Cliente) ³±±
±±³            ³        ³------³ Alteração na rotina qComMovPAE para que a³±±
±±³            ³        ³------³ mesma identifique notas de Dev./Benef.   ³±±
±±³            ³        ³------³ e geração da tabela QF6 (Prod x Cliente) ³±±
±±³Cleber Souza³06/08/03³------³ Criacao da funcao QAtuShelf().		  	  ³±±
±±³Cleber Souza³07/08/03³------³ Criacao da funcao QJustTxt().		  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIEXDeFo ³ Autor ³ Vera Lucia S. Simoes  ³ Data ³ 05/06/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra a Razao Social/Nome Reduzido do Fornecedor          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIEXDeFo(ExpC1,ExpC2,ExpN1)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Fornecedor                               ³±±
±±³          ³ ExpC2 = Loja do Fornecedor                                 ³±±
±±³          ³ ExpN1 = 1 para Razao Social                                ³±±
±±³          ³         2 para Nome Reduzido                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIEXDeFo(cFor, cLojFor, nTipo)

Local cNome 

nTipo := Iif(nTipo==NIL,2,nTipo)
SA2->(dbSetOrder(1))

If cLojFor <> NIL
	SA2->(dbseek(xFilial("SA2")+cFor+cLojFor))
Else
	SA2->(dbseek(xFilial("SA2")+cFor))
EndIf	
cNome := Iif(nTipo==1,SA2->A2_NOME,SA2->A2_NREDUZ)
Return(cNome)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIEXDePr ³ Autor ³ Vera Lucia S. Simoes  ³ Data ³ 05/06/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra a Descricao do Produto (ultima revisao) do QE6      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIEXDePr(ExpC1,ExpN1)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Produto                                  ³±±
±±³          ³ ExpN1 = Tamanho da Descricao                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QIEXDePr(cPro, nTam)

nTam := If(nTam==NIL,Space(TamSX3("QE6_DESCPO")[1]),nTam)

QE6->(dbSetOrder(1))
QE6->(dbseek(xFilial("QE6") + cPro))
Return(QE6->QE6_DESCPO)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIEXDeEn ³ Autor ³ Vera Lucia S. Simoes  ³ Data ³ 05/06/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Ensaio                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIEXDeEn(ExpC1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Ensaio                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QIEXDeEn(cEns)
Local cRet := Space(TamSX3("QEH_ENSAIO")[1])

QE1->(dbSetOrder(1))
If QE1->(dbseek(xFilial("QE1") + cEns))
	cRet := QE1->QE1_DESCPO
Endif	
Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIEXDeGr ³ Autor ³ Vera Lucia S. Simoes  ³ Data ³ 09/06/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Grupo de Produtos                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIEXDeGr(ExpC1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Grupo de Produtos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QIEXDeGr(cGrupo)
Local cRet := Space(TamSX3("QE3_DESCRI")[1])
                                                 
QE3->(dbSetOrder(1))
If QE3->(dbseek(xFilial("QE3") + cGrupo))
	cRet := QE3->QE3_DESCRI
Endif
Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FQIE_USR ³ Autor ³ Marcos Cesar		    ³ Data ³ 28/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Pendencia das Permissoes de Uso e Follow-up NNCs  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FQIE_USR()
Local aPermissao  := {}
Local lItem		  := .F.
Local nCount	  := 0
Local nCount1	  := 0
Local nA		  := 0
Local nOrdQF3	  := QF3->(IndexOrd())
Local nOrdQF2	  := QF2->(IndexOrd())
Local lReDemPU	  := .F.
Local lReDemFN	  := .F.
Local aUsuQie     := QA_Usuario()
Local cMatCod := aUsuQie[3]
Local aArea := GetArea()

dbSelectArea("SXB")
dbSetOrder(1)
If (SXB->(DbSeek("QEE   " + "6")))
	If Alltrim(Upper(SXB->XB_CONTEM)) == 'QAXIDIOMA("QEE->QEE_DESCPO","QEE->QEE_DESCIN","QEE->QEE_DESCES")' 
		RecLock("SXB",.F.)
		Dbdelete()
		Msunlock()
	Endif	
EndIf

RestArea(aArea)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ P.U.:                                                  ³
//³ Seleciona as PUs com status Em aberto. Se o Usuario da ³
//³ Qualidade ou os Destinatarios tiverem sido demitidos,  ³
//³ eles deverao ser substituidos. Isto devera ser feito   ³
//³ na opcao Transferencia de Pendencias, no menu Miscela- ³
//³ nea, por uma pessoa com nivel de acesso devido.        ³
//³ Se existir uma PU aberta que o emissor tiver sido demi-³
//³ tido, nao troca, porque fica como historico da PU.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
QF3->(dbSetOrder(1))

dbSelectArea("QF2")
dbSetOrder(1)
dbSeek(xFilial("QF2"))

While !Eof() .And. QF2_FILIAL == xFilial("QF2")

	If QF2->QF2_STATUS == "E"	// Pu com status Em Aberto
	   	// Verifica se o Usuario da Qualidade esta demitido
		QAA->(dbSetOrder(1))
   		If 	QAA->(dbSeek(QF2->QF2_FILQLD+QF2->QF2_MATQLD)) .And. ;
   			! QA_SitFolh()
   			lReDemPU := .T.	
   			Exit
   		Else
   			// Verifica se os Destinatarios desta PU estao demitidos
  			If QF3->(dbSeek(xFilial("QF3")+QF2->QF2_FORNEC+QF2->QF2_LOJFOR+;
  						QF2->QF2_PRODUT+DtoS(QF2->QF2_DTENTR)+QF2->QF2_LOTE+;
  						QF2->QF2_NUMERO))
  					While QF3->QF3_FILIAL+QF3->QF3_FORNEC+QF3->QF3_LOJFOR+;
  							QF3->QF3_PRODUT+DtoS(QF3->QF3_DTENTR)+QF3->QF3_LOTE+;
  							QF3->QF3_NUMERO == xFilial("QF3")+QF2->QF2_FORNEC+;
  							QF2->QF2_LOJFOR+QF2->QF2_PRODUT+DtoS(QF2->QF2_DTENTR)+;
  							QF2->QF2_LOTE+	QF2->QF2_NUMERO .And. !QF3->(Eof())

					// Se o destinatario nao tiver dado laudo
					If QF3->QF3_STATUS == "E"
						QAA->(dbSetOrder(1))
	   					If 	QAA->(dbSeek(QF3->QF3_FILMAT+QF3->QF3_MAT)) .And. ;
   							! QA_SitFolh()
	   						lReDemPU := .T.	
   							Exit
   						EndIf	
   					EndIf	
   					QF3->(dbSkip())
   				EndDo	
			EndIf
		EndIf	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existem Pendencias para o Usuario Qual. (laudo) para Baixar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If GetMv("MV_QELAUSQ") == "S" .And.;
			 QF2->QF2_STATUS == "P" .And. !lReDemPU
   	// Verifica se o Usuario da Qualidade esta demitido
		QAA->(dbSetOrder(1))
   		If 	QAA->(dbSeek(QF2->QF2_FILQLD+QF2->QF2_MATQLD)) .And. ;
   			! QA_SitFolh()
   			lReDemPU := .T.	
   			Exit
		EndIf
	EndIf
	
	dbSelectArea("QF2")
	dbSkip()
EndDo
   
If lReDemPU
	MessageDlg(STR0001+STR0006,,2)	//"Ha responsaveis demitidos associados a Equipes de Follow-up." #### "Execute a Transferencia de Pendencias, no menu Atualizacoes (Responsaveis) no ambiente de Inspeção de Entradas."
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Follow-up de NNCs:                                     ³
//³ Verifica o arquivo de associacao de Responsaveis a     ³
//³ Equipes de Follow-up (QE5), e se algum foi demitido,   ³
//³ deve ser substituido.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
QAA->(dbSetOrder(1))

QE5->(dbSetOrder(1))
QE5->(dbSeek(xFilial("QE5")))
While !QE5->(Eof())
	// Verifica se o Responsavel associado a equipe esta demitido
  	If 	QAA->(dbSeek(QE5->QE5_FILRES+QE5->QE5_RESPON)) .And. ;
  		! QA_SitFolh()
  		lReDemFN := .T.	
  		Exit
  	EndIf
  	QE5->(dbSkip())	
EndDo
   
If lReDemFN
	MessageDlg(STR0005 + STR0006,,2)	// "Ha responsaveis demitidos associados a Equipes de Follow-up."
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existem Pendencias como Destinatario para Baixar ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QF3")
dbSetOrder(4)
dbSeek(cFilAnt + cMatCod)

While !Eof() .And. cFilAnt + cMatCod == QF3->QF3_FILMAT + QF3->QF3_MAT
	If QF3->QF3_PENDEN == "S"
		nCount := nCount + 1

		Aadd(aPermissao, { QF3->QF3_FORNEC, QF3->QF3_LOJFOR, QF3->QF3_PRODUT,;
							Dtos(QF3->QF3_DTENTR), QF3->QF3_LOTE })
	EndIf

	dbSelectArea("QF3")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existem Pendencias como Usuario Qual. (laudo) para Baixar ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMv("MV_QELAUSQ") == "S"
	dbSelectArea("QF2")
	dbSetOrder(4)
	dbSeek(cFilAnt + cMatCod)
	
	While !Eof() .And. cFilAnt + cMatCod == QF2->QF2_FILQLD + QF2->QF2_MATQLD
		If QF2->QF2_STATUS == "P"
			nCount := nCount + 1
	
			Aadd(aPermissao, { QF2->QF2_FORNEC, QF2->QF2_LOJFOR, QF2->QF2_PRODUT,;
								Dtos(QF2->QF2_DTENTR), QF2->QF2_LOTE })
		EndIf
	
		dbSelectArea("QF2")
		dbSkip()
	EndDo
EndIf
		
// Se existir pendencias para o usuario, pergunta se quer visualizar
If nCount > 0
	lItem := MsgYesNo(OemToAnsi(StrTran(STR0002,"%n",StrZero(nCount,2))),OemToAnsi(STR0003))     //"Existem %n Pendˆncias para vocˆ. Deseja Selecion -las agora?" ### "AVISO"
EndIf

// Volta os orders originais
QF2->(dbSetOrder(nOrdQF2))
QF3->(dbSetOrder(nOrdQF3))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe as Pendencias ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lItem
	Qiea310(aPermissao)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ver. se existem Permissoes Uso Encerradas (que o usuario seja emissor) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPermissao := {}
lItem 	  := .F.
nCount1	  := 0

dbSelectArea("QF2")
dbSetOrder(3)
dbSeek(cFilAnt + cMatCod)

While !Eof() .And. cFilAnt + cMatCod == QF2->QF2_FILMAT + QF2->QF2_MAT
	If QF2->QF2_ENCERR == "S"
		nCount1 := nCount1 + 1

		Aadd(aPermissao, { QF2->QF2_FORNEC, QF2->QF2_LOJFOR, QF2->QF2_PRODUT,;
							Dtos(QF2->QF2_DTENTR), QF2->QF2_LOTE })
	EndIf

	dbSelectArea("QF2")
	dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ver. se existem Permissoes Uso Encerradas (que o usuar. seja Us. Qual.)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QF2")
dbSetOrder(4)
dbSeek(cFilAnt + cMatCod)

While !Eof() .And. cFilAnt + cMatCod == QF2->QF2_FILQLD + QF2->QF2_MATQLD
	If QF2->QF2_ENCQLD == "S"
		nCount1 := nCount1 + 1

		Aadd(aPermissao, { QF2->QF2_FORNEC, QF2->QF2_LOJFOR, QF2->QF2_PRODUT,;
							Dtos(QF2->QF2_DTENTR), QF2->QF2_LOTE })
	EndIf

	dbSelectArea("QF2")
	dbSkip()
EndDo

If nCount1 > 0
	lItem := MsgYesNo(OemToAnsi(StrTran(STR0004,"%n",StrZero(nCount1,2))),OemToAnsi(STR0003))  //"Existem Permissoes de Uso Encerradas p/ vocˆ. Deseja Visualiz -las agora?" ### "AVISO"
EndIf

dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe as Pendencias ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lItem
	Qiea310(aPermissao)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retira a Pendencia p/ a Permissao de Uso Encerrada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nA := 1 To Len(aPermissao)
		dbSelectArea("QF2")
		dbSetOrder(1)
		dbSeek(xFilial("QF2") + aPermissao[nA][1] + aPermissao[nA][2] +;
			aPermissao[nA][3] + aPermissao[nA][4] + aPermissao[nA][5])

		While QF2->QF2_FILIAL		 == xFilial()			 .And.;
				QF2->QF2_FORNEC		 == aPermissao[nA][1] .And.;
				QF2->QF2_LOJFOR		 == aPermissao[nA][2] .And.;
				QF2->QF2_PRODUT		 == aPermissao[nA][3] .And.;
				Dtos(QF2->QF2_DTENTR) == aPermissao[nA][4] .And.;
				QF2->QF2_LOTE			 == aPermissao[nA][5] .And. !Eof()

			// Baixa pendencia de Encerramento das PUs do Emissor
			If QF2->QF2_ENCERR == "S" .And.;
					cFilAnt+cMatCod == QF2->QF2_FILMAT+QF2->QF2_MAT
				RecLock("QF2", .F.)
				QF2->QF2_ENCERR := "N"
				MsUnLock()
			EndIf
			
			// Baixa pendencia de Encerramento das PUs do Usuario Qualidade
			If QF2->QF2_ENCQLD == "S" .And.;
					cFilAnt+cMatCod == QF2->QF2_FILQLD + QF2->QF2_MATQLD
				RecLock("QF2", .F.)
				QF2->QF2_ENCQLD := "N"
				MsUnLock()
			EndIf

			dbSkip()
		End
	Next nA
EndIf

Return(nCount+nCount1)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIEXLdLU ³ Autor ³ Vera Lucia S. Simoes  ³ Data ³ 19/10/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna se o Laudo tem Categoria Liberado Urgente          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIEXLdLU(ExpC1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Laudo                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIEXLdLU(cLaudo)
Local lRet		:= .F.
Local nOrdQED	:= QED->(IndexOrd())

QED->(dbSetOrder(1))
QED->(dbSeek(xFilial("QED")+cLaudo))
If QED->QED_CATEG == "4"	// Liberado Urgente
	lRet := .T.
EndIf
QED->(dbSetOrder(nOrdQED))
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QieAmoIni³ Autor ³ Paulo Emidio de Barros³ Data ³ 21/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a Entrada a Inspecionar e Amostra Inicial 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QieAmoIni(EXPC1,EXPC2,EXPC3,EXPC4,EXPC5)					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Codigo do Fornecedor								  ³±±
±±³          ³ EXPC2 = Loja do Fornecedor								  ³±±
±±³          ³ EXPC3 = Codigo do Produto								  ³±±
±±³          ³ EXPC4 = Identificador invertido da Entrada a Inspecionar   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPL1 = .T. = Amostra Inicial, .F. = Amostra Normal        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QieAmoIni(cFornece,cLoja,cProduto,cIdeInv)
Local nQtdEnt  := 0
Local aAreaAnt := GetArea()
Local aAreaQEK := QEK->(GetArea())
Local lRetorno := .T.                              
Local cSeek    := ""

dbSelectArea("QEK") 
dbSetOrder(2)
If dbSeek(xFilial("QEK")+cFornece+cLoja+cProduto+cIdeInv)         
    cSeek   := QEK_FILIAL+QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+QEK_REVI
    While !Eof() .And. cSeek ==;
    	(QEK_FILIAL+QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+QEK_REVI)
    	If nQtdEnt > 1		
    		Exit   
		Elseif QEK->QEK_VERIFI == 1
	  	 	nQtdEnt++             
  	 	EndIf
	 	dbSkip()
	EndDo    	
EndIf                 

If nQtdEnt > 1
    lRetorno := .F.
EndIf
	
RestArea(aAreaQEK)
RestArea(aAreaAnt)
Return(lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QieSkpTst ³ Autor ³Paulo Emidio de Barros ³ Data ³17/01/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o ensaio selecionado no Laboratorio corrente,  ³±±
±±³			 ³ sera aplicado o Skip-Teste (Individual/Grupo)			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QieSkpTst(EXPC1,EXPC2,EXPC3,EXPC4,EXPD1,EXPC5)			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Codigo do Fornecedor 							  ³±±
±±³	 	     ³ EXPC2 = Loja do Fornecedor								  ³±±
±±³	 		 ³ EXPC3 = Codigo do Produto 								  ³±±
±±³	 		 ³ EXPC4 = Ensaio Corrente 									  ³±±
±±³	 		 ³ EXPD1 = Data da Entrada do Material 						  ³±±
±±³	 		 ³ EXPC5 = Numero do Lote	 								  ³±±
±±³	 		 ³ EXPL1 = Indica se o retorno do status do Skip-Teste sera   ³±±
±±³	 		 ³         abreviado.									      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPC1 = "Inspecionar"/"Certificar"/"N/A"					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QieSkpTst(cFornece,cLoja,cProduto,cEnsaio,dEntrada,cLote,lAbrev,cNiseri,cTipoNF)
Local cRetorno := "N/A"
Local cGrupo   := ""
Local cSeek    := ""
Local nOrdem   := 0
Local cNotaF   := SubStr(cNiseri,1,TamSX3("QEK_NTFISC")[1])
Local cSeriNF  := SubStr(cNiseri,TamSX3("QEK_NTFISC")[1]+1,TamSX3("QEK_SERINF")[1])
Local cIteNF   := SubStr(cNiseri,TamSX3("QEK_NTFISC")[1]+TamSX3("QEK_SERINF")[1]+1,TamSX3("QEK_ITEMNF")[1])

Default lAbrev := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa por Grupo 												³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QEA->(dbSetOrder(2))
If QEA->(dbSeek(xFilial("QEA")+cProduto))
	cGrupo := QEA->QEA_GRUPO
EndIf

QEH->(dbSetOrder(1))
If QEH->(dbSeek(xFilial("QEH")+cFornece+cLoja+cProduto+cEnsaio))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a Entrada existe no historico, ‚ porque ‚ p/ inspecionar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSeek   := xFilial("QEY")+cFornece+cLoja+cProduto+cNotaF+cSeriNF+cIteNF+cTipoNF+dTos(dEntrada)+cLote+cEnsaio
	nOrdem := 4
	QEY->(dbSetOrder(nOrdem))
	If QEY->(dbSeek(cSeek))
		If lAbrev
			cRetorno := "INS"
		Else
			cRetorno := OemToAnsi(STR0007) //"Inspecionar"
		EndIf	
	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe o controle ou o contador ‚ menor 	    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QEN->(dbSetOrder(1))
		If QEN->(dbSeek(xFilial("QEN")+cFornece+cLoja+cProduto+cEnsaio))
			If QEN->QEN_CONTAD > QEH->QEH_SKPTES		
				If lAbrev 
					cRetorno := "INS"
				Else	
					cRetorno := OemToAnsi(STR0007) //"Inspecionar"
				EndIf	
			Else	 
				If lAbrev 
					cRetorno := "CER"					
				Else	
					cRetorno := OemToAnsi(STR0008) //"Certificar"
				EndIf	
			EndIf
		Else         
			If lAbrev 
				cRetorno := "INS"
			Else
				cRetorno := OemToAnsi(STR0007) //"Inspecionar"
			EndIf	
		EndIf			
	EndIf
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe skip-teste por grupo definido 			³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	QEI->(dbSetOrder(1))
	If QEI->(dbSeek(xFilial("QEI")+cFornece+cLoja+cGrupo+cEnsaio))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se a Entrada existe no historico, ‚ porque ‚ p/ inspecionar ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSeek   := xFilial("QEZ")+cFornece+cLoja+cProduto+cNotaF+cSeriNF+cIteNF+cTipoNF+cLote+cEnsaio
		nOrdem := 3
		QEZ->(dbSetOrder(nOrdem))
		If QEZ->(dbSeek(xFilial("QEZ")+cFornece+cLoja+cGrupo+dTos(dEntrada)+cLote+cEnsaio))
			If lAbrev 
				cRetorno := "INS"
			Else
				cRetorno := OemToAnsi(STR0007) //"Inspecionar"
			EndIf	
		Else

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe o controle ou o contador ‚ menor		    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If QEO->(dbSeek(xFilial("QEO")+cFornece+cLoja+cGrupo+cEnsaio))
				If QEO->QEO_CONTAD > QEI->QEI_SKPTES
					If lAbrev 
						cRetorno := "INS"
					Else
						cRetorno := OemToAnsi(STR0007) //"Inspecionar"
					EndIf	
				Else                    
					If lAbrev 
						cRetorno := "CER"
					Else
						cRetorno := OemToAnsi(STR0008) //"Certificar"
					EndIf
				EndIf
			Else    
				If lAbrev
					cRetorno := "INS"
				Else
					cRetorno := OemToAnsi(STR0007) //"Inspecionar"
				EndIf	
			EndIf                                          
		EndIf                                                                        
	EndIf
EndIf

Return(cRetorno)
                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³qAtuPlAmEn³ Autor ³Paulo Emidio de Barros ³ Data ³17/01/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aplica o Plano de Amostragem por Ensaios					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QAtuPlAmEn(EXPC1,EXPC2,EXPC3,EXPC4,EXPC5,EXPC6,EXPN1)	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Codigo do Fornecedor 							  ³±±
±±³	 	     ³ EXPC2 = Loja do Fornecedor								  ³±±
±±³	 		 ³ EXPC3 = Codigo do Produto 								  ³±±
±±³	 		 ³ EXPC4 = Revisao do Produto							 	  ³±±
±±³	 		 ³ EXPC5 = Chave da Entrada a Inspecionar 	  				  ³±±
±±³	 		 ³ EXPC6 = Tamanho da Amostra a Inspecionar					  ³±±
±±³	 		 ³ EXPC1 = Tipo da Nota Fiscal								  ³±±
±±³	 		 ³ EXPN1 = 1 = Inclui										  ³±±
±±³	 		 ³         2 = Exclui										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAQIE													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function qAtuPlAmEn(cFornece,cLoja,cProduto,cRevi,cChave,cTamAmo,cTipoNF,nOpcao)
Local nAce11    := 0
Local nRej11    := 0
Local nTamA11   := 0
Local nAce12    := 0
Local nRej12    := 0
Local nTamA12   := 0
Local cCondicao := ""
Local cTabela   := ""
Local cAlias    := ""
Local cCodNorma := ""
Local aAmostra  := {}

//Tratamento p/ o cliente Laboris
If cTipoNF$'BD'                                 
   cCondicao := "QF6_CLIENT+QF6_LOJCLI+QF6_PRODUT+QF6_REVI"
   cTabela   := "QF6"
   cAlias    := "QF6->QF6_"
Else
   cCondicao := "QF4_FORNEC+QF4_LOJFOR+QF4_PRODUT+QF4_REVI"
   cTabela   := "QF4"
   cAlias    := "QF4->QF4_"
EndIf

dbSelectArea(cTabela)
dbSetOrder(1)
dbSeek(xFilial(cTabela)+cFornece+cLoja+cProduto+cRevi,.T.)
While !Eof() .And. &(cAlias+"FILIAL") == xFilial(cTabela) .And.;
	(cFornece+cLoja+cProduto+cRevi) == &cCondicao
	
	If !Empty(&(cAlias+"PLAMO"))

		cCodNorma := QA_Plano(&(cAlias+"TIPAMO"))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Realiza a atualizacao do Plano de Amostragem por Ensaios	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nOpcao == 1) 
		       
			//Retorna a Amostra, Aceite e Rejeite, basendo-se na codificacao do Plano de Amostragem selecionado
			aAmostra := Qep_RetAmostra(&(cAlias+"TIPAMO"),&(cAlias+"PLAMO"),&(cAlias+"NIVEL") ,&(cAlias+"NQA"),cTamAmo,"QEK_TAMAMO",.F.)
		                                             
		    If &(cAlias+"TIPAMO") == "3" //Plano Interno                  
		    	//Obtem somente a primeira sequencia do Plano de Amostragem
		    	nTamA11  := aAmostra[1,3] 
				nAce11   := aAmostra[1,1]
				nRej11   := aAmostra[1,2]
				nTamA12  := aAmostra[1,6]
				nAce12   := aAmostra[1,4]
			  	nRej12   := aAmostra[1,5]
			Else	   
		    	nTamA11  := aAmostra[1]
				nAce11   := aAmostra[2]
				nRej11   := aAmostra[3]
				nTamA12  := aAmostra[4]
				nAce12   := aAmostra[5]
			  	nRej12   := aAmostra[6]
		    EndIf
		   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o Plano de Amostragem por Ensaio						³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("QF5")
			dbSetorder(2)
			If dbSeek(xFilial("QF5")+&(cAlias+"ENSAIO")+cChave)
			   	RecLock("QF5",.F.)                                                  
			Else
				RecLock("QF5",.T.)
			EndIf               
			QF5->QF5_FILIAL := xFilial("QF5")    
			QF5->QF5_FORNEC := cFornece
			QF5->QF5_LOJFOR := cLoja
			QF5->QF5_PRODUT := cProduto
			QF5->QF5_REVI   := cRevi
			QF5->QF5_CHAVE  := cChave
			QF5->QF5_ENSAIO := &(cAlias+"ENSAIO")
			QF5->QF5_TAMA1  := nTamA11
			QF5->QF5_ACEI1  := nAce11
			QF5->QF5_REJEI1 := nRej11
			QF5->QF5_TAMA2  := nTamA12
			QF5->QF5_ACEI2  := nAce12
			QF5->QF5_REJEI2 := nRej12
			QF5->QF5_TIPO   := cTipoNF
		    MsUnlock()
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Realiza a exclusao do Plano de Amostragem por Ensaios		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (nOpcao == 2)

			dbSelectArea("QF5")
			dbSetorder(2)
			If dbSeek(xFilial("QF5")+&(cAlias+"ENSAIO")+cChave)
				RecLock("QF5",.F.)
				dbDelete()
				MsUnLock()
			EndIf	
					
		EndIf
		
	EndIf
	    
	dbSelectArea(cTabela)
	dbSetorder(1)
	dbSkip()	 
	
EndDo	

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QComMovPAE³ Autor ³Paulo Emidio de Barros ³ Data ³04/04/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibiliza o Plano de Amostragem por Ensaios de acordo  ³±±
±±³			 ³ com a nova revisao do Produto x Fornecedor. 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QComMovPAE(cProduto,cRevAtu,aEnsAtu,lDelPAE,nOpc)		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Codigo do Produto								  ³±±
±±³	 	     ³ EXPC2 = Revisao atual do Produto							  ³±±
±±³	 	     ³ EXPA1 = Vetor contendo os ensaios da Revisao atual		  ³±±
±±³	 	     ³ EXPL1 = Indica se os Planos de Amostragens associados serao³±±
±±³	 	     ³ 		   excluidos sem critica.							  ³±±
±±³	 	     ³ EXPN1 = 1 = Inclui										  ³±±
±±³	 	     ³ 		   2 = Exclui										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nulo														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAQIE													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QComMovPAE(cProduto,cRevAtu,aEnsAtu,lDelPAE,nOpc)
Local aAreaAnt   := GetArea()
Local nIniEns    := 0
Local cRevAnt    := ""
Local aRegistro  := {}
Local lContinua    
Local nY
Local cTab1      := ""
Local cCam1      := ""
Local cTab2      := ""
Local cCam2      := ""           
Local cPesq      := ""

lDelPAE := If(lDelPAE==NIL,.F.,lDelPAE)

//Armazena a revisao Anterior do Produto
cRevAnt := QieRevAnt(cProduto,cRevAtu)

If nOpc == 1 //Inclusao

	For nY:=1 to 2
		
		If nY==1
			cTab1 := "SA5"
			cCam1 := "SA5->A5_"
			cTab2 := "QF4"
			cCam2 := "QF4->QF4_"
			cPesq := "SA5->A5_FORNECE+SA5->A5_LOJA"
		Else
			cTab1 := "SA7"
			cCam1 := "SA7->A7_"
			cTab2 := "QF6"
			cCam2 := "QF6->QF6_"
			cPesq := "SA7->A7_CLIENTE+SA7->A7_LOJA"
		EndIf
		
		dbSelectArea(cTab1)
        dbSetOrder(2)
		dbSeek(xFilial(cTab1)+cProduto)
		While &(cCam1+"FILIAL") == xFilial(cTab1) .And. (&(cCam1+"PRODUTO") == cProduto)
			
			For nIniEns := 1 to Len(aEnsAtu)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava a especificacao, somente se nao houver Entradas com o ³
				//³ Plano de Amostragem associado ao ensaio na revisao corrente.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRegistro := Array(&(cTab2+"->(fCount())"))
					
				//Pesquisa a revisao anterior da Especificacao do Produto
				dbSelectArea(cTab2)
				dbSetOrder(3)
				If dbSeek(xFilial(cTab2)+cProduto+cRevAnt+aEnsAtu[nIniEns,1]+&(cPesq))
						
					//Armazena o registro do ensaio na revisao anterior
					Aeval(aRegistro,{|x,y|aRegistro[y]:=&(cTab2+"->"+FieldName(y))})
						
					//Pesquisa a revisao atual da Especificacao do Produto
					dbSelectArea(cTab2)
					dbSetOrder(3)
					If !dbSeek(xFilial(cTab2)+cProduto+cRevAtu+aEnsAtu[nIniEns,1]+&(cPesq))
							
						RecLock(cTab2,.T.)
						Aeval(aRegistro,{|x,y|FieldPut(FieldPos(FieldName(y)),aRegistro[y])})
							
						//Grava a revisao atual
						&(cCam2+"REVI") := cRevAtu
						MsUnLock()
					Else
						If aEnsAtu[nIniEns,2] //marcado para exclusao
							RecLock(cTab2,.F.)
							&(cTab2+"->(dbDelete())")
							MsUnLock()
						EndIf
					EndIf
						
				EndIf
					
			Next nIniEns
			
			dbSelectArea(cTab1)
            dbSkip()
		EndDo
	Next nY
	
ElseIf nOpc == 2 //Exclusao
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclue somente se nao houver Entradas associadas ao Plano de³
	//³ Amostragem por ensaios.										³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	For nY:=1 to 2
		
		If nY==1
			cTab1 := "SA5"
			cCam1 := "SA5->A5_"
			cTab2 := "QF4"
			cCam2 := "QF4->QF4_"
			cPesq := "SA5->A5_FORNECE+SA5->A5_LOJA"
		Else
			cTab1 := "SA7"
			cCam1 := "SA7->A7_"
			cTab2 := "QF6"
			cCam2 := "QF6->QF6_"
			cPesq := "SA7->A7_CLIENTE+SA7->A7_LOJA"
		EndIf
		
		dbSelectArea(cTab2)
		dbSetOrder(3)
		If dbSeek(xFilial(cTab2)+cProduto+cRevAtu)
			
			lContinua := .T.
			
			If cTab1 == "SA5"
				//Verifica o Historico referente as Notas Fiscais do Tipo Normal
				QF5->(dbSetOrder(5))
				If QF5->(dbSeek(xFilial("QF5")+&(cCam2+"PRODUT")+&(cCam2+"REVI")+"N"))
					If !lDelPAE
						lContinua := .F.
					EndIf
				EndIf
				
			Else
				//Verifica o Historico referente as Notas Fiscais do Tipo Devolucao
				QF5->(dbSetOrder(5))
				If QF5->(dbSeek(xFilial("QF5")+&(cCam2+"PRODUT")+&(cCam2+"REVI")+"D"))
					If !lDelPAE
						lContinua := .F.
					EndIf
				EndIf                                                                   
				
				//Verifica o Historico referente as Notas Fiscais do Tipo Beneficiamento
				If QF5->(dbSeek(xFilial("QF5")+&(cCam2+"PRODUT")+&(cCam2+"REVI")+"B"))
					If !lDelPAE
						lContinua := .F.
					EndIf
				EndIf
			EndIf
			
			While lContinua .And. &(cTab2+"->(!Eof())") .And. &(cCam2+"FILIAL") == xFilial(cTab2) .And.;
				&(cCam2+"PRODUT")+&(cCam2+"REVI") == (cProduto+cRevAtu)
				RecLock(cTab2,.F.)
				&(cTab2+"->(dbDelete())")
				MsUnLock()
				
				dbSelectArea(cTab2)
				dbSkip()
			EndDo
			
		EndIf
	Next nY
EndIf

RestArea(aAreaAnt)

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QieRevAnt ³ Autor ³Paulo Emidio de Barros ³ Data ³04/04/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a revisao anterior da Especificacao do Produto.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QieRevAnt(cProduto,cRevAtu)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Codigo do Produto								  ³±±
±±³	 	     ³ EXPC2 = Revisao atual do Produto							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPC3 = Revisao anterior da Especificacao do Produto		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAQIE													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QieRevAnt(cProduto,cRevAtu)
Local aAreaAnt := GetArea()
Local cRevAnt  := " "

dbSelectArea("QE6")
dbSetOrder(1)
If dbSeek(xFilial("QE6")+cProduto+Inverte(cRevAtu))
	dbSkip()
	If (QE6_FILIAL == xFilial("QE6")) .And. (QE6_PRODUT == cProduto)
		cRevAnt := QE6_REVI	
	EndIf
EndIf
                  
If Empty(cRevAnt)
	cRevAnt := cRevAtu
EndIf
	 
RestArea(aAreaAnt)

Return(cRevAnt)                            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QieAtuNNC ³ Autor ³Paulo Emidio de Barros ³ Data ³18/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Realiza a Atualizacao das Notificacoes das nao-conformidades³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QieAtuNNC(nOpc)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 = 1) Inclusao da NNC								  ³±±
±±³			 ³         2) Exclusao da NNC								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPC1 = Numero da Notificacao da nao-conformidade          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAQIE													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QieAtuNNC(nOpc,cProg)
Local cNNC      := QEK->QEK_NNC
Local aAreaQEM 
Local cChave
Local lBaixaNNC := GetMV("MV_QBXANNC")
Local lIntQNC   := If(GetMV("MV_QINTQNC")=="S",.T.,.F.)
Local cEspecie  := "QIEA220 "           
Local aTexto    := {}
Local cTexto    := '' 

Default cProg   := ""

If nOpc == 1 //Inclusao                 
	If Empty(cNNC) .OR. cProg == "QIER030"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso nao exista a NNC, realiza a Atualizacao da mesma, o QEK³ 
		//³ devera estar posicionado.									³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QEM->(dbSetOrder(1))
		If !QEM->(dbSeek(xFilial("QEM")+cNNC))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o Numero da Notificacao das nao-conformidades			³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNNC := QA_SEQU("QIE_NNCO" + Str(Year(dDataBase),4),TamSX3("QEK_NNC")[1],"S",OemToAnsi(STR0009))

			RecLock("QEK",.F.)
			QEK->QEK_NNC    := cNNC
			QEK->QEK_NNCINV := Right(cNNC,4)+Left(cNNC,7)
			MsUnlock()
			
			//Gera a chave da naotificacao da NNC
			aAreaQEM := QEM->(GetArea())
			cChave := QA_NewChave(,"QEM",2)
		    RestArea(aAreaQEM)   

			RecLock("QEM",.T.)
			QEM->QEM_FILIAL := xFilial("QEM")
			QEM->QEM_NNC    := cNNC
			QEM->QEM_DTNNC  := dDataBase
			QEM->QEM_FORNEC := QEK->QEK_FORNEC
			QEM->QEM_LOJFOR := QEK->QEK_LOJFOR
			QEM->QEM_PRODUT := QEK->QEK_PRODUT
			QEM->QEM_LOTE   := QEK->QEK_LOTE
			QEM->QEM_DTENTR := QEK->QEK_DTENTR
			QEM->QEM_GRUPO  := QEK->QEK_GRUPO
			QEM->QEM_CHAVE  := cChave
			MsUnLock()
			FkCommit()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Realiza a baixa das Notificacoes das Nao-conformidades    	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lIntQNC //Verifica se existe integracao
			
				If lBaixaNNC //Verifica se as NNCs serao baixadas
				
					RecLock("QEM",.F.)
					QEM->QEM_DTRESP := dDataBase
					QEM->QEM_DTFECH := dDataBase
					MsUnLock()
					
					cTexto += OemToAnsi(STR0010) //"A Notificacao das Nao-conformidades apontadas no Lote :"
					cTexto += QEK->QEK_LOTE+OemToAnsi(STR0011) //", foi encerrada automaticamente pelo sistema,"
					cTexto += OemToAnsi(STR0012) //" as mesmas deverao ser tratadas atraves do modulo : "
					cTexto += OemToAnsi(STR0013) //"SIGAQNC(Controle de Nao-Confomidades)"				                               
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza o texto das Notificacoes das NCs	  			 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Aadd(aTexto,{1,cTexto})
					QA_GrvTxt(cChave,cEspecie,1,@aTexto)    
				
				EndIf
			EndIf	
		EndIf     
	EndIf   
	
ElseIf nOpc == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza a exclusao das NNCs vinculadas					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cNNC)
		dbSelectArea('QEM')
		dbSetOrder(1)
		dbSeek( xFilial("QEM")+cNNC)
		While !EOF() .And. QEM_FILIAL+QEM_NNC == xFilial("QEM")+cNNC

			//Exclui o Texto das observacoes da Notificacao das nao-conformidades
			If !Empty(QEM->QEM_CHAVE)                        
				QA_DelTxt(QEM->QEM_CHAVE,"QIEA220 ")   
			EndIf   
			
			//Elimina o Numero da Notificacao da NNC no cadastro das Entradas Inspecionadas
			RecLock("QEK",.F.)
			QEK->QEK_NNC    := " "
			QEK->QEK_NNCINV := " "
			MsUnLock()

			RecLock("QEM",.F.,.T.)
			dbDelete()
			MsUnLock()         
			
			dbSelectArea('QEM')
			dbSetorder(1)
			dbSkip()
			
		EndDo          
	EndIf
EndIf	

Return(cNNC)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QieSkipLote³ Autor ³Paulo Emidio de Barros³ Data ³ 06/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aplica o Skip-Lote para as Entradas						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QieSkipLote(cFornece,cLoja,cProduto,cGrupo,dEntrada,;  	  ³±±
±±³			 ³ cLote,cDocEnt,aMsg)										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Fornecedor                	 					  ³±±
±±³			 ³ EXPC2 = Loja												  ³±±
±±³			 ³ EXPC3 = Produto											  ³±±
±±³			 ³ EXPC4 = Grupo											  ³±±
±±³			 ³ EXPD1 = Data de Entradas								      ³±±
±±³			 ³ EXPC5 = Numero do Lote									  ³±±
±±³			 ³ EXPC6 = Documento de Entrada								  ³±±
±±³			 ³ EXPA1 = Mensagens da Justificativa		  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPL1 = .T. - Inspeciona .F. - Certifica			  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAQIE													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QieSkipLote(cFornece,cLoja,cProduto,cGrupo,dEntrada,cLote,cDocEnt,aMsg)
Local aAreaAnt    := GetArea()
Local aAreaQEK    := QEK->(GetArea())
Local aAreaSA5    := SA5->(GetArea())
Local cLabor      := Space(TamSX3("QEL_LABOR")[1])
Local nEntradas   := 0                   
Local nRecusadas  := 0
Local nEntIns     := 0
Local nVerifica   := 1  //Define se a Entrada atual sera Inspecionada
Local dLimite   
Local lContinua   := .F.
Local cSeek       := ""
Local cNiseri	  := ""
aMsg := {}              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identifica a Aplicacao da Unidade do Skip-Lote				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Posiciona na Amarracao Produto x Fornecedor
dbSelectArea("SA5")
dbSetOrder(2)
If dbSeek(xFilial("SA5")+cProduto+cFornece+cLoja)
	If !Empty(SA5->A5_SKPLOT)
		dbSelectArea("QEF")
		dbSetOrder(1)
		If MsSeek(xFilial("QEF")+SA5->A5_SKPLOT)
			lContinua := .T.	
	    EndIf                    
    EndIf
EndIf       
         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada que executa ou nao a rotina de SkipLote	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua .and. ExistBlock("QESEMSKPLT")
	lContinua := ExecBlock("QESEMSKPLT",.F.,.F.,{cFornece,cLoja,cProduto,dEntrada,cLote,cDocEnt,"I",QEF->QEF_UNSKLT})  
EndIf

If !lContinua
	//Restaura as areas correntes
	RestArea(aAreaQEK)
	RestArea(aAreaSA5)
	RestArea(aAreaAnt)
	Return(nVerifica)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identifica o Numero de Entradas a Inspecionar, referentes ao ³
//³ fator REJEITADO TOTALMENTE.									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nEntIns := Fator("3",.F.) //Rejeitado Totalmente

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Controle por Documento de Entrada         					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QEF->QEF_UNSKLT == "L" 
	   
	//Verifica se nao ha Skip-Teste definido por Grupo
	QEI->(dbSetorder(1))
	If !QEI->(MsSeek(xFilial("QEI")+cFornece+cLoja+cGrupo))
		nEntradas  := 0
		nRecusadas := 1
	
		dbSelectArea("QEK")
		dbSetOrder(4)
		If MsSeek(xFilial("QEK")+cDocEnt+cFornece+cLoja+cProduto)
		
			nVerifica := 2 //Certifica a Entrada Atual
			While !Eof() .And. QEK_FILIAL==xFilial("QEK") .And. QEK_DOCENT==cDocEnt .And. QEK_FORNEC==cFornece .And. QEK_LOJFOR==cLoja .And. QEK_PRODUT==cProduto
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de Entrada que executa ou nao a rotina de SkipLote	 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("QESEMSKPLT")
					If !ExecBlock("QESEMSKPLT",.F.,.F.,{QEK_FORNEC,QEK_LOJFOR,QEK_PRODUT,QEK_DTENTR,QEK_LOTE,QEK_DOCENT,"P",QEF->QEF_UNSKLT})  
						QEK->(dbSkip())
						Loop
					EndIF
				EndIf
				
				//Posiciona no Laudo da Entrada Inspecionada	
				cNiseri := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
				QEL->(dbSetOrder(3))
				cSeek  := (QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT)+cNiseri+(QEK->(QEK_TIPONF+DtOS(QEK_DTENTR)+QEK_LOTE)))
				If QEL->(MsSeek(xFilial("QEL")+cSeek+cLabor))
		
					//Verifica se o fator do Laudo da Entrada possui Entradas a Inspecionar
					QED->(dbSetOrder(1))
					If QED->(dbSeek(xFilial("QED")+QEL->QEL_LAUDO))	       
						If QED->QED_ENTINS > 0 .And. nEntradas <= (QED->QED_ENTINS-1)
							nRecusadas := 2
							Exit
					    EndIf
					EndIf
				EndIf
	           
				nEntradas++ //Incrementa o numero de Entradas
	    	
				If nEntradas > 5
					Exit
				EndIf
	        	dbSkip()
			EndDo				
	    EndIf
	
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Controle por Lote (Documento de Entrada) - Grupo			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("QEA")
		dbSetOrder(1)
		MsSeek(xFilial("QEA")+cGrupo)
		While QEA_FILIAL==xFilial("QEA") .And. QEA_GRUPO==cGrupo .And. !Eof()
			dbSelectArea("QEK")
			dbSetOrder(4)
			If MsSeek(xFilial("QEK")+cDocEnt+cFornece+cLoja+QEA->QEA_PRODUT)
				nVerifica := 2
				Exit
		    EndIf 
			dbSkip()
		EndDo
		
		If nVerifica == 2
			nEntradas  := 0
			nRecusadas := 1
		
			dbSelectArea("QEK")
			dbSetOrder(4)
			While !Eof() .And. QEK_FILIAL==xFilial("QEK") .And. QEK_DOCENT==cDocEnt .And. QEK_FORNEC==cFornece .And. QEK_LOJFOR==cLoja 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de Entrada que executa ou nao a rotina de SkipLote	 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("QESEMSKPLT")
					If !ExecBlock("QESEMSKPLT",.F.,.F.,{QEK_FORNEC,QEK_LOJFOR,QEK_PRODUT,QEK_DTENTR,QEK_LOTE,QEK_DOCENT,"P",QEF->QEF_UNSKLT})  
						QEK->(dbSkip())
						Loop
					EndIF
				EndIf
				
				QEA->(dbSetOrder(2))
				QEA->(MsSeek(xFilial("QEA")+QEK->QEK_PRODUT))
				If QEA->QEA_GRUPO<>cGrupo
					dbSkip()
					Loop
				EndIf
				cNiseri := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
				QEL->(dbSetOrder(3))
				cSeek  := (QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT)+cNiseri+QEK->(QEK_TIPONF+DtOS(QEK_DTENTR)+QEK_LOTE))
				If QEL->(MsSeek(xFilial("QEL")+cSeek+cLabor))

					//Verifica se o fator do Laudo da Entrada possui Entradas a Inspecionar
					QED->(dbSetOrder(1))
					If QED->(dbSeek(xFilial("QED")+QEL->QEL_LAUDO))	       
						If QED->QED_ENTINS > 0 .And. nEntradas <= (QED->QED_ENTINS-1)
							nRecusadas := 2
							Exit
					    EndIf
					EndIf
					
				EndIf

				nEntradas++
				If nEntradas > 5
					Exit
				EndIf
	            dbSkip()
			EndDo		
			
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso haja entradas anteriores com Laudo reprovados, a Entrada³
	//³ atual sera inspecionada.									 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nRecusadas > 1
		nVerifica := 1
	EndIf
    
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Controle por Entradas ou Dias         						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nEntradas  := 0 //contador de Entradas
	nRecusadas := 1 //contador de Entradas recusadas
	
	dbSelectArea("QEK")
	dbSetOrder(2)
	dbSeek(xFilial("QEK")+cFornece+cLoja+cProduto)	
	While QEK_FILIAL==xFilial("QEK") .And.	QEK_FORNEC==cFornece .And.;
		 QEK_LOJFOR==cLoja .And. QEK_PRODUT==cProduto	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada que executa ou nao a rotina de SkipLote	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("QESEMSKPLT")
			If !ExecBlock("QESEMSKPLT",.F.,.F.,{QEK_FORNEC,QEK_LOJFOR,QEK_PRODUT,QEK_DTENTR,QEK_LOTE,QEK_DOCENT,"P",QEF->QEF_UNSKLT})  
				QEK->(dbSkip())
				Loop
			EndIF
		EndIf
		
		//Posiciona no Laudo da Entrada Inspecionada	
		QEL->(dbSetOrder(3))
		cNiseri := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
		cSeek   := QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+cNiseri+QEK_TIPONF+DtOS(QEK_DTENTR)+QEK_LOTE)
		If QEL->(MsSeek(xFilial("QEL")+cSeek+cLabor))

			//Verifica se o fator do Laudo da Entrada possui Entradas a Inspecionar
			QED->(dbSetOrder(1))
			If QED->(MsSeek(xFilial("QED")+QEL->QEL_LAUDO))	       
				If QED->QED_ENTINS > 0 .And. nEntradas <= (QED->QED_ENTINS-1)
					nRecusadas := 2
					Exit
			    EndIf
			EndIf
		EndIf
		nEntradas++ //Incrementa o numero de Entradas

		If nEntradas > nEntIns
			Exit
		EndIf
	    dbSkip()	
	    
	EndDo    
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso haja entradas anteriores com Laudo reprovados, a Entrada³
	//³ atual sera inspecionada.									 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nRecusadas  >  1
		nVerifica := 1
	Else	                      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Controle por Unidade DIA									 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If QEF->QEF_UNSKLT == "D" 
	                                    
			//Data limite para que a Entrada seja inspecionada novamente	                                	
			dLimite := (dEntrada-(QEF->QEF_QTDE-1))

			//Busca a Entrada com data anterior a Atual
			dbSelectArea("QEK")                  
			dbSetOrder(2)    
			MsSeek(xFilial("QEK")+cFornece+cLoja+cProduto)
			While !Eof() .And. QEK_FILIAL==xFilial("QEK") .And. QEK_FORNEC==cFornece .And. QEK_LOJFOR==cLoja .And. QEK_PRODUT==cProduto 
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de Entrada que executa ou nao a rotina de SkipLote	 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("QESEMSKPLT")
					If !ExecBlock("QESEMSKPLT",.F.,.F.,{QEK_FORNEC,QEK_LOJFOR,QEK_PRODUT,QEK_DTENTR,QEK_LOTE,QEK_DOCENT,"P",QEF->QEF_UNSKLT})  
						QEK->(dbSkip())
						Loop
					EndIF
				EndIf
	
				//Se nao houve Inspecao no Periodo, a Entrada atual sera Inspecionada
				If QEK_DTENTR < dLimite
					nVerifica := 1
					Exit
			    EndIf   
			                   
			    //Se houve inspecao no Periodo,  a Entrada atual sera Certificada
			    If QEK_VERIFI <> 2
			    	nVerifica := 2
			    	Exit	
			    EndIf
			    dbSkip()
			    
			EndDo
        
        Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Controle por Unidade ENTRADA								 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If QEF->QEF_QTDE == 9999 //Situacao FREE-PASS, sera certificado sempre
				nVerifica := 2
			Else
				nEntradas := 0
				dbSelectArea("QEK")
				dbSetOrder(2)
				MsSeek(xFilial("QEK")+cFornece+cLoja+cProduto)
				While !Eof() .And. QEK_FILIAL==xFilial("QEK") .And. QEK_FORNEC==cFornece .And. QEK_LOJFOR==cLoja .And. QEK_PRODUT==cProduto 

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Ponto de Entrada que executa ou nao a rotina de SkipLote	 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ExistBlock("QESEMSKPLT")
						If !ExecBlock("QESEMSKPLT",.F.,.F.,{QEK_FORNEC,QEK_LOJFOR,QEK_PRODUT,QEK_DTENTR,QEK_LOTE,QEK_DOCENT,"P",QEF->QEF_UNSKLT})  
							QEK->(dbSkip())
							Loop
						EndIF
					EndIf
		
					If QEK_VERIFI <> 2 //Caso haja Inspecao
						Exit
					EndIf	
				    nEntradas++	        
					
					dbSkip()
				EndDo		
				nVerifica := If(nEntradas>=(QEF->QEF_QTDE-1),1,2)
				
			EndIf
        
        EndIf
        
	EndIf
  
EndIf

If nRecusadas > 1
	//Verifica a existencia de Laudos Condicionais e Reprovados 
	Aadd(aMsg,STR0014) //"Devido à definição existente nos Fatores do IQP"
	Aadd(aMsg,STR0015) //"a entrada atual deverá ser inspecionada."
EndIf

If nVerifica == 1
	//Justificativa para o Skip-Lote a Inspecionar                 
	If Len(aMsg) == 0
		Aadd(aMsg,STR0017) //"A Entrada atual dever  ser inspecionada,"
		Aadd(aMsg,STR0018) //"pela Avaliacao do Skip-Lote.            "
    EndIf
Else
	//Justificativa para o Skip-Lote a Certificar
	Aadd(aMsg,STR0019) //"A Entrada atual poder  ser aprovada em "
	Aadd(aMsg,STR0020) //"Regime de Skip-Lote automatico.        "
  
EndIf

//Restaura as areas correntes
RestArea(aAreaQEK)
RestArea(aAreaSA5)
RestArea(aAreaAnt)
  
Return(nVerifica)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Fator     ³ Autor ³Paulo Emidio de Barros ³ Data ³06/06/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o Fator do IQP									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fator(EXPC1,EXPL1)										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Categoria a ser verificada						  ³±±
±±³	 	     ³ EXPL1 = T - Retorna a Categoria                            ³±±
±±³	 	     ³ 		   F - Retorna Quantidade de Entradas a Inspecionar   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPX1 = Categoria ou Quantidade a Inspecionar			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAQIE													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fator(cCategoria,lCategoria)
Local aAreaAnt := GetArea()
Local cFator   := Space(TamSX3("QED_CODFAT")[1])
Local nEntIns  := 0

lCategoria := If(lCategoria==NIL,.T.,lCategoria)

dbSelectArea("QED")
dbSetOrder(1)
dbSeek(xFilial("QED"))
While !Eof() .And. QED_FILIAL==xFilial("QED")
	If QED_CATEG == cCategoria
		If lCategoria
			cFator := QED_CODFAT
		Else
		    nEntIns := QED_ENTINS
		EndIf				
		Exit
	EndIf
	QED->(dbSkip())
EndDo

RestArea(aAreaAnt)
Return(If(lCategoria,cFator,nEntIns))     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ QAtuShelf   ³ Autor ³ Cleber L. Souza        ³ Data ³06/08/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Calcula dias de Validade através do Shelf Life                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Produto      										  ³±±
±±³			 ³ EXPC2 = Revisao                           					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Geral											         	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                              
Function QAtuShelf(cProduto,cRevi)

Local aArea         := GetArea()
Local cChaveQEK	:= cPRODUTO+Inverte(cREVI)
Local nDias         := 0

dbSelectArea("QE6")
dbSetOrder(1)
If dbSeek(xFilial("QE6")+cChaveQEK)
	If QE6->QE6_SHLF > 0
		If QE6->QE6_UNSHEL == "1"  // Dia
			nDias := QE6->QE6_SHLF
		Else
			If QE6->QE6_UNSHEL == "2" // Mes
				nDias := QE6->QE6_SHLF * 30
			Else
				nDias := QE6->QE6_SHLF * 365
			EndIf
		EndIf
	EndIf
EndIf
          
RestArea(aArea)          
                        
Return(nDias) 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ QJustTxt    ³ Autor ³ Cleber L. Souza        ³ Data ³06/08/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Justifica um texto e devolve o mesmo em n linhas				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = String q vai ser justificado							  ³±±
±±³			 ³ EXPN2 = Tamanho da Coluna que sera justificado.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPA1 = Array com o texto justificado    				  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Geral											         	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/        
Function QJustTxt(cString,nTamanho)    
Return(JustificaTXT(cString,nTamanho))  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIELOAD  ³ Autor ³ Cleber Souza 			³ Data ³ 05/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotinas que sao executadas ao entrar no modulo.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIELOAD()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaQIE		                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIELOAD()   

Local aArea := GetArea()
Local cAlias := "SX3"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MA215CHECK - Funcao utilizada para verificar se no momento da abertura  |
//³              do modulo existem tabelas exclusivas abertas pela rotina   |
//|              MATA215 ou por outro processo.                             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("MA215CHECK")
	MA215CHECK()
EndIf

dbSelectArea("SD1")
dbSelectArea("QEK")
dbSelectArea("QER")

QA_TRAVUSR()

AjustaSX2()

AjustaSXB() 

AjustaSX1()

AjustaSX6()

AjustaSX3()

AjustaSX7()

AjustaHelp()

//Verifica se o tratamento da Reinspecao de Produtos no mesmo Dia, se foi aplicada.
QIEReinsp()

AJNB5426() //Ajusta o tamanho das amostras da norma NBR5426

AJ5426_5429() // Ajusta as amostras, aceites e rejeites das normas NBR5426 e NBR5429

// Bloqueio no sistema  caso os  campos  compostos estejam inconsistentes
If (TamSx3("QEK_NTFISC")[1]+TamSx3("QEK_SERINF")[1]+TamSx3("QEK_ITEMNF")[1] > TamSx3("QEL_NISERI")[1] .OR.;
    TamSx3("QEK_NTFISC")[1]+TamSx3("QEK_SERINF")[1]+TamSx3("QEK_ITEMNF")[1] > TamSx3("QER_NISERI")[1] .OR.;
	TamSx3("D1_DOC")[1]+TamSx3("D1_SERIE")[1]+ TamSx3("D1_ITEM")[1] > TamSx3("QER_NISERI")[1] .OR.;
 	TamSx3("D1_DOC")[1]+TamSx3("D1_SERIE")[1]+ TamSx3("D1_ITEM")[1] > TamSx3("QEL_NISERI")[1])
	Help(" ",1,"QIENISERI")
	Return Nil
EndIf

QEAJSINIEF()

FQIE_USR()            

dbSelectArea("SX2") 
SX2->(dbSetOrder(1))
If SX2->(dbSeek("QE6"))
	If Len(Alltrim(SX2->X2_NOME)) < 30
		RecLock("SX2",.F.)
		//Acerto de nome para a Consulta TOII
		Replace SX2->X2_NOME With "Insp.Entradas - Especificacoes" 
		Replace SX2->X2_NOMESPA With "Ins.Entradas-Especificaciones"
		Replace SX2->X2_NOMEENG With "Delivery Inspection - Specific"
		MsUnlock()
	Endif	
Endif
RestArea(aArea)	

dbselectarea("SX3")
dbsetorder(2)

if dbseek("QEK_DESPRO")
	RecLock("SX3",.F.)            
//	SX3->X3_RELACAO := "A200DePr(QEK->QEK_PRODUT,.F.,QEK->QEK_REVI)"
//	SX3->X3_INIBRW  := "A200DePr(QEK->QEK_PRODUT,.F.,QEK->QEK_REVI)"
	SX3->X3_RELACAO := "A215DePr(QEK->QEK_FILIAL,QEK->QEK_PRODUT,.F.,QEK->QEK_REVI)"
	SX3->X3_INIBRW  := "A215DePr(QEK->QEK_FILIAL,QEK->QEK_PRODUT,.F.,QEK->QEK_REVI)"
	MsUnlock()              	
Endif

If DBSeek("QE6_REVI")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF
Endif
	
If DBSeek("QE6_REVINV")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QE7_REVI")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF
Endif
	           
If DBSeek("QE8_REVI")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QE9_REVI")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF  
Endif    
	
If DBSeek("QEH_REV")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QEL_REVI")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF 
Endif     
	
If DBSeek("QEP_REVI")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF               
Endif
	
IF DBSeek("QER_REVI")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF            
Endif
	                
If DBSeek("QET_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF                    
Endif

If DBSeek("QF4_FORNEC")
	If X3_VALID <> ""
		RecLock(cAlias, .F.)	
		SX3->X3_VALID := ""
		MsUnlock()		
	EndIF        
Endif
	
If DBSeek("QF4_REVI")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF        
Endif
	
If DBSeek("QF5_REVI")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF   
Endif   
	                  
If DBSeek("QF6_REVI")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF                
Endif
	
If DBSeek("QI2_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF             
Endif
	
If DBSeek("QK1_REVI")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QEK_REVI")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif 

If dbSeek("A5_REFGRD")
	If Upper(Alltrim(SX3->X3_WHEN)) <> "QIEVLDREF()"
	    RecLock("SX3",.F.)
	    SX3->X3_WHEN :="QIEVLDREF()"
	    MsUnlock()
	Endif	    
Endif 

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("QAA_OPERAD")
	If Upper(Alltrim(SX3->X3_WHEN)) <> "INCLUI .OR. IF(ALTERA .AND. EMPTY(QAA->QAA_OPERAD),.T.,.F.)"
		RecLock("SX3",.F.)            
		SX3->X3_WHEN   := "INCLUI .OR. IF(ALTERA .AND. EMPTY(QAA->QAA_OPERAD),.T.,.F.)"
		MsUnlock()                                      			
	Endif
Endif

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("QAA_PARTIC")
	If Alltrim(SX3->X3_WHEN) <> "INCLUI .OR. IF(ALTERA .AND. EMPTY(QAA->QAA_PARTIC),.T.,.F.)"
		RecLock("SX3",.F.)            
		SX3->X3_WHEN   := "INCLUI .OR. IF(ALTERA .AND. EMPTY(QAA->QAA_PARTIC),.T.,.F.)"
		MsUnlock()                                      			
	Endif	
Endif

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("QAA_RECUR")
	If Alltrim(SX3->X3_WHEN) <> "INCLUI .OR. IF(ALTERA .AND. EMPTY(QAA->QAA_RECUR),.T.,.F.)"
		RecLock("SX3",.F.)            
		SX3->X3_WHEN   := "INCLUI .OR. IF(ALTERA .AND. EMPTY(QAA->QAA_RECUR),.T.,.F.)"
		MsUnlock()                                      			
	Endif	
Endif

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("QAA_CC    ")
	If Alltrim(SX3->X3_F3) <> 'QAD'
		RecLock("SX3",.F.)            
		SX3->X3_F3   := 'QAD'
		MsUnlock()                                      			
	Endif	
Endif

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("QAA_DESCCC")
	If Alltrim(SX3->X3_RELACAO) <> 'If(!inclui,fDesc("QAD",QAA->QAA_CC,"QAD_DESC"),"")'
		RecLock("SX3",.F.)            
		SX3->X3_RELACAO := 'If(!inclui,fDesc("QAD",QAA->QAA_CC,"QAD_DESC"),"")'
		MsUnlock()                                      			
	Endif	
Endif


RestArea(aArea)                

QADAJCPO() // Função para ajuste do uso dos campos da tabela QUB
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ QIEINITFUN ºAutor  ³ TOTVS S/A        º Data ³  21/01/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa as funcoes de inicializacao do modulo SIGAQIE       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAQIE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIEINITFUN()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MA215CHECK - Funcao utilizada para verificar se no momento da abertura  |
//³              do modulo existem tabelas exclusivas abertas pela rotina   |
//|              MATA215 ou por outro processo.                             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("MA215CHECK")
	MA215CHECK()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QieAtuLaudo³ Autor ³Paulo Emidio de Barros³ Data ³01/06/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o Laudo para Entradas Certificadas por Skip-Lote  ³±±
±±³			 ³ Obs.: Para utilizacao desta funcao, o registro do QEK, de- ³±±
±±³			 ³ 		 vera estar agravado e posicionado, caso contrario, o ³±±
±±³			 ³ 		 Laudo sera gravado incorretamente.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QieAtuLaudo(EXPN1)										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 = 1 = Inclui										  ³±±
±±³	 	     ³		   2 = Exclui										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPL1 = T - Atualizou									  ³±±
±±³			 ³         F - Nao atualizou				  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAQIE													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QieAtuLaudo(nOpc)
Local lRetorno  := .F.     
Local aAreaAnt  := GetArea()
Local dValidade := dDataBase
Local nDias     := 0              
Local cFatApr   := Fator('1',.T.) //Aprovado Total
Local cCerQua   := " "
Local cLabor    := " "
Local cChave    := " "
Local cNiseri   := ""       
Local lQReinsp	:= QieReinsp()

Private lInsAmoIni := GetMv("MV_QAMOINI")

If QEK->QEK_VERIFI == 2 //Ataualiza o Laudo somenta para entradas certificadas
    cQEL_JUSTLA := GetMv("MV_QEJUSLA")

	cLabor := CriaVar("QEL_LABOR")

	cNiseri := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
	QEL->(dbSetOrder(3))
	cChave := (QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT))+cNiseri+(QEK->(QEK_TIPONF+DtOS(QEK_DTENTR)+QEK_LOTE))
    //Verifica a existencia do Laudo a ser atualizado
	QEL->(dbSeek(xFilial("QEL")+cChave))
	If nOpc == 1 //Inclusao
	
		If !QEL->(dbSeek(xFilial("QEL")+cChave))  //Caso o Laudo exista, o mesmo nao sera criado
			
			If lQReinsp
				While QEL->(Eof()) .And. QEL->(QEL_FILIAL+QEL_FORNEC+QEL_LOJFOR+QEL_PRODUT+QEL_NISERI+QEL_TIPONF+DTOS(QEL_DTENTR)+QEL_LOTE) == xFilial("QEL")+cChave
					If QEL->QEL_NUMSEQ == QEK->QEK_NUMSEQ
						Exit
					Endif
					QEL->(dbSkip())
				Enddo				
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Define a data de validade do Laudo da Entrada				 ³
			//³ QE6_UNSHEL  1 = Dia											 ³
			//³ QE6_UNSHEL  2 = Mes											 ³
			//³ QE6_UNSHEL  3 = Ano											 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
			QE6->(dbSetOrder(1))
			QE6->(dbSeek(xFilial("QE6")+QEK->QEK_PRODUT+Inverte(QEK->QEK_REVI)))
			If QE6->(!Eof())
				If QE6->QE6_SHLF <> 0
					//Verifica a Unidade do Shelf-Life
					nDias := If(QE6->QE6_UNSHEL=="1",QE6->QE6_SHLF,;	 //Dia
						If(QE6->QE6_UNSHEL=="2",QE6->QE6_SHLF*30,;	 //Mes
						If(QE6->QE6_UNSHEL=="3",QE6->QE6_SHLF*365,0)))//Ano
						
					dValidade += nDias //Calcula a Validade do Laudo
				EndIf
			EndIf
			                
			//Grava o Laudo da Entrada	
			RecLock("QEL",.T.)
			QEL->QEL_FILIAL := xFilial("QEL")
			QEL->QEL_PRODUT := QEK->QEK_PRODUT
			QEL->QEL_REVI   := QEK->QEK_REVI
			QEL->QEL_FORNEC := QEK->QEK_FORNEC
			QEL->QEL_LOJFOR := QEK->QEK_LOJFOR
			QEL->QEL_DTENTR := QEK->QEK_DTENTR
			QEL->QEL_LOTE   := QEK->QEK_LOTE
			QEL->QEL_LABOR  := Space(TamSX3("QEL_LABOR")[1])
			QEL->QEL_TAMLOT := QEK->QEK_TAMLOT
			QEL->QEL_DTENLA := dDataBase
			QEL->QEL_HRENLA := Left(Time(),5)
			QEL->QEL_LAUDO  := cFatApr
			QEL->QEL_DTLAUD := dDataBase
			QEL->QEL_HRLAUD := Left(Time(),5)
			QEL->QEL_DTVAL  := dValidade
			QEL->QEL_JUSTLA := cQEL_JUSTLA 
			QEL->QEL_DTDILA := dDataBase
			QEL->QEL_HRDILA := Left(Time(),5)
			QEL->QEL_NISERI := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
			QEL->QEL_TIPONF := QEK->QEK_TIPONF
			If lQReinsp
				QEL->QEL_NUMSEQ := QEK->QEK_NUMSEQ
			Endif
			MsUnLock()
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Obtem e grava o Codigo do Certificado de Qualidade			 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cCerQua := QA_SEQUSX6("QIE_CEQU",TamSX3("QEK_CERQUA")[1],"S",OemToAnsi(STR0021)) //"Certificado de Qualidade"
					
			RecLock("QEK",.F.)
			QEK->QEK_CERQUA := cCerQua //Numero do Certificado da Entrada
			QEK->QEK_SITENT := "2"     //Situacao da Entrada como 'Aprovado'                  
			MsUnLock()
			
			//Verifica se o numero do Certificado de Qualidade foi gerado corretamente
			lRetorno := If(Empty(cCerQua),.F.,.T.) 
			
        EndIf
        
	ElseIf nOpc == 2 //Exclusao
	
		If QEL->(dbSeek(xFilial("QEL")+cChave))  //Caso o Laudo exista, o mesmo nao sera criado
			RecLock("QEL",.F.,.T.)
			dbDelete()
			MsUnLock()
			lRetorno := .T.
		EndIf	
		
	EndIf
EndIf

RestArea(aAreaAnt)

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QieAtuSkpTst³Autor ³Paulo Emidio de Barros³ Data ³01/06/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os registros do Skip-Teste						  ³±±
±±³			 ³ Obs.: Para utilizacao desta funcao, o registro do QEK, de- ³±±
±±³			 ³ 		 vera estar agravado e posicionado,caso contrario, o  ³±±
±±³			 ³ 		 Skip-Teste sera gravado incorretamente.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QieAtuSkpTst(EXPN1,EXPA1)						 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 = 1) Inclusao										  ³±±
±±³			 ³ 		   2) Exclusao										  ³±±
±±³			 ³ EXPA1 = Vetor com os Ensaios marcados com o Skip-Teste     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPL1 = T - Atualizou									  ³±±
±±³			 ³         F - Nao atualizou				  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAQIE													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QieAtuSkpTst(nOpc,aEnsInsp)
Local lRetorno   := .T.
Local aAreaAnt   := GetArea()                                 
Local cSkpTes    := " "                         
Local cPsqSkpTst := " " 
Local cPsqSkpGrp := " "
Local nSkp       := 0  
Local cSeekQEY   := " "
Local cSeekQEZ   := " "
Local nOrdem     := 0
Local cNiseri	 := ""
If nOpc == 2  //Exclusao

	aEnsInsp := {} //define o vetor para as marcacoes
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Identifica os Ensaios referentes a Revisao do Produto		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	QE7->(dbsetOrder(1))
	QE7->(dbSeek(xFilial("QE7")+QEK->(QEK_PRODUT+QEK_REVI))) 
	While QE7->(!Eof()) .And. QE7->QE7_FILIAL==xFilial("QE7") .And. QE7->(QE7_PRODUT+QE7_REVI)==QEK->(QEK_PRODUT+QEK_REVI)
		Aadd(aEnsInsp,{QE7->QE7_ENSAIO})
		QE7->(dbSkip())
	EndDo
	
	QE8->(dbsetOrder(1))
	QE8->(dbSeek(xFilial("QE8")+QEK->(QEK_PRODUT+QEK_REVI)))
	While QE8->(!Eof()) .And. QE8->QE8_FILIAL==xFilial("QE8") .And. QE8->(QE8_PRODUT+QE8_REVI)==QEK->(QEK_PRODUT+QEK_REVI)
		Aadd(aEnsInsp,{QE8->QE8_ENSAIO})
		QE8->(dbSkip())
	EndDo

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Controle do Skip-Teste: 1) Todas as Entradas       			 ³
//³                         2) Somente as Entradas Inspecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSkpTes := GetMv("MV_QSKPTES")
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso o vetor com os ensaios marcados para o Skip-Teste nao   ³
//³ esteja definido, nao havera atualizacao do mesmo.			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (aEnsInsp==NIL) .Or. (Len(aEnsInsp)==0)
	lRetorno := .F.
EndIf
                                   
If lRetorno .And. ((cSkpTes=="1") .Or. (cSkpTes=="2" .And. QEK->QEK_VERIFI<>2))	
						
	// Atualiza os controles do skip-teste
	For nSkp := 1 to Len(aEnsInsp)
							
		//Verifica se h  skip-teste individual definido
		cPsqSkpTst := QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT)+aEnsInsp[nSkp,1]
	
		QEH->(dbSetOrder(1))
		QEH->(MsSeek(xFilial("QEH")+cPsqSkpTst))
		If QEH->(!Eof())
								
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o controle do Skip-Teste individual				   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			QEN->(dbSetOrder(1))
			QEN->(MsSeek(xFilial("QEN")+cPsqSkpTst))
			If QEN->(Eof())
				If nOpc == 1 //Atualizacao
					RecLock("QEN",.T.)
					QEN->QEN_FILIAL	:= xFilial("QEN")
					QEN->QEN_FORNEC	:= QEK->QEK_FORNEC
					QEN->QEN_LOJFOR	:= QEK->QEK_LOJFOR
					QEN->QEN_PRODUT	:= QEK->QEK_PRODUT
					QEN->QEN_ENSAIO	:= aEnsInsp[nSkp,1]
					QEN->QEN_CONTAD	:= 1           
	    			MsUnLock()
		        EndIf
			Else
				RecLock("QEN",.F.)
				If nOpc == 1 //Atualizacao
					QEN->QEN_CONTAD := aEnsInsp[nSkp,2]
						
				ElseIf nOpc == 2 //Exclusao
					QEN->QEN_CONTAD := If(QEN->QEN_CONTAD<>1,QEN->QEN_CONTAD--,QEH->QEH_SKPTES)
				EndIf	
				MsUnLock()
			EndIf
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o Historico do Skip-Teste individual				   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc == 1 //Atualizacao
				If aEnsInsp[nSkp,2] == 1	 //Inspecionou a Entrada
					RecLock("QEY",.T.)
					QEY->QEY_FILIAL	:= xFilial("QEY")
					QEY->QEY_FORNEC	:= QEK->QEK_FORNEC
					QEY->QEY_LOJFOR	:= QEK->QEK_LOJFOR
					QEY->QEY_PRODUT	:= QEK->QEK_PRODUT
					QEY->QEY_DTENTR	:= QEK->QEK_DTENTR
					QEY->QEY_LOTE  	:= QEK->QEK_LOTE
					QEY->QEY_ENSAIO	:= aEnsInsp[nSkp,1]
					QEY->QEY_NTFISC := QEK->QEK_NTFISC
					QEY->QEY_SERINF := QEK->QEK_SERINF
					QEY->QEY_ITEMNF := QEK->QEK_ITEMNF
					QEY->QEY_TIPONF := QEK->QEK_TIPONF
					MsUnLock()
				EndIf
					
			ElseIf nOpc == 2 //Exclusao
				                                        
				//Subtrai o contador do Historico do Skip-Teste Individual
				cSeekQEY := QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+QEK_NTFISC+QEK_SERINF+QEK_ITEMNF+QEK_TIPONF+dTos(QEK_DTENTR)+QEK_LOTE)+aEnsInsp[nSkp,1]
				nOrdem := 4
				QEY->(dbsetOrder(nOrdem))
				QEY->(dbSeek(xFilial("QEY")+cSeekQEY))
				If QEY->(!Eof())
					RecLock("QEY",.F.)
					dbDelete()
					MsUnLock()
			    EndIf
				    
			EndIf
						
		Else                       
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Realiza a verificacao na exclusao do Skip-Teste por Grupo, so- ³
			//³ mente para a primeira ocorrencia do Documento de Entrada.      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lRetorno := QEK->QEK_SKLDOC
				
			If lRetorno
				
				//Verifica a existencia do Skip-Teste por grupo
				cPsqSkpGrp := QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_GRUPO)+aEnsInsp[nSkp,1]					
	
				QEI->(dbSetOrder(1))
				QEI->(MsSeek(xFilial("QEI")+cPsqSkpGrp))
				If QEI->(!Eof())
							
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza o controle do skip-teste por Grupo					   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					QEO->(dbSetOrder(1))
					QEO->(MsSeek(xFilial("QEO")+cPsqSkpGrp))
					If QEO->(Eof())
						If nOpc == 1 //Atualizacao
							RecLock("QEO",.T.)
							QEO->QEO_FILIAL	:= xFilial("QEO")
							QEO->QEO_FORNEC	:= QEK->QEK_FORNEC
							QEO->QEO_LOJFOR	:= QEK->QEK_LOJFOR
							QEO->QEO_GRUPO 	:= QEK->QEK_GRUPO
							QEO->QEO_ENSAIO	:= aEnsInsp[nSkp,1]
							QEO->QEO_DTENTR	:= QEK->QEK_DTENTR
							QEO->QEO_CONTAD	:= 1 
							MsUnLock()            
						EndIf	
					Else
						RecLock("QEO",.F.)
						If nOpc == 1 //Atualizacao                  
							QEO->QEO_CONTAD := aEnsInsp[nSkp,2]    
							
						ElseIf nOpc == 2 //Exclusao
							QEO->QEO_CONTAD := If(QEO->QEO_CONTAD<>1,QEO->QEO_CONTAD--,QEI->QEI_SKPTES)
						EndIf
						MsUnLock()
	
					EndIf
								 
					//Armazena a Data da Entrada qual ensaio devera ser inspecionado
					If nOpc == 1 //Atualizacao
						If QEO->QEO_CONTAD==1 
							RecLock("QEO",.F.)
							QEO->QEO_DTENTR	:= QEK->QEK_DTENTR
							MsUnLock()
						EndIf
					EndIf	

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza o historico do Skip-Teste por Grupo				   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nOpc == 1 //Atualizacao
						If aEnsInsp[nSkp,2]==1	//Indica que inspecionou
							RecLock("QEZ", .T.)
							QEZ->QEZ_FILIAL := xFilial("QEZ")
							QEZ->QEZ_FORNEC := QEK->QEK_FORNEC
							QEZ->QEZ_LOJFOR := QEK->QEK_LOJFOR
							QEZ->QEZ_GRUPO  := QEK->QEK_GRUPO
							QEZ->QEZ_DTENTR := QEK->QEK_DTENTR
							QEZ->QEZ_LOTE   := QEK->QEK_LOTE
							QEZ->QEZ_ENSAIO := aEnsInsp[nSkp,1]
							QEZ->QEZ_PRODUT := QEK->QEK_PRODUT
							QEZ->QEZ_NTFISC := QEK->QEK_NTFISC
							QEZ->QEZ_SERINF := QEK->QEK_SERINF
							QEZ->QEZ_ITEMNF := QEK->QEK_ITEMNF 
//							QEZ->QEZ_NISERI := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF								
							QEZ->QEZ_TIPONF := QEK->QEK_TIPONF
							MsUnLock()
						EndIf                            
					ElseIf nOpc == 2 //Exclusao
						                                                            
						cNiseri := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
						cSeekQEZ := QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT)+cNiseri+QEK->(QEK_TIPONF+dTos(QEK_DTENTR)+QEK_LOTE)+aEnsInsp[nSkp,1]
						nOrdem := 3
						QEY->(dbsetOrder(nOrdem))
							
						//Subtrai o contador do Historico do Skip-Teste em Grupo
						QEZ->(dbSetOrder(1))
						QEZ->(dbSeek(xFilial("QEZ")+cSeekQEZ))
						If QEZ->(!Eof())
							RecLock("QEZ", .F.)
							dbDelete()
							MsUnLock()
						EndIf	
							
					EndIf
												
				EndIf
				
			EndIf
						
		EndIf
					
	Next nSkp
				
EndIf             
	      
RestArea(aAreaAnt)

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QieSitFornec³Autor ³Cleber Souza          ³ Data ³21/06/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o Produto x Fornecedor não foi bloqueado atra- ³±±
±±³			 ³ ves do modulo de Inspeção de Processo.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QieSitFornec(EXPC1,EXPC2,EXPC3,EXPL1)	         		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Codigo do Fornecedor								  ³±±
±±³			 ³ EXPC2 = Loja do Fornecedor							      ³±±
±±³			 ³ EXPC3 = Codigo do Produto							      ³±±
±±³			 ³ EXPL1 = Verifica se apresenta mensagens de erro.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPL1 = T - Fornecedor Liberado							  ³±±
±±³			 ³         F - Fornecedor Bloqueado			  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAQIE													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QieSitFornec(cFornecedor,cLoja,cProduto,lMensagem)
   
Local lRet      := .T.
Local aAreaSB1  := SB1->(GetArea())
Local aAreaSA5  := SA5->(GetArea())
Local aAreaQEG  := QEG->(GetArea())
Local lVerifica := GetMV("MV_QBLQFOR",,"N") == "S"

lMensagem := If(lMensagem==NIL,.T.,lMensagem) 
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(FindFunction("SIGACUSB_V") .And. SIGACUSB_V() >= 20070507)
    Final("Atualizar SIGACUSB.PRX !!!")
EndIf

//Verifica se o parametro MV_QBLQFOR indica que o fornecedor deve ser validado pela rotina.               
If !lVerifica
	Return(lRet)
EndIF	

//Validacao Produto
If cProduto == NIL .or. Empty(cProduto) 
	lRet := .F.
	If lMensagem
		Help(" ",1,"QESPROD") //"É Obrigatório Informar o Código do Produto."
	EndIf
EndIF
     
//Valida Fornecedor e Loja
If lRet   
	If (cFornecedor == NIL .or. Empty(cFornecedor)) .or. (cLoja == NIL .or. Empty(cLoja))
		lRet := .F.
		If lMensagem
			Help(" ",1,"QESFORN")  //É Obrigatório Informar o Código e Loja do Fornecedor.
		EndIf
	EndIF
EndIF

//Valida Amarração Produto x Fornecedor
If lRet
	dbSelectArea("SB1")
	dbSetOrder(1)
	If dbSeek(xFilial("SB1")+cProduto)                                  
		If RetFldProd(SB1->B1_COD,"B1_TIPOCQ")=='Q' //-- CQ Quality   
			dbSelectArea("SA5")
			dbSetOrder(1)
			If dbSeek(xFilial("SA5")+cFornecedor+cLoja+cProduto)
				If !Empty(SA5->A5_SITU)
					dbSelectArea("QEG")
					dbSetOrder(1)
					dbSeek(xFilial("QEG")+SA5->A5_SITU)
					If QEG->QEG_CATEG == "4" //Categoria para Produto x Fornecedor com Situacao: Nao-Habilitado
						lRet := .F.
						If lMensagem
							Help(" ",1,"QEBLOQF") //Não sera possivel incluir o produto pois o mesmo foi bloqueado para o Fornecedor selecionado devido bloqueio feito pela qualidade na Inspeção da Entrada. 
						EndIf
					EndIF
	        	EndIF
			EndIf
        EndIF
	Else                             
		lRet := .F.
		If lMensagem
			Help(" ",1,"QESPSB1")//Produto informado não esta cadastrado. 
		EndIf
	EndIF
EndIF            

RestArea(aAreaSB1)
RestArea(aAreaSA5)
RestArea(aAreaQEG)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIEC050   ºAutor  ³Cicero Cruz         º Data ³  12/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validações do quality						                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integração com Materias                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIEVDOCENT(aCols)
Local aAreaSA5 := SA5->(GetArea())
Local lRet := .T.
Local nPosLF  := aScan(aHeader,{|x| AllTrim(x[2])=="D1_LOTEFOR"})
Local nPosCod := aScan(aHeader,{|x| AllTrim(x[2])=="D1_COD"})

//Posiciona na Amarracao Produto x Fornecedor

dbSelectArea("SA5")
dbSetOrder(2)
If dbSeek(xFilial("SA5")+aCols[n][nPosCod]+cA100For+cLoja)
	If !Empty(SA5->A5_SKPLOT) 
		If AllTrim(SA5->A5_SKPLOT) == "27" .AND. Empty(Alltrim(aCols[n][nPosLF]))
			lRet := .F.
			MsgInfo( OemToAnsi(STR0023), OemToAnsi(Capital(STR0003)) ) // "O Skip-Lote por Documento de Entrada esta ativado para este produto. Sera necessário informar o campo 'Lote Fornecedor' (D1_LOTEFOR)." ### "AVISO"
        EndIf
    EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a compatibilidade dos tamanho dos campos D1_LOTECTL x QEK_LOTE ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TamSX3("D1_LOTECTL")[1] != (TamSX3("QEK_LOTE")[1] - TamSX3("D1_NUMLOTE")[1] )
	Aviso(STR0028,OemToAnsi(STR0029),{"Ok"},3)//"O campo QEK_LOTE, deve ter o tamanho igual ao campo D1_LOTECTL + D1_NUMLOTE . Favor efetuar o ajuste do grupo de campo 069, conforme procedimentos descritos em Boletim Técnico."
	lRet := .F.	
EndIf

RestArea(aAreaSA5)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QEAJSINIEFºAutor  ³Cicero Cruz         º Data ³  11/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Ajuste dinamico dos Perguntes                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QEAJSINIEF()
//ATENCAO NÃO ALTERAR ESTA FUNÇÃO POIS OS PERGUNTES DEVEM SEMPRE ESTAR ADEQUADOS AO NUEMRO DA NF
Local aArea := GetArea()
Local nTamNota := TamSx3("D1_DOC")[1]

dbSelectArea("SX1")
dbSetOrder(1)
If dbSeek("QPR050    10")
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018" 
   	MsUnLock()
Endif

If dbSeek("QPR50R    04")
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"  
   	MsUnLock()
Endif    

If dbSeek("QER030    06")
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"
	SX1->X1_F3       := "QEK2"   	
   	MsUnLock()
Endif

If dbSeek("QER040    16")
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"
	SX1->X1_F3       := "QEK2"
   	MsUnLock()
Endif

If dbSeek("QER050    06")
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"
	SX1->X1_F3       := "QEK2"
   	MsUnLock()
Endif

If dbSeek("QER170    08")
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"
	SX1->X1_F3       := "QEK3"
   	MsUnLock()
Endif

If dbSeek("QER200    12")
   	RecLock("SX1",.F.)
   	If SX1->X1_TAMANHO < nTamNota
   		SX1->X1_TAMANHO  := nTamNota
   	Endif
   	SX1->X1_GRPSXG   := "018"
	SX1->X1_F3       := "QEK2"
   	MsUnLock()
Else
	PutSx1("QER200","12","Nota Fiscal ?","¿Factura ?"   ,"Invoice ?"       ,"mv_chc","C",nTamNota,0,0,"G","","QEK2","018","","mv_par12",,,,,,,,,,,,,,,,,{"Digite o numero da Nota Fiscal."},{"Enter invoice number."},{"Digite el numero de factura."})
	PutSx1("QER200","13","Serie NF ?"   ,"¿Serie Fact.?","Invoice Series ?","mv_chd","C",3       ,0,0,"G","",""    ,""   ,"","mv_par13",,,,,,,,,,,,,,,,,{"Digite a serie da Nota Fiscal."} ,{"Enter invoice series."},{"Digite la serie de factura."})
Endif

If dbSeek("QIE210    03")
   	RecLock("SX1",.F.) 
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018" 
	SX1->X1_F3       := "QEK2"
   	MsUnLock()
Endif

If dbSeek("QER270    14")
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"
	SX1->X1_F3       := "QEK2"
   	MsUnLock()
Endif

RestArea(aArea)
Return Nil  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QieVldRef   ºAutor  ³Sandra Ribeiro     Data ³  15/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação do campo A5_REFGRD                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Inspeção de Entradas                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßß
*/
Function QieVldRef() 

Local lRetu := .T.

If nModulo == 21
	lRetu := .F.	
EndIf

Return lRetu 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIEA215   ºAutor  ³Iolanda Vilanova    º Data ³  13/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ AJUSTA A CONSULTA SXB                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SXB                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB()
Local aArea := GetArea()
Local nI    := 0   
Local aPesq := {}
Local aPesq2:= {}
Local aPerg := {}

dbSelectArea("SXB")
dbSetOrder(1)

If DbSeek("SAG   40102")
	If ALLTRIM(SXB->XB_CONTEM) != 'SAG->AG_NAOCON'  
		RecLock("SXB",.F.)
		SXB->XB_CONTEM	:= 'SAG->AG_NAOCON'
		MsUnlock()
	ENDIF
EndIf

If DbSeek("QE6ENT601  ")
	If ALLTRIM(SXB->XB_CONTEM) != "Q200FilPro() .AND. QE6->QE6_SITREV == '0'" 
		RecLock("SXB",.F.)
		SXB->XB_CONTEM	:= "Q200FilPro() .AND. QE6->QE6_SITREV == '0'"
		SXB->(MsUnlock())
	ENDIF
EndIf

Aadd(aPesq,{"QL1", "6", "01", " " , " " , " ", " ","QEK->QEK_FORNEC==MV_PAR01 .AND. QEK->QEK_LOJFOR==MV_PAR02 .AND. ALLTRIM(QEK->QEK_PRODUT)==ALLTRIM(MV_PAR03) .AND. DTOS(QEK->QEK_DTENTR)==DTOS(MV_PAR04)"  })
                                                                                                         
If !dbSeek(PadR("QL1",6)+"6")
	For nI := 1 To Len(aPesq)
		RecLock("SXB",.T.)
		SXB->XB_ALIAS	:= aPesq[nI,1]
		SXB->XB_TIPO	:= aPesq[nI,2]
		SXB->XB_SEQ 	:= aPesq[nI,3]
		SXB->XB_COLUNA	:= aPesq[nI,4]
		SXB->XB_DESCRI	:= aPesq[nI,5]
		SXB->XB_DESCSPA	:= aPesq[nI,6]
		SXB->XB_DESCENG	:= aPesq[nI,7]
		SXB->XB_CONTEM	:= aPesq[nI,8]
		MsUnlock()
	Next
EndIf 

nI := 0

If !dbSeek(PadR("QL3X",6))

	Aadd(aPesq2,{"QL3X  ", "1", "01", "DB", "Produtos"               ,   " ",     " ",             "QEK" })
	Aadd(aPesq2,{"QL3X  ", "2", "01", "01", "Fornecedor\Clientes  "  ,   " ",     " ",               " " })
	Aadd(aPesq2,{"QL3X  ", "2", "02", "06", "Lote"                   ,   " ",     " ",               " " })
	Aadd(aPesq2,{"QL3X  ", "4", "01", "01", "Forn\Cliente"           ,   " ",     " ",      "QEK_FORNEC" })      
	Aadd(aPesq2,{"QL3X  ", "4", "01", "02", "Loja"                   ,   " ",     " ",      "QEK_LOJFOR" })
	Aadd(aPesq2,{"QL3X  ", "4", "01", "03", "Produto"                ,   " ",     " ",      "QEK_PRODUT" })		
	Aadd(aPesq2,{"QL3X  ", "4", "01", "04", "Revisao"                ,   " ",     " ",        "QEK_REVI" })
	Aadd(aPesq2,{"QL3X  ", "4", "02", "01", "Lote."                  ,   " ",     " ",        "QEK_LOTE" })
	Aadd(aPesq2,{"QL3X  ", "5", "01", " ",                        " ",   " ",     " ", "QEK->QEK_PRODUT" })
	Aadd(aPesq2,{"QL3X  ", "5", "02", " ",                        " ",   " ",     " ", "QEK->QEK_DTENTR" })
	Aadd(aPesq2,{"QL3X  ", "5", "03", " ",                        " ",   " ",     " ",   "QEK->QEK_LOTE" })
	Aadd(aPesq2,{"QL3X  ", "6", "01", " ",                        " ",   " ",     " ",  "QEK->QEK_FORNEC==MV_PAR01 .AND. QEK->QEK_LOJFOR==MV_PAR02" })
                                                                                                   
	For nI := 1 To Len(aPesq2)
		RecLock("SXB",.T.)
		SXB->XB_ALIAS	:= aPesq2[nI,1]
		SXB->XB_TIPO 	:= aPesq2[nI,2]
		SXB->XB_SEQ    	:= aPesq2[nI,3]
		SXB->XB_COLUNA  := aPesq2[nI,4]
		SXB->XB_DESCRI	:= aPesq2[nI,5]
		SXB->XB_DESCSPA	:= aPesq2[nI,6]
		SXB->XB_DESCENG := aPesq2[nI,7]
		SXB->XB_CONTEM	:= aPesq2[nI,8]
		MsUnlock()
	Next
	
EndIf

nI := 0

If !dbSeek(PadR("QK1X",6))

	Aadd(aPerg,{"QK1X  ", "1", "01", "DB", "Entregas 2"             ,   " ",     " ",             "QEK" })
	Aadd(aPerg,{"QK1X  ", "2", "01", "01", "Forn\Cliente"           ,   " ",     " ", "QEK->QEK_FORNEC" }) 
	Aadd(aPerg,{"QK1X  ", "4", "01", "01", "Forn\Cliente"           ,   " ",     " ", "QEK->QEK_FORNEC" })     
	Aadd(aPerg,{"QK1X  ", "4", "01", "02", "Loja"                   ,   " ",     " ", "QEK->QEK_LOJFOR" })
	Aadd(aPerg,{"QK1X  ", "4", "01", "03", "Produto"                ,   " ",     " ", "QEK->QEK_PRODUT" })		
	Aadd(aPerg,{"QK1X  ", "4", "01", "04", "Data da Entrega"        ,   " ",     " ", "QEK->QEK_DTENTR" })
	Aadd(aPerg,{"QK1X  ", "4", "01", "05", "Lote."                  ,   " ",     " ",   "QEK->QEK_LOTE" })
	Aadd(aPerg,{"QK1X  ", "4", "01", "06", "Inspeciona/Cert,"       ,   " ",     " ", "QEK->QEK_VERIFI" })
	Aadd(aPerg,{"QK1X  ", "5", "01", " ",                        " ",   " ",     " ", "QEK->QEK_DTENTR" })
	Aadd(aPerg,{"QK1X  ", "5", "02", " ",                        " ",   " ",     " ",   "QEK->QEK_LOTE" })
	Aadd(aPerg,{"QK1X  ", "6", "01", " ",                        " ",   " ",     " ",  "QEK->QEK_FORNEC==MV_PAR01 .AND. QEK->QEK_LOJFOR==MV_PAR02 .AND. ALLTRIM(QEK->QEK_PRODUT)==ALLTRIM(MV_PAR03)" })
                                                                                                   
	For nI := 1 To Len(aPerg)
		RecLock("SXB",.T.)
		SXB->XB_ALIAS	:= aPerg[nI,1]
		SXB->XB_TIPO 	:= aPerg[nI,2]
		SXB->XB_SEQ    	:= aPerg[nI,3]
		SXB->XB_COLUNA  := aPerg[nI,4]
		SXB->XB_DESCRI	:= aPerg[nI,5]
		SXB->XB_DESCSPA	:= aPerg[nI,6]
		SXB->XB_DESCENG := aPerg[nI,7]
		SXB->XB_CONTEM	:= aPerg[nI,8]
		MsUnlock()
	Next
	
EndIf
If DbSeek("SAG   40103")
	If ALLTRIM(SXB->XB_CONTEM) != 'IIF(__LANGUAGE == "PORTUGUESE", SAG->AG_DESCPO,IIF(__LANGUAGE == "SPANISH", SAG->AG_DESCES,SAG->AG_DESCIN))' 
		RecLock("SXB",.F.)
		SXB->XB_CONTEM	:= 'IIF(__LANGUAGE == "PORTUGUESE", SAG->AG_DESCPO,IIF(__LANGUAGE == "SPANISH", SAG->AG_DESCES,SAG->AG_DESCIN))'
		MsUnlock()
	ENDIF
EndIf    


aPesq	:= {{"QAD", "1", "01", "DB", "Departamento/setor"	, "QAD"												},;
			{"QAD", "2", "01", "01", "Codigo"	      		, " "												},;
			{"QAD", "4", "01", "01", "Codigo"    			, "QAD->QAD_CUSTO"									},;
			{"QAD", "4", "01", "02", "Descricao"			, "QAD->QAD_DESC"									},;
			{"QAD", "5", "01", "  ", " "					, "QAD->QAD_CUSTO"									},;
			{"QAD", "6", "01", "  ", " "					, 'QAD->QAD_STATUS=="1"'							} }

dbSelectArea("SXB")
dbSetOrder(1)
If !dbSeek("QAD")
	For nI := 1 To Len(aPesq)
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := aPesq[nI][1]
		SXB->XB_TIPO    := aPesq[nI][2]
		SXB->XB_SEQ     := aPesq[nI][3]
		SXB->XB_COLUNA  := aPesq[nI][4]
		SXB->XB_DESCRI  := aPesq[nI][5]
		SXB->XB_CONTEM  := aPesq[nI][6]
		MsUnLock()
	Next
Endif      

If !dbSeek(PadR("ICAL",6))
	aPesq	:= {{"ICAL", "1", "01", "DB", "Instr. Calibrados"  	, "QM6"												},;
				{"ICAL", "2", "01", "02", "Instr + Rev.in"		, " "												},;
				{"ICAL", "4", "01", "01", "Instrumento"			, "QM6_INSTR"										},;
				{"ICAL", "4", "01", "02", "Rev.Instr."			, "QM6_REVINS"										},;
				{"ICAL", "4", "01", "03", "Val.Calib."		    , "QM6_VALDAF"										},;
				{"ICAL", "4", "01", "04", "Familia"				, "QM6_TIPO" 										},;
				{"ICAL", "5", "01", "  ", " "					, "QM6->QM6_INSTR"									},;
				{"ICAL", "6", "01", "  ", " "					, "Q215FilSX2()"        							} }
	

	dbSelectArea("SXB")
	dbSetOrder(1)
	If !dbSeek("ICAL")
		For nI := 1 To Len(aPesq)
			RecLock("SXB",.T.)
			SXB->XB_ALIAS   := aPesq[nI][1]
			SXB->XB_TIPO    := aPesq[nI][2]
			SXB->XB_SEQ     := aPesq[nI][3]
			SXB->XB_COLUNA  := aPesq[nI][4]
			SXB->XB_DESCRI  := aPesq[nI][5]
			SXB->XB_CONTEM  := aPesq[nI][6]
			MsUnLock()
		Next
	Endif
Endif 

If dbSeek("QE5USU202") .and. XB_COLUNA <> '03'
	RecLock("SXB",.F.)
	SXB->XB_COLUNA  := '03'
	SXB->XB_DESCRI	:= 'Nome + Codigo'
	SXB->XB_DESCSPA	:= 'Nombre + Codigo'
	SXB->XB_DESCENG   := 'Name + Code'
	MsUnlock()
EndIf	

If !dbSeek(PadR("QEK3",6))
	aPesq	:= {{"QEK3", "1", "01", "DB", "Nota e Item"  	, "QEK"											},;
				{"QEK3", "2", "01", "01", "Produto"		, " "												},;
				{"QEK3", "4", "01", "01", "Produto"		, "QEK_PRODUT"									},;
				{"QEK3", "4", "01", "02", "Nota Fiscal"	, "QEK_NTFISC"									},;
				{"QEK3", "4", "01", "03", "Serie N.F."		, "QEK_SERINF"									},;
				{"QEK3", "5", "01", "  ", " "				, "QEK->QEK_NTFISC"								},;
				{"QEK3", "5", "02", "  ", " "				, "QEK->QEK_SERINF"        						} }
	
   dbSelectArea("SXB")
	dbSetOrder(1)
	If !dbSeek("QEK3")
		For nI := 1 To Len(aPesq)
			RecLock("SXB",.T.)
			SXB->XB_ALIAS   := aPesq[nI][1]
			SXB->XB_TIPO    := aPesq[nI][2]
			SXB->XB_SEQ     := aPesq[nI][3]
			SXB->XB_COLUNA  := aPesq[nI][4]
			SXB->XB_DESCRI  := aPesq[nI][5]
			SXB->XB_CONTEM  := aPesq[nI][6]
			MsUnLock()
		Next
	Endif
Endif 

RestArea(aArea)

Return NIL
           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIEM040   ºAutor  ³Iolanda Vilanova    º Data ³  04/16/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Ajuste no SX1                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
        
Static Function AjustaSX1
Local aArea := GetArea()
Local cPerg := PadR("QER200",10)

DBSelectArea("SX1")
DBSetOrder(1)

If DBSeek("QEM040    16")
	RecLock("SX1",.F.)
	SX1->X1_TAMANHO := 4
	MSUnlock()
EndIf 

If DBSeek("QEM040    17")
	RecLock("SX1",.F.)
	SX1->X1_TAMANHO := 4
	MSUnlock()
EndIf 

If DBSeek("QEM040    01")
	RecLock("SX1",.F.)
	SX1->X1_TAMANHO := TamSx3("QE6_PRODUT")[1]
	MSUnlock()
EndIf 

If DBSeek("QEM050    17")
	RecLock("SX1",.F.)
	SX1->X1_TAMANHO := 4
	MSUnlock()
EndIf 

If DBSeek("QEM050    18")
	RecLock("SX1",.F.)
	SX1->X1_TAMANHO := 4
	MSUnlock()
EndIf 

If (SX1->(dbSeek(cPerg+"03")))
	If Alltrim(Upper(SX1->X1_F3)) <> "QL3X"
	     RecLock("SX1",.F.)
		 SX1->X1_F3 := "QL3X"
		 MsUnlock()        
	Endif		 
Endif   

If (SX1->(dbSeek(cPerg+"04")))
	If Alltrim(Upper(SX1->X1_F3)) <> "QK1X"
	     RecLock("SX1",.F.)
		 SX1->X1_F3 := "QK1X"
		 MsUnlock()        
	Endif		 
Endif  

RestArea(aArea)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³QIEREINSP ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 15.05.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se foi habilitado o Processo de Reinspecao de      ³±±
±±³          ³Produto no mesmo Dia.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QIEReinsp()

Local aArea		:= GetArea()
Local aAreaSIX	:= SIX->(GetArea())
Local aAreaSX2	:= SX2->(GetArea())
Local lQReinsp	:= GetNewPar("MV_QREINSP",.F.)
Local lQNumSeq	:= (QEL->(FieldPos("QEL_NUMSEQ")) > 0 .And. QER->(FieldPos("QER_NUMSEQ")) > 0)
Local lRet		:= .F.

If lQReinsp
	If lQNumSeq
		SIX->(dbSelectArea("SIX"))
		SIX->(dbSetOrder(1))
		If SIX->(dbSeek("QEL3"))
			If "QEL_NUMSEQ" $ Upper(SIX->CHAVE)
				lRet := .T.
			Else
				lRet := .F.
			Endif
		Endif
		If lRet
			If SIX->(dbSeek("QER5"))
				If "QER_NUMSEQ" $ Upper(SIX->CHAVE)
					lRet := .T.
				Else
					lRet := .F.
				Endif
			Endif
		Endif

		If lRet
			SX2->(dbSelectArea("SX2"))
			SX2->(dbSetOrder(1))
			If SX2->(dbSeek("QEL"))
				If "QEL_NUMSEQ" $ Upper(SX2->X2_UNICO)
					lRet := .T.
				Else
					lRet := .F.
				Endif
			Endif
			If lRet
				If SX2->(dbSeek("QER"))
					If "QER_NUMSEQ" $ Upper(SX2->X2_UNICO)
						lRet := .T.
					Else
						lRet := .F.
					Endif
				Endif
			Endif
		Endif
	Endif
	If !lRet
		MsgStop(OemToAnsi(STR0024)+CHR(13)+;			//"O processo de Reinspeção de Produto no mesmo Dia, foi habilitado através do parâmetro"
				OemToAnsi(STR0025)+CHR(13)+CHR(13)+;	//"'MV_QREINSP', porém há dados que não foram atualizados."
				OemToAnsi(STR0026),OemToAnsi(STR0027))	//"Favor executar os procedimentos descritos no Boletim Técnico Reinspeção de Produtos."##"ATENÇÃO!"
	Endif
Endif

RestArea(aAreaSX2)
RestArea(aAreaSIX)
RestArea(aArea)

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIEXFUN   ºAutor  ³Andre Maximo        º Data ³  25/02/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  AjustaSX3                                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX3()
Local aArea  := GetArea()
local aStruct

DbSelectARea("SX3")
DbSetOrder(2)

	  
If SX3->(!MsSeek("QEL_NOMRES"))
		RecLock('SX3', .T.)
		SX3->X3_ARQUIVO := 'QEL'
		SX3->X3_ORDEM   := '29'
		SX3->X3_CAMPO   := 'QEL_NOMRES'
		SX3->X3_TIPO    := 'C'
		SX3->X3_TAMANHO := 30
		SX3->X3_DECIMAL := 0
		SX3->X3_TITULO  := 'Responsavel'
		SX3->X3_DESCRIC := 'Responsavel'
		SX3->X3_PICTURE := '@!'
		SX3->X3_USADO   := '€€€€€€€€€€€€€€ '
		SX3->X3_RELACAO := ""
		SX3->X3_NIVEL   := 0
		SX3->X3_RESERV  := 'şÀ'
		SX3->X3_VISUAL  := 'V'
		SX3->X3_CONTEXT := 'R'
		SX3->X3_PROPRI  := 'S'
		MsUnLock()    
	    X31UpdTable ("QEL") 
ElseIF Alltrim(SX3->X3_RELACAO) == 'QA_NUSR(,,.F.,"N")'
		RecLock('SX3', .F.)
		SX3->X3_RELACAO := ""
		MsUnLock()
EndIf

aStruct:=QEL->(DbStruct())
If aScan(aStruct,{|x| AllTrim(x[1]) == "QEL_NOMRES"}) == 0 	
	QEL->(DbCloseArea()) 
    X31UpdTable("QEL")    
EndIf
	
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIEXFUN   ºAutor  ³Andre Maximo        º Data ³  26/02/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  AjustaSX7                                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX7()

Local aArea	:= GetArea()

dbSelectArea("SX7")
dbSetOrder(1)

If !SX7->(MsSeek(Alltrim("QEL_LAUDO")))
	Reclock("SX7",.T.)
	SX7->X7_CAMPO	:= "QEL_LAUDO" 
	SX7->X7_SEQUENC	:= "001"
	SX7->X7_REGRA	:= ALLTRIM('iif (!Empty(QEL_LAUDO) ,QA_NUSR(,,.F.,"N")," ")')
	SX7->X7_CDOMIN	:= "QEL_NOMRES" 
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_ALIAS	:= "QEL"
	SX7->X7_ORDEM	:= 1
	SX7->X7_CHAVE	:= ""
	SX7->X7_PROPRI:= "S"
	MsUnLock()	
Elseif SX7->(MsSeek(Alltrim("QEL_LAUDO"))) .And. Empty(SX7->X7_ALIAS)
		Reclock("SX7",.F.)
		SX7->X7_ALIAS	:= "QEL"
		SX7->X7_ORDEM	:= 1
		MsUnLock()	
EndIf 

If SX7->(MsSeek(Alltrim("QEL_LAUDO"))) .And. Alltrim(SX7->X7_REGRA)==ALLTRIM('QA_NUSR(,,.F.,"N")') .Or.; 
		Alltrim(SX7->X7_REGRA)==ALLTRIM('iif (!Empty(QEL_LAUDO) ,QA_NUSR(,,.F.,"N"),NIL)') .or.;
		Alltrim(SX7->X7_REGRA)==ALLTRIM('iif (!Empty(QEL_LAUDO) ,QA_NUSR(,,.F.,"N"),Nil)') 
		Reclock("SX7",.F.)
		SX7->X7_REGRA	:= ALLTRIM('iif (!Empty(QEL_LAUDO) ,QA_NUSR(,,.F.,"N")," ")')
		SX7->X7_ORDEM	:= 1		  
		MsUnLock()	
Endif

RestArea(aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIEXFUN   ºAutor  ³Iolanda Vilanova    º Data ³  12/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  AjustaSX6                                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
  
Static Function AJUSTASX6()

dbSelectArea("SX6")
dbSetOrder(1)

If !GetMv("MV_QENTQEK", .T.)
	RecLock("SX6", .T.)
	SX6->X6_FIL      := "  "
	SX6->X6_VAR      := "MV_QENTQEK"
	SX6->X6_TIPO     := "C"
	SX6->X6_DESCRIC  := "Considera os registros da QEK no calculo de "	                   
	SX6->X6_DESC1    := "Geracao de Qualidade.(1 = SIM/  2=NAO)"  
	SX6->X6_CONTEUD  := "2"
	MsUnlock()
EndIf

If GetMv("MV_QNAOCER", .T.)
	If Alltrim(SX6->X6_DESC1) = "Skip-Lote, serao consideradas no Calculo do IQF"   
		RecLock("SX6", .F.)
		SX6->X6_DESC1    	:= "Skip-Lote, nao serao consideradas no Calculo do"
		SX6->X6_DESC2		:= "IQF Mensal."		  
		SX6->X6_DSCSPA1		:= "Skip-Lote, no se consideraran al calcular el IQF"
		SX6->X6_DSCENG1		:= "Basis will not be considered when calculating"
		SX6->X6_DSCENG2		:= "Monthly IQF."
		MsUnlock()
	Endif	
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AJNB5426 º Autor ³ Paulo Fco. Cruz Nt. º Data ³ 25.05.2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta as amostras de planos tipo simples conforme a norma º±±
±±º			 ³ NBR5426													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAQIE/SIGAQIP											  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
  
Function AJNB5426()
Local cNorma	:= "NB5426"
Local cSeq		:= "0"
Local cAliasQA7	:= "QA7"
Local nI		:= 0
Local aAmost	:= {}
Local aAmostP	:= {}
Local nTamNQA := TamSX3("QA7_NQA")[1]

dbSelectArea("QA7") 
dbSetOrder(3)

If QA7->(dbseek(xFilial("QA7")+"NB5426"+Padr("1.5",nTamNQA)+"G"+"0"))
	If QA7->QA7_NO_AMO = 32
		Return // Ajuste ja efetuado
	EndIf
Else
	Return // Registro da norma inexistente
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aAmost[x,1]: CODAMO						³
//³ aAmost[x,2]: TAM AMO ATENUADA			³
//³ aAmost[x,3]: TAM AMO NORMAL				³
//³ aAmost[x,4]: TAM AMO SEVERA				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aAmostP,{"A",2		,2		,2	 	})
aAdd(aAmostP,{"B",2		,3		,3	 	})
aAdd(aAmostP,{"C",2		,5		,5	 	})
aAdd(aAmostP,{"D",3		,8 		,8	 	})
aAdd(aAmostP,{"E",5		,13 	,13 	})
aAdd(aAmostP,{"F",8		,20 	,20 	})
aAdd(aAmostP,{"G",13	,32 	,32 	})
aAdd(aAmostP,{"H",20	,50 	,50 	})
aAdd(aAmostP,{"J",32	,80 	,80 	})
aAdd(aAmostP,{"K",50	,125 	,125 	})
aAdd(aAmostP,{"L",80	,200 	,200 	})
aAdd(aAmostP,{"M",125	,315 	,315 	})
aAdd(aAmostP,{"N",200	,500 	,500 	})
aAdd(aAmostP,{"P",315	,800 	,800 	})
aAdd(aAmostP,{"Q",500	,1250 	,1250 	})
aAdd(aAmostP,{"R",800	,2000 	,2000 	})
aAdd(aAmostP,{"S",0		,0 		,3150 	})

aAmost := Aclone(aAmostP)

dbSelectArea("QA7")
dbSetOrder(4) //QA7_FILIAL+QA7_PLANO+QA7_CODAMO+QA7_NQA

For nI := 1 To Len(aAmost)

	#IFDEF TOP
	If TcSrvType() <> "AS/400"
	
		cAliasQA7 := GetNextAlias()	
		
		cQuery := "SELECT QA7.QA7_FILIAL, QA7.QA7_PLANO, QA7.QA7_CODAMO, QA7.QA7_SEQUE, QA7.R_E_C_N_O_ RECNO  "
		cQuery += "	FROM "+RetSqlName("QA7")+" QA7 "
		cQuery += "	WHERE "
		cQuery += "	 QA7.QA7_FILIAL	= '"+xFilial("QA7")+"' AND "
		cQuery += "	 QA7.QA7_PLANO	= '"+cNorma+"' AND "
		cQuery += "	 QA7.QA7_SEQUE	= '"+cSeq+"' AND "
		cQuery += "	 QA7.QA7_CODAMO	= '"+aAmost[nI,1]+"' AND "
		cQuery += "	 QA7.D_E_L_E_T_ <> '*' "
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., 'TOPCONN', TcGenQry(,,cQuery), cAliasQA7, .T., .F.)
	Else
	#ENDIF

		QA7->(dbSeek(xFilial("QA7")+cNorma+aAmost[nI,1]))

	#IFDEF TOP
	EndIf
	#ENDIF
	
	While (cAliasQA7)->(!Eof()) .And. (cAliasQA7)->QA7_FILIAL	== xFilial("QA7") .And. (cAliasQA7)->QA7_PLANO	== cNorma .And. ;
	(cAliasQA7)->QA7_CODAMO	== aAmost[nI,1]
	
		If (cAliasQA7)->QA7_SEQUE == cSeq
		
		#IFDEF TOP
			QA7->(DbGoTo((cAliasQA7)->RECNO))
		#ENDIF
			
			//Ajuste de N.Q.A. para Norma NBR-5426
			If ALLTRIM(QA7->QA7_NQA) == "0.010"
				aAmost[nI,3] := 1250
				If ALLTRIM(QA7->QA7_CODAMO) <> "S"
					aAmost[nI,4] := 2000
				Else
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "0.015"
				aAmost[nI,3] := 800
				If ALLTRIM(QA7->QA7_CODAMO) <> "S"
					aAmost[nI,4] := 1250
				Else
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "0.025"
				If ALLTRIM(QA7->QA7_CODAMO) $ "S/R/Q"
					aAmost[nI,3] := 2000
					aAmost[nI,4] := 3150
				Else
					aAmost[nI,3] := 500
					aAmost[nI,4] := 800
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "0.040"
				If !(ALLTRIM(QA7->QA7_CODAMO) $ "S/R/Q/P")
					aAmost[nI,3] := 315
					aAmost[nI,4] := 500
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "P/Q"
					aAmost[nI,3] := 1250
					aAmost[nI,4] := 2000
				Else
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "0.065"
				If !(ALLTRIM(QA7->QA7_CODAMO) $ "S/R/Q/P/N")
					aAmost[nI,3] := 200
					aAmost[nI,4] := 315
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "N/P"
					aAmost[nI,3] := 800
					aAmost[nI,4] := 1250
				Else
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif QA7->QA7_NQA == "0.10"
				If !(ALLTRIM(QA7->QA7_CODAMO) $ "S/R/Q/P/N/M")
					aAmost[nI,3] := 125
					aAmost[nI,4] := 200
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "M/N"
					aAmost[nI,3] := 500
					aAmost[nI,4] := 800
				Else
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "0.15"
				If !(ALLTRIM(QA7->QA7_CODAMO) $ "S/R/Q/P/N/M/L")
					aAmost[nI,3] := 80
					aAmost[nI,4] := 125
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "L/M"
					aAmost[nI,3] := 315
					aAmost[nI,4] := 500
				Else
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "0.25"
				If !(ALLTRIM(QA7->QA7_CODAMO) $ "S/R/Q/P/N/M/L/K")
					aAmost[nI,3] := 50
					aAmost[nI,4] := 80
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "K/L"
					aAmost[nI,3] := 200
					aAmost[nI,4] := 315
				Else
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "0.40"
				If !(ALLTRIM(QA7->QA7_CODAMO) $ "S/R/Q/P/N/M/L/K/J")
					aAmost[nI,3] := 32
					aAmost[nI,4] := 50
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "J/K"
					aAmost[nI,3] := 125
					aAmost[nI,4] := 200
				Else
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "0.65"
				If !(ALLTRIM(QA7->QA7_CODAMO) $ "S/R/Q/P/N/M/L/K/J/H")
					aAmost[nI,3] := 20
					aAmost[nI,4] := 32
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "H/J"
					aAmost[nI,3] := 80
					aAmost[nI,4] := 125
				Else
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "1.0"
				If ALLTRIM(QA7->QA7_CODAMO) == "R"
					aAmost[nI,2] := 800
					aAmost[nI,3] := 1250
					aAmost[nI,4] := 1250
				Elseif ALLTRIM(QA7->QA7_CODAMO) == "G/H"
					aAmost[nI,2] := 32
					aAmost[nI,3] := 50
					aAmost[nI,4] := 80
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "A/B/C/D/F"
					aAmost[nI,3] := 13
					aAmost[nI,4] := 20
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "1.5"
				If ALLTRIM(QA7->QA7_CODAMO) $ "R/Q"
					aAmost[nI,2] := 500
					aAmost[nI,3] := 800
					aAmost[nI,4] := 800
				Elseif ALLTRIM(QA7->QA7_CODAMO) == "F/G"
					aAmost[nI,2] := 20
					aAmost[nI,3] := 32
					aAmost[nI,4] := 50
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "A/B/C/E"
					aAmost[nI,3] := 8
					aAmost[nI,4] := 13
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "2.5"
				If ALLTRIM(QA7->QA7_CODAMO) $ "R/Q/P"
					aAmost[nI,2] := 315
					aAmost[nI,3] := 500
					aAmost[nI,4] := 500
				Elseif ALLTRIM(QA7->QA7_CODAMO) == "E/F"
					aAmost[nI,2] := 13
					aAmost[nI,3] := 20
					aAmost[nI,4] := 32
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "A/B/C/D"
					aAmost[nI,3] := 5
					aAmost[nI,4] := 8
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "4.0"
				If ALLTRIM(QA7->QA7_CODAMO) $ "R/Q/P/N"
					aAmost[nI,2] := 200
					aAmost[nI,3] := 315
					aAmost[nI,4] := 315
				Elseif ALLTRIM(QA7->QA7_CODAMO) == "D/E"
					aAmost[nI,2] := 8
					aAmost[nI,3] := 13
					aAmost[nI,4] := 20
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "A/B/C"
					aAmost[nI,3] := 3
					aAmost[nI,4] := 5
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "6.5"
				If ALLTRIM(QA7->QA7_CODAMO) $ "R/Q/P/N/M"
					aAmost[nI,2] := 125
					aAmost[nI,3] := 200
					aAmost[nI,4] := 200
				Elseif ALLTRIM(QA7->QA7_CODAMO) == "C/D"
					aAmost[nI,2] := 5
					aAmost[nI,3] := 8
					aAmost[nI,4] := 13
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "A/B"
					aAmost[nI,3] := 2
					aAmost[nI,4] := 3
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "10"
				If ALLTRIM(QA7->QA7_CODAMO) $ "R/Q/P/N/M/L"
					aAmost[nI,2] := 80
					aAmost[nI,3] := 125
					aAmost[nI,4] := 125
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "A/B/C"
					aAmost[nI,3] := 5
					aAmost[nI,4] := 8
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "15"
				If ALLTRIM(QA7->QA7_CODAMO) $ "R/Q/P/N/M/L/K"
					aAmost[nI,2] := 50
					aAmost[nI,3] := 80
					aAmost[nI,4] := 80
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "A/B"
					aAmost[nI,3] := 3
					aAmost[nI,4] := 5
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "25"
				If ALLTRIM(QA7->QA7_CODAMO) $ "R/Q/P/N/M/L/K/J"
					aAmost[nI,2] := 32
					aAmost[nI,3] := 50
					aAmost[nI,4] := 50
				Elseif ALLTRIM(QA7->QA7_CODAMO) $ "A"
					aAmost[nI,4] := 2
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]				
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "40"
				If ALLTRIM(QA7->QA7_CODAMO) $ "R/Q/P/N/M/L/K/J/H"
					aAmost[nI,2] := 20
					aAmost[nI,3] := 32
					aAmost[nI,4] := 32
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "65"
				If ALLTRIM(QA7->QA7_CODAMO) $ "R/Q/P/N/M/L/K/J/H/G"
					aAmost[nI,2] := 13
					aAmost[nI,3] := 20
					aAmost[nI,4] := 20
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "100"
				If !(ALLTRIM(QA7->QA7_CODAMO) $ "D/E")
					aAmost[nI,2] := 8
					If !(ALLTRIM(QA7->QA7_CODAMO) $ "A/B/C")
						aAmost[nI,3] := 13
						aAmost[nI,4] := 13
					Endif
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "150"
				If !(ALLTRIM(QA7->QA7_CODAMO) $ "D/E")
					aAmost[nI,2] := 8
					If !(ALLTRIM(QA7->QA7_CODAMO) $ "A/B/C")
						aAmost[nI,3] := 13
						aAmost[nI,4] := 13
					Endif
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]	
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "250"
				If !(ALLTRIM(QA7->QA7_CODAMO) $ "D/E")
					aAmost[nI,2] := 8
					If !(ALLTRIM(QA7->QA7_CODAMO) $ "A/B/C")
						aAmost[nI,3] := 13
						aAmost[nI,4] := 13
					Endif
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "400"
				If ALLTRIM(QA7->QA7_CODAMO) <> "D"
					aAmost[nI,2] := 5
					If !(ALLTRIM(QA7->QA7_CODAMO) $ "A/B/C")
						aAmost[nI,3] := 8
						aAmost[nI,4] := 8
					Endif
				Else
					aAmost[nI,2] := aAmostP[nI,2]
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "650"
				If !(ALLTRIM(QA7->QA7_CODAMO) $ "A/B/C")
					aAmost[nI,3] := 5
					aAmost[nI,4] := 5
				Else
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Elseif ALLTRIM(QA7->QA7_NQA) == "1000" 	
				If !(ALLTRIM(QA7->QA7_CODAMO) $ "A/B")
					aAmost[nI,3] := 3
					aAmost[nI,4] := 3
				Else
					aAmost[nI,3] := aAmostP[nI,3]
					aAmost[nI,4] := aAmostP[nI,4]
				Endif
			Endif
			
			RecLock("QA7",.F.)
			QA7->QA7_AT_AMO := aAmost[nI,2]
			QA7->QA7_NO_AMO := aAmost[nI,3]
			QA7->QA7_SE_AMO := aAmost[nI,4]
			QA7->(MsUnlock())
		EndIf
		
		(cAliasQA7)->(DbSkip())
	EndDo

	#IFDEF TOP
	(cAliasQA7)->(DbCloseArea())
	#ENDIF
Next

QA7->(DbCloseArea())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaHelp    ³ Autor ³Robson Sales          ³ Data ³29.05.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta os helps                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaHelp()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function AjustaHelp()

Local aArea 	:= GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}

If AliasInDic("QE6")
	aHelpPor	:=	{"Selecione a opcao 'Sim' se a ",;
					"documentacao esta condicionada ",;
					"pelo periodo estabelecido na NBR,",;
					" ou 'Nao', caso contrario."}
	PutHelp("PQE6_DOCOBR",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AJ5426_5429 ºAutor ³ Rafael Duram Santos ºData ³07.11.2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta as amostras de planos das normas NBR5426 / NBR5429  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAQIE/SIGAQIP		 	               					    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
  
Function AJ5426_5429()

Local aEstrutAjt	:= {"QA7_AT_ACE","QA7_AT_REJ","QA7_AT_AMO","QA7_NO_ACE","QA7_NO_REJ",;
						"QA7_NO_AMO","QA7_SE_ACE","QA7_SE_REJ","QA7_SE_AMO"}

Local nPosAceAte	:= Ascan(aEstrutAjt,"QA7_AT_ACE")
Local nPosRejAte	:= Ascan(aEstrutAjt,"QA7_AT_REJ")
Local nPosAmoAte	:= Ascan(aEstrutAjt,"QA7_AT_AMO")
Local nPosAceNor	:= Ascan(aEstrutAjt,"QA7_NO_ACE")
Local nPosRejNor	:= Ascan(aEstrutAjt,"QA7_NO_REJ")
Local nPosAmoNor	:= Ascan(aEstrutAjt,"QA7_NO_AMO")
Local nPosAceSev	:= Ascan(aEstrutAjt,"QA7_SE_ACE")
Local nPosRejSev	:= Ascan(aEstrutAjt,"QA7_SE_REJ")
Local nPosAmoSev	:= Ascan(aEstrutAjt,"QA7_SE_AMO")
Local aAjuste		:= {}

Local aAreaAnt	:= GetArea()
Local aAreaQA7	:= QA7->(GetArea())
Local cFiltro		:= "QA7_PLANO == 'NB5426' .And. (QA7_SEQUE <> '0' .Or. QA7_NQA == '1.0')"
Local nTamNQA 	:= TamSX3("QA7_NQA")[1]

dbSelectArea("QA7") 
QA7->(dbSetOrder(3))

If QA7->(MsSeek(xFilial("QA7")+"NB5426"+"0.010"+"A"+"1"))
	If QA7->QA7_NO_AMO = 800
		Return // Ajuste ja efetuado
	EndIf
Else
	Return // Registro da norma inexistente
EndIf

dbSelectArea("QA7") 
QA7->(dbSetOrder(3))
QA7->(dbSetFilter({|| &(cFiltro)},cFiltro))
QA7->(dbGoTop())

// Ajusta NBR5426
While QA7->(!Eof())

	aAjuste := {"","","","","","","","",""} // Zera o array para um novo ajuste

	If Alltrim(QA7->QA7_NQA) == "0.010"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			aAjuste[nPosAmoNor] := 800
			aAjuste[nPosAmoSev] := 1250
			aAjuste[nPosAmoAte] := 315
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "0.015"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			aAjuste[nPosAmoNor] := 500
			aAjuste[nPosAmoSev] := 800
			aAjuste[nPosAmoAte] := 200
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "0.025"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B/C/D/E/F/G/H/J/K/L/M/N/P"
				aAjuste[nPosAmoNor] := 315
				aAjuste[nPosAmoSev] := 500
				aAjuste[nPosAmoAte] := 125
			Elseif Alltrim(QA7->QA7_CODAMO) == "Q"
				aAjuste[nPosAmoNor] := 1250
				aAjuste[nPosAmoSev] := 2000
				aAjuste[nPosAmoAte] := 500
				aAjuste[nPosAceNor] := 0.00
				aAjuste[nPosRejAte] := 2.00
			Elseif Alltrim(QA7->QA7_CODAMO) == "R"	
				aAjuste[nPosAmoSev] := 2000
				aAjuste[nPosRejNor] := 2.00
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "0.040"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B/C/D/E/F/G/H/J/K/L/M/N"
				aAjuste[nPosAmoNor] := 200
				aAjuste[nPosAmoSev] := 315
				aAjuste[nPosAmoAte] := 80
			Elseif Alltrim(QA7->QA7_CODAMO) == "P"
				aAjuste[nPosAmoNor] := 800
				aAjuste[nPosAmoSev] := 1250
				aAjuste[nPosAmoAte] := 315
				aAjuste[nPosRejNor] := 2.00
			Elseif Alltrim(QA7->QA7_CODAMO) == "Q"
				aAjuste[nPosAmoNor] := 1250
				aAjuste[nPosAmoSev] := 1250
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "0.065"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B/C/D/E/F/G/H/J/K/L/M"
				aAjuste[nPosAmoNor] := 125
				aAjuste[nPosAmoSev] := 200
				aAjuste[nPosAmoAte] := 50
			Elseif Alltrim(QA7->QA7_CODAMO) == "N"
				aAjuste[nPosAmoNor] := 500
				aAjuste[nPosAmoSev] := 800
				aAjuste[nPosAmoAte] := 200
			Elseif Alltrim(QA7->QA7_CODAMO) == "P"
				aAjuste[nPosAmoSev] := 800
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "0.10"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B/C/D/E/F/G/H/J/K/L"
				aAjuste[nPosAmoNor] := 80
				aAjuste[nPosAmoSev] := 125
				aAjuste[nPosAmoAte] := 32
			Elseif Alltrim(QA7->QA7_CODAMO) == "M"
				aAjuste[nPosAmoNor] := 315
				aAjuste[nPosAmoSev] := 500
				aAjuste[nPosAmoAte] := 125
			Elseif Alltrim(QA7->QA7_CODAMO) == "N"
				aAjuste[nPosAmoSev] := 500
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "0.15"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B/C/D/E/F/G/H/J/K"
				aAjuste[nPosAmoNor] := 50
				aAjuste[nPosAmoSev] := 80
				aAjuste[nPosAmoAte] := 20
			Elseif Alltrim(QA7->QA7_CODAMO) == "L"
				aAjuste[nPosAmoNor] := 200
				aAjuste[nPosAmoSev] := 315
				aAjuste[nPosAmoAte] := 80
			Elseif Alltrim(QA7->QA7_CODAMO) == "M"
				aAjuste[nPosAmoSev] := 315
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "0.25"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B/C/D/E/F/G/H/J"
				aAjuste[nPosAmoNor] := 32
				aAjuste[nPosAmoSev] := 50
				aAjuste[nPosAmoAte] := 13
			Elseif Alltrim(QA7->QA7_CODAMO) == "K"
				aAjuste[nPosAmoNor] := 125
				aAjuste[nPosAmoSev] := 200
				aAjuste[nPosAmoAte] := 50
			Elseif Alltrim(QA7->QA7_CODAMO) == "L"
				aAjuste[nPosAmoSev] := 200
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "0.40"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B/C/D/E/F/G/H"
				aAjuste[nPosAmoNor] := 20
				aAjuste[nPosAmoSev] := 32
				aAjuste[nPosAmoAte] := 8
			Elseif Alltrim(QA7->QA7_CODAMO) == "J"
				aAjuste[nPosAmoNor] := 80
				aAjuste[nPosAmoSev] := 125
				aAjuste[nPosAmoAte] := 32
			Elseif Alltrim(QA7->QA7_CODAMO) == "K"
				aAjuste[nPosAmoSev] := 125
			Endif		
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "0.65"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B/C/D/E/F/G"
				aAjuste[nPosAmoNor] := 13
				aAjuste[nPosAmoSev] := 20
				aAjuste[nPosAmoAte] := 5
			Elseif Alltrim(QA7->QA7_CODAMO) == "H"
				aAjuste[nPosAmoNor] := 50
				aAjuste[nPosAmoSev] := 80
				aAjuste[nPosAmoAte] := 20
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "1.0"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B/C/D/E/F"
				aAjuste[nPosAmoNor] := 8
				aAjuste[nPosAmoSev] := 13
				aAjuste[nPosAmoAte] := 3
			Elseif Alltrim(QA7->QA7_CODAMO) == "G"
				aAjuste[nPosAmoNor] := 32
				aAjuste[nPosAmoSev] := 50
				aAjuste[nPosAmoAte] := 13
			Elseif Alltrim(QA7->QA7_CODAMO) == "H"
				aAjuste[nPosAmoSev] := 50
			Elseif Alltrim(QA7->QA7_CODAMO) == "R"
				aAjuste[nPosAmoNor] := 800
				aAjuste[nPosAmoSev] := 800
				aAjuste[nPosAmoAte] := 315
			Endif
		Else // Amostragem Simples
			If Alltrim(QA7->QA7_CODAMO) == "G"
				aAjuste[nPosAmoNor] := 80
			Elseif Alltrim(QA7->QA7_CODAMO) == "H"
				aAjuste[nPosAmoNor] := 80
			Elseif Alltrim(QA7->QA7_CODAMO) == "J"
				aAjuste[nPosRejAte] := 3.00
			Elseif Alltrim(QA7->QA7_CODAMO) == "M"
				aAjuste[nPosAceAte] := 3.00
			Elseif Alltrim(QA7->QA7_CODAMO) == "N"
				aAjuste[nPosRejAte] := 8.00
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "1.5"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B/C/D/E"
				aAjuste[nPosAmoNor] := 5
				aAjuste[nPosAmoSev] := 8
			Elseif Alltrim(QA7->QA7_CODAMO) == "F"
				aAjuste[nPosAmoNor] := 20
				aAjuste[nPosAmoSev] := 32
				aAjuste[nPosAmoAte] := 8
			Elseif Alltrim(QA7->QA7_CODAMO) == "G"
				aAjuste[nPosAmoSev] := 32
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "Q/R"
				aAjuste[nPosAmoNor] := 500
				aAjuste[nPosAmoSev] := 500
				aAjuste[nPosAmoAte] := 200
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "2.5"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B/C/D"
				aAjuste[nPosAmoNor] := 3
				aAjuste[nPosAmoSev] := 5
			Elseif Alltrim(QA7->QA7_CODAMO) == "E"
				aAjuste[nPosAmoNor] := 13
				aAjuste[nPosAmoSev] := 20
				aAjuste[nPosAmoAte] := 5
			Elseif Alltrim(QA7->QA7_CODAMO) == "F"
				aAjuste[nPosAmoSev] := 20
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "P/Q/R"
				aAjuste[nPosAmoNor] := 315
				aAjuste[nPosAmoSev] := 315
				aAjuste[nPosAmoAte] := 125
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "4.0"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B"
				aAjuste[nPosAmoSev] := 3
			Elseif Alltrim(QA7->QA7_CODAMO) == "C"
				aAjuste[nPosAmoNor] := 2
			Elseif Alltrim(QA7->QA7_CODAMO) == "D"
				aAjuste[nPosAmoNor] := 8
				aAjuste[nPosAmoSev] := 13
				aAjuste[nPosAmoAte] := 3
			Elseif Alltrim(QA7->QA7_CODAMO) == "E"
				aAjuste[nPosAmoSev] := 13
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "N/P/Q/R"
				aAjuste[nPosAmoNor] := 200
				aAjuste[nPosAmoSev] := 200
				aAjuste[nPosAmoAte] := 80
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "6.5"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) == "C"
				aAjuste[nPosAmoNor] := 5
				aAjuste[nPosAmoSev] := 8
			Elseif Alltrim(QA7->QA7_CODAMO) == "D"
				aAjuste[nPosAmoSev] := 8
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "M/N/P/Q/R"
				aAjuste[nPosAmoNor] := 125
				aAjuste[nPosAmoSev] := 125
				aAjuste[nPosAmoAte] := 50
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "10"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B"
				aAjuste[nPosAmoNor] := 3
				aAjuste[nPosAmoSev] := 5
			Elseif Alltrim(QA7->QA7_CODAMO) == "C"
				aAjuste[nPosAmoSev] := 5
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "L/M/N/P/Q/R"
				aAjuste[nPosAmoNor] := 80
				aAjuste[nPosAmoSev] := 80
				aAjuste[nPosAmoAte] := 32
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "15"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) $ "A/B"
				aAjuste[nPosAmoSev] := 3
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "K/L/M/N/P/Q/R"
				aAjuste[nPosAmoNor] := 50
				aAjuste[nPosAmoSev] := 50
				aAjuste[nPosAmoAte] := 20
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "25"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) == "A"
				aAjuste[nPosRejNor] := 3.00
				aAjuste[nPosRejSev] := 2.00
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "J/K/L/M/N/P/Q/R"
				aAjuste[nPosAmoNor] := 32
				aAjuste[nPosAmoSev] := 32
				aAjuste[nPosAmoAte] := 13
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "40"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) == "A"
				aAjuste[nPosAceNor] := 1.00
				aAjuste[nPosRejNor] := 4.00
				aAjuste[nPosRejSev] := 3.00
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "H/J/K/L/M/N/P/Q/R"
				aAjuste[nPosAmoNor] := 20
				aAjuste[nPosAmoSev] := 20
				aAjuste[nPosAmoAte] := 8
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "65"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) == "A"
				aAjuste[nPosAceNor] := 2.00
				aAjuste[nPosRejNor] := 5.00
				aAjuste[nPosAceSev] := 1.00				
				aAjuste[nPosRejSev] := 4.00
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "G/H/J/K/L/M/N/P/Q/R"
				aAjuste[nPosAmoNor] := 13
				aAjuste[nPosAmoSev] := 13
				aAjuste[nPosAmoAte] := 5
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "100"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) == "A"
				aAjuste[nPosAceNor] := 3.00
				aAjuste[nPosRejNor] := 7.00
				aAjuste[nPosAceSev] := 2.00				
				aAjuste[nPosRejSev] := 5.00
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "F/G/H/J/K/L/M/N/P/Q/R"
				aAjuste[nPosAmoNor] := 8
				aAjuste[nPosAmoSev] := 8
				aAjuste[nPosAmoAte] := 3
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "150"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) == "A"
				aAjuste[nPosAceNor] := 5.00
				aAjuste[nPosRejNor] := 9.00
				aAjuste[nPosAceSev] := 3.00				
				aAjuste[nPosRejSev] := 7.00
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "F/G/H/J/K/L/M/N/P/Q/R"
				aAjuste[nPosAmoNor] := 8
				aAjuste[nPosAmoSev] := 8
				aAjuste[nPosAmoAte] := 3
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "250"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) == "A"
				aAjuste[nPosAceNor] := 7.00
				aAjuste[nPosRejNor] := 11.00
				aAjuste[nPosAceSev] := 6.00				
				aAjuste[nPosRejSev] := 10.00
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "F/G/H/J/K/L/M/N/P/Q/R"
				aAjuste[nPosAmoNor] := 8
				aAjuste[nPosAmoSev] := 8
				aAjuste[nPosAmoAte] := 3
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "400"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) == "A"
				aAjuste[nPosAceNor] := 11.00
				aAjuste[nPosRejNor] := 16.00
				aAjuste[nPosAceSev] := 9.00				
				aAjuste[nPosRejSev] := 14.00
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "E/F/G/H/J/K/L/M/N/P/Q/R"
				aAjuste[nPosAmoNor] := 5
				aAjuste[nPosAmoSev] := 5
				aAjuste[nPosAmoAte] := 2
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "650"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) == "A"
				aAjuste[nPosAceNor] := 17.00
				aAjuste[nPosRejNor] := 22.00
				aAjuste[nPosAceSev] := 15.00				
				aAjuste[nPosRejSev] := 20.00
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "D/E/F/G/H/J/K/L/M/N/P/Q/R"
				aAjuste[nPosAmoNor] := 3
				aAjuste[nPosAmoSev] := 3
				aAjuste[nPosAmoAte] := 2
			Endif
		Endif
	Elseif Alltrim(QA7->QA7_NQA) == "1000"
		If Alltrim(QA7->QA7_SEQUE) <> "0" // Dupla e Multipla
			If Alltrim(QA7->QA7_CODAMO) == "A"
				aAjuste[nPosAceNor] := 25.00
				aAjuste[nPosRejNor] := 31.00
				aAjuste[nPosAceSev] := 23.00				
				aAjuste[nPosRejSev] := 29.00
			ElseIf Alltrim(QA7->QA7_CODAMO) $ "C/D/E/F/G/H/J/K/L/M/N/P/Q/R"
				aAjuste[nPosAmoNor] := 2
				aAjuste[nPosAmoSev] := 2
			Endif
		Endif
	Endif
	
	Reclock("QA7",.F.)
	QA7->QA7_AT_ACE := Iif(ValType(aAjuste[nPosAceAte])<>"C",aAjuste[nPosAceAte],QA7->QA7_AT_ACE)
	QA7->QA7_AT_REJ := Iif(ValType(aAjuste[nPosRejAte])<>"C",aAjuste[nPosRejAte],QA7->QA7_AT_REJ)
	QA7->QA7_AT_AMO := Iif(ValType(aAjuste[nPosAmoAte])<>"C",aAjuste[nPosAmoAte],QA7->QA7_AT_AMO)
	QA7->QA7_NO_ACE := Iif(ValType(aAjuste[nPosAceNor])<>"C",aAjuste[nPosAceNor],QA7->QA7_NO_ACE)
	QA7->QA7_NO_REJ := Iif(ValType(aAjuste[nPosRejNor])<>"C",aAjuste[nPosRejNor],QA7->QA7_NO_REJ)
	QA7->QA7_NO_AMO := Iif(ValType(aAjuste[nPosAmoNor])<>"C",aAjuste[nPosAmoNor],QA7->QA7_NO_AMO)
	QA7->QA7_SE_ACE := Iif(ValType(aAjuste[nPosAceSev])<>"C",aAjuste[nPosAceSev],QA7->QA7_SE_ACE)
	QA7->QA7_SE_REJ := Iif(ValType(aAjuste[nPosRejSev])<>"C",aAjuste[nPosRejSev],QA7->QA7_SE_REJ)
	QA7->QA7_SE_AMO := Iif(ValType(aAjuste[nPosAmoSev])<>"C",aAjuste[nPosAmoSev],QA7->QA7_SE_AMO)
	QA7->(MsUnlock())
	
	QA7->(dbSkip())

EndDo

QA7->(dbClearFilter())

dbSelectArea("QA7") 
QA7->(dbSetOrder(3))
QA7->(dbGoTop())

// Ajusta NBR5429
If QA7->(MsSeek(xFilial("QA7")+"NB5429"+Padr("1.5",nTamNQA)+"F"+"0"))
	Reclock("QA7",.F.)
	QA7->QA7_NO_AMO := 18
	QA7->(MsUnlock())
Endif

If QA7->(MsSeek(xFilial("QA7")+"NB5429"+Padr("1.5",nTamNQA)+"G"+"0"))
	Reclock("QA7",.F.)
	QA7->QA7_NO_AMO := 18
	QA7->(MsUnlock())
Endif

QA7->(DbCloseArea())

RestArea(aAreaQA7)
RestArea(aAreaAnt)

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AjustaSX2 ³ Autor ³Equipe Quality          ³      26/02/2016  ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajuste do SX2                                               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QNC                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AjustaSX2()
Local aArea  := GetArea()
Local cAlias := "SX2"

DBSelectArea(cAlias)
dbSetOrder(1)
If DBSeek("QEK")
	If Alltrim(X2_UNICO) <> Alltrim("QEK_FILIAL+QEK_PRODUT+QEK_REVI+QEK_FORNEC+QEK_LOJFOR+QEK_NTFISC+QEK_SERINF+QEK_ITEMNF+QEK_TIPONF+DTOS(QEK_DTENTR)+QEK_LOTE+QEK_NUMSEQ") 
		RecLock(cAlias, .F.)	
		SX2->X2_UNICO := Alltrim("QEK_FILIAL+QEK_PRODUT+QEK_REVI+QEK_FORNEC+QEK_LOJFOR+QEK_NTFISC+QEK_SERINF+QEK_ITEMNF+QEK_TIPONF+DTOS(QEK_DTENTR)+QEK_LOTE+QEK_NUMSEQ") 
		MsUnlock()
		X31UpdTable ("QEK") 
	EndIF
Endif

RestArea(aArea)

Return NIL