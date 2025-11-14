#Include 'TmsPamcard.ch'
#Include 'Protheus.ch'
#Include 'Prconst.ch'

Static lDTYParCTC := DTY->(FieldPos('DTY_PARCTC') > 0 )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamCertDig ³ Autor:³ Gilson da Silva        ³ Data:³12/12/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta F3( DDQDEL ) para obter os Cartoes atraves da tabela ³±±
±±³          ³ DEL e DDQ                                         		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamCertDig(cCodOpe)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS	- INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamCertDig(cCodOpe, cCertDig )
Local cArq      := ""
Local nHandle 	:= ""
Local aVetor    := {}                                     
Local cString 	:= ''
Local lRet      := .T.

Default cCodOpe := '02'  //Codigo da operadora Pamcard no TMS.

//Ajuste de Novos Helps
AjustaHelp()

DEG->(DbSetOrder(1))
If DEG->(DbSeek(xFilial('DEG')+cCodOpe))
	cArq := DEG->DEG_CERTDG
	
	If File(cArq)
		nHandle := FOpen(cArq)
		If nHandle < 0
			Aviso(STR0001, STR0002 + DEG->DEG_CODOPE, {STR0003}  )  //"Atenção" ###"Nao foi possivel abrir o arquivo do Certificado Digital da Operadora"###"Continuar"
			cCertDig := ""
		EndIf
		FRead( nHandle, cString, 5000) // Ler os primeiros 5000 bytes do arquivo
		aVetor := StrTokArr(cString, '-----')
		cCertDig := Alltrim(aVetor[2])
		Fclose(nHandle)
	Else
		Aviso( STR0001, STR0004, {STR0005} )  //"Atenção"###"Arquivo de Certificado Digital não encontrado no local informado, verifique na rotina Cadastro da Operadora de Frotas se o local indicado está correto."###"Verifique"
		cCertDig := ""
		lRet := .F.
	EndIf
Else
	Aviso(STR0001 , STR0006, {STR0005} ) //"Atenção"###"Operadora de Frotas não cadastrada no Protheus/TMS."###"Verifique"
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamUrlWs   ³ Autor:³ Gilson da Silva        ³ Data:³12/12/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Retorna a URL da Operadora Pamcard informada na tabela DEG.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamUrlWs()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS	- INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamUrlWs()
Local cURL 	:= ''

DEG->(DbSetOrder(1))
If DEG->(DbSeek(xFilial('DEG')+'02'))
	cURL := AllTrim(DEG->DEG_URLWS)
EndIf

Return cURL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamCNPJEmp ³ Autor:³ Gilson da Silva        ³ Data:³19/12/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Verifica se quem esta realizando a autenticação eh a empresa  ³±±
±±³		     ³Contratante ou uma Filial. Retorna somente o CNPJ da	empresa ³±±
±±³		     ³Contratante qdo a mesma estiver realizando a autenticacao e   ³±±
±±³		     ³retorna o CNPJ da Contratante,Tipo do documento,CNPJ da Filial³±±
±±³		     ³qdo for uma filial que estiver realizando a autenticacao.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamCNPJEmp(cCodOpe, cFilOri)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS - INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamCNPJEmp(cCodOpe, cFilOri)
Local   aRet    :=  Array(3)
Default cCodOpe := '02'     //Codigo da operadora Pamcard no TMS.
Default cFilOri := cFilAnt  //Codigo da filial que estah realizando o procedimento.

Afill(aRet,'')
If Pamcary()
	DEG->(DbSetOrder(1))                  	
	If DEG->(DbSeek(xFilial('DEG')+cCodOpe))   
		If cFilOri == DEG->DEG_FILCTR		//Autenticação realizada pela Empresa Contratante
		  	aRet[1] := Posicione("SM0", 1, cEmpAnt  + DEG->DEG_FILCTR, "M0_CGC") 
		Else 
		   aRet[1] := Posicione("SM0", 1, cEmpAnt  + DEG->DEG_FILCTR, "M0_CGC") 
		   aRet[2] := '1' //Tipo do documento CNPJ
			aRet[3] := Posicione("SM0", 1, cEmpAnt  + cFilOri, "M0_CGC")
		EndIf
	Else
		Help('',1,'OMSA10002') //-"O cadastro desta Operadora não foi realizado!"
	EndIf
EndIf

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³AjustaHelp ³ Autor:³ Gilson da Silva        ³ Data:³12/12/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Inclui Help no fonte TMSPAMCARD.PRW                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³AjustaHelp()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS - INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaHelp()
//-- Estrutura para aHelp e a Solucao:
//-- Elemento 1 = Portugues
//-- Elemento 2 = Ingles
//-- Elemento 3 = Espanhol
Local aHelpp    := {}
Local aHelps    := {}

AAdd( aHelpp,{"Nao foi possivel abrir o", "arquivo do Certificado Digital", "da Operadora."} )
AAdd( aHelpp,{} )
AAdd( aHelpp,{} )
PutHelp("PTMSPAM001" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

AAdd( aHelps,{"Verifique as informações", " no cadastro de Operadoras. URL", "Local do certificado e validade." } )
AAdd( aHelps,{} )
AAdd( aHelps,{} )
PutHelp("STMSPAM001" ,aHelps[1] ,aHelps[2] ,aHelps[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"Arquivo do Certificado Digital", "não encontrado no local informado." })
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM002" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelps := {}
AAdd( aHelps,{"Verifique na rotina Cadastro", " da Operadora de Frotas se o local", " indicado está correto."} )
AAdd( aHelps,{} )
AAdd( aHelps,{} )
PutHelp("STMSPAM002" ,aHelps[1] ,aHelps[2] ,aHelps[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"Falha na Integração", "com Sistema Pamcard"} )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM003" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelps := {}
AAdd( aHelps,{"Informe ao Administrador do Sistema"} )
AAdd( aHelps,{} )
AAdd( aHelps,{} )
PutHelp("STMSPAM003" ,aHelps[1] ,aHelps[2] ,aHelps[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"Cartão Cancelado no Sistema Pamcard"} )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM004" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelps := {}
AAdd( aHelps,{"Informe um cartão com o Status", " Liberado no Sistema Pamcard."} )
AAdd( aHelps,{} )
AAdd( aHelps,{} )
PutHelp("STMSPAM004" ,aHelps[1] ,aHelps[2] ,aHelps[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"Viagem Incluida com sucesso", "no Sistema Pamcard."} )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM005" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"Contrato Incluido com sucesso", "no Sistema Pamcard."} )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM006" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"O status da parcela no sistema Pamcard", " nao permite estornar a saida da viagem. ", "Entre no sistema Pamcard via Web e", " exclua a parcela."} )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM007" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)


aHelpp    := {}
AAdd( aHelpp,{"O status da parcela da viagem no ", " sistema Pamcard nao permite apontar a ", "operacao de saida da viagem. Entre no", " sistema Pamcard via Web e verifique."} )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM008" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"Parcela ja efetivada no sistema", " Pamcard, estorno da saida ou exclusao", " do contrato nao sera realizado."} )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM009" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"Parcela ja efetivada no sistema Pamcard,", "Contrato não poderá ser excluído."} )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM010" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"Valor do pedagio ja carregado no cartão.", "Estorno não permitido."} )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM011" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"O sistema Pamcard nao permite incluir", "cartao portador frete para o tipo de ","Pessoa Juridica."} )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM012" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"Necessario cadastrar o remetente", "e destinatario da coleta na","tabela de Clientes." } )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM013" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"Parcela ja efetivada no sistema", " Pamcard, estorno da liberação","do contrato não permitida." } )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM014" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"O contrato de carreteiro que originou o", " titulo nao foi encontrado.","Não será possível estornar a baixa!" } )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM015" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHelpp    := {}
AAdd( aHelpp,{"A viagem que originou o titulo nao foi ", "encontrada. Não foi possível estornar a ", "baixa!" } )
AAdd( aHelpp,{""} )
AAdd( aHelpp,{""} )
PutHelp("PTMSPAM016" ,aHelpp[1] ,aHelpp[2] ,aHelpp[3] ,.T.)

aHlpPor := {'Não foi encontrado o favorecido no ','cadastro de fornecedor.'}
aHlpIng := {'Not found in the record of the favored ','supplier.'}
aHlpEsp := {'No se ha encontrado en el registro del ','proveedor preferido.'}
PutHelp("PTMSA24071",aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³ConPadDel  ³ Autor:³ Gilson da Silva        ³ Data:³23/12/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Posiciona Tablea DA4, p/chamar a rotina Motorista X Operadora ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³AjustaHelp()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS	- Chamada do dicionario SXB - Consulta DEL              ³±±
±±³           ³ INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD					 	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ConPadDel()
Local aArea 	 := GetArea()
Local aAreaDa4	 := DA4->(GetArea())
Local aAreaDEL	 := DEL->(GetArea())
Local aHeaderAtu := aClone(aHeader)
Local aColsAtu   := aClone(aCols)
Local nAux       := 0
Local nAux2      := 0
Local cAliasDEL  := ''
Local cItem      := '' 

DbSelectArea("DA4")
DbSetOrder(1)
DbSeek(xFilial("DA4")+GDFieldGet('DUP_CODMOT',n))
RegToMemory("DA4",.F.)

aHeader := {}
aCols   := {}

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("DEL")
While !EOF() .And. (X3_ARQUIVO == "DEL")
	IF X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .And. !(X3_CAMPO$'DEL_CODMOT.DEL_NOMMOT')
		AAdd(aHeader,{ TRIM(X3Titulo()), X3_CAMPO, X3_PICTURE,;
		X3_TAMANHO, X3_DECIMAL, X3_VALID,;
		X3_USADO, X3_TIPO, X3_ARQUIVO,X3_CONTEXT } )
	EndIf
	DbSkip()
EndDo

OMS040Oper()

//Verifica o maior item cadastrado para o motorista para pegar o proximo numero
cQuery := " SELECT MAX(DEL_ITEM) ITEM "
cQuery += "   FROM " + RetSqlName("DEL")
cQuery += " WHERE DEL_FILIAL = '"+xFilial("DEL")+"'"
cQuery += " AND DEL_CODMOT = '"+M->DA4_COD+"'"
cQuery += " AND D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
cAliasDEL := GetNextAlias()
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDEL,.F.,.T.)
If (cAliasDEL)->(!Eof()) .And.  !Empty((cAliasDEL)->ITEM)
	cItem := Padr(Soma1((cAliasDEL)->ITEM),Len(DEL->DEL_ITEM),"0" )
Else
	cItem := Padr(1,Len(DEL->DEL_ITEM),"0")
EndIf	
(cAliasDEL)->(DbCloseArea())

For nAux := 1 To Len(aCols)
	If !aCols[nAux,Len(aHeader)+1]
		DEL->(DbSetOrder(1))
		If DEL->( MsSeek(xFilial('DEL') + M->DA4_COD + cItem ))
			RecLock('DEL',.F.)
		Else
			RecLock('DEL',.T.)
			DEL->DEL_FILIAL := xFilial('DEL') 
		EndIf
		For nAux2 := 1 To Len(aHeader)
			If AllTrim(aHeader[nAux2,2]) <> 'DEL_ITEM' .And.  aHeader[nAux2,10] != 'V'
				FieldPut(FieldPos(aHeader[nAux2,2]), aCols[nAux,nAux2])
			EndIf
		Next          
		DEL->DEL_ITEM   := cItem
		DEL->DEL_CODMOT := M->DA4_COD
		DEL->( MsUnLock() )
	EndIf
Next

aHeader := aClone(aHeaderAtu)
aCols   := aClone(aColsAtu)

RestArea(aAreaDA4)
RestArea(aAreaDEL)
RestArea(aArea)

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamCatVeic ³ Autor:³ Thiago Torelli         ³ Data:³12/12/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Define Código referente Quantidade de Eixos                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamCatVei()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamCatVeic(nQtdEixos)
Local nCount   := 0
Local nCodEixo := 0
Local aEixos   := Array(10,2) // Array contendo dados para comparação de eixos e codigo no sistema PamCard

aEixos[1] := {2,2}
aEixos[2] := {3,4}
aEixos[3] := {4,6}
aEixos[4] := {5,7}
aEixos[5] := {6,8}
aEixos[6] := {7,10}
aEixos[7] := {8,11}
aEixos[8] := {9,12}
aEixos[9] := {10,13}
aEixos[10] :={0, 1}

For nCount := 1 to Len(aEixos)
	If nQtdEixos == aEixos[nCount][1]
		nCodEixo := aEixos[nCount][2]
		Exit
	EndIf
Next nCount

Return nCodEixo


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSCORNTRC ³ Autor ³ Gilson da Silva      ³ Data ³ 27.Dez.11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta RNTRC										    			     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSCORNTRC()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA020 - Cadastro de Fornecedores 				              ³±±
±±³          ³ INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD		    	     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSCORNTRC()
Local aCodigos   := {}
Local nOpcao     := 0
Local oDlg
Local aFields    := {} // Array para envio de dados para Pamcard
Local oObjPam
Local nCount     := 1
Local nCount2    := 1
Local lFail      := .F.
Local aMsgErr    := {}    
Local aRetCNPJ	 := {} 
Local cFilFor    := Posicione( 'DEG',1,xFilial('DEG')+'02','DEG_FILCTR')
Local cRetCert   := ''
Local cTipoCGC   := ''
Local cRNTRC     := ''
Local lRet       := .T.

Private cCodOpe  := CriaVar('DEG->DEG_CODOPE',.F.)
Private cNomOpe  := CriaVar('DEG->DEG_NOMOPE',.F.)

DEFINE MSDIALOG oDlg FROM 00,00 TO 090,350 PIXEL TITLE 'Consulta RNTRC'

@ 011,005 SAY Posicione( 'SX3',2,'DEG_CODOPE','X3_TITULO') SIZE 100,15 COLOR CLR_HBLUE PIXEL
@ 010,045 MSGET cCodOpe  F3 "DEG" PICTURE  PesqPict("DEG","DEG_CODOPE") SIZE 6,9  ;
VALID TMSValField(,.T.,'DEG_NOMOPE') .And. TMSValField(,.F.,'cNomOpe') PIXEL
@ 010,070 MSGET cNomOpe WHEN .F. SIZE 100,9 PIXEL
DEFINE SBUTTON FROM 30,115 TYPE 1 OF oDlg ENABLE ACTION (nOpcao := 1,oDlg:End())
DEFINE SBUTTON FROM 30,145 TYPE 2 OF oDlg ENABLE ACTION (nOpcao := 0,oDlg:End())

ACTIVATE MSDIALOG oDlg CENTERED

If nOpcao == 1  .And. cCodOpe == "02"
	
	If (M->A2_TIPO) == 'F'
		cTipoCGC := "2"
		cRNTRC	 := "5"
	ElseIf (M->A2_TIPO) == 'J'
		cTipoCGC := "1"
		cRNTRC	 := "6"
	EndIf
	
	aRetCNPJ := PamCNPJEmp(cCodOpe, cFilFor) //Função para obter CNPJ da contrante e filial de origem
	
	lRet := PamCertDig(cCodOpe, @cRetCert)
	
	If lRet
		AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
		AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
		AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
		AAdd (aFields,{'viagem.favorecido.documento.qtde', '2' } )
		AAdd (aFields,{'viagem.favorecido.documento1.tipo', cTipoCGC } )
		AAdd (aFields,{'viagem.favorecido.documento1.numero', AllTrim(M->A2_CGC) } )
		AAdd (aFields,{'viagem.favorecido.documento2.tipo', cRNTRC } )
		AAdd (aFields,{'viagem.favorecido.documento2.numero', AllTrim(M->A2_RNTRC) } )
		
		oObjPam := WSWSPamcardDocumentService():New()
		oObjPam:oWSarg0:ccertificate := cRetCert
		oObjPam:oWSarg0:ccontext := 'FindRNTRC'
		oObjPam:_URL := PamUrlWs()
		oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()

		For nCount := 1 To Len(aFields)
			
			If !Empty(aFields[nCount][2])
				AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
				oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
				oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
				nCount2++
			EndIf
			
		Next nCount
		
		WsdlDbgLevel(3)
		
		If oObjPam:execute()
			
			If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
				
				If oObjPam:oWSResponseTo:oReturn:oFieldTo[5]:cValue == "Ativo"
					M->A2_STRNTRC := "1"
				ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[5]:cValue == "Inativo"
					M->A2_STRNTRC := "2"
				EndIf
				
				M->A2_DTRNTRC := CToD(oObjPam:oWSResponseTo:oReturn:oFieldTo[7]:cValue)
				
				If oObjPam:oWSResponseTo:oReturn:oFieldTo[6]:cValue == "TAC"
					M->A2_TPRNTRC :=  "1"
				ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[6]:cValue == "ETC"
					M->A2_TPRNTRC := "2"
				ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[6]:cValue == "CTC"
					M->A2_TPRNTRC := "3"
				EndIf
				
				If oObjPam:oWSResponseTo:oReturn:oFieldTo[4]:cValue == "SIM"
					M->A2_EQPTAC := "1"
				ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[4]:cValue $ "NAO/NÃO"
					M->A2_EQPTAC := "2"
				EndIf
			Else
				Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			EndIf
		Else
			aMsgErr := TMSErrOper(cCodOpe,, '2')
			lFail := .T.
		EndIf
	Else
		Help(" ",1,"TMSPAM001",,,3,0) //"Nao foi possivel abrir o"###"arquivo do Certificado Digital"###"da Operadora."
	EndIf
	
	If lFail
		TmsMsgErr( aMsgErr )
	EndIf
Else
	Help(" ",1,"TMSAE6007") //--Opção não disponível para","essa operadora.
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamRouter  ³ Autor:³ Thiago Torelli         ³ Data:³02/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Calcula o Valor do Pedagio de determinada Rota                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamRouter()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamRouter(aFields)
Local nValPdg := 0 // Valor do Pedágio retornado pela Pamcard
Local nCount  := 1
Local nCount2 := 1
Local oObjPam
Local cRetCert:= '' //Certificado Digital
Local lRet    := .T.    

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'Router'
	oObjPam:_URL :=  PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSresponseTO:oReturn:oFieldTo[1]:cValue == '0'
			nValPdg := Val(oObjPam:oWSresponseTO:oReturn:oFieldTo[6]:cValue)
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
		EndIf
	Else
		Help("",1, "TMSPAM003",,,3,0)
	EndIf
EndIf

Return nValPdg

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamFindCar ³ Autor:³ Thiago Torelli         ³ Data:³02/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Procura um cartão no sistema Pamcard			                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamFindCar()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamFindCar(aFields, lValida, lRespCart, cStatus, lAviso)
Local nCount    := 1
Local nCount2   := 1
Local oObjPam
Local cRetCert  := '' //Certificado Digital
Local lRet      := .F.
Local nPosStatus:= 0
Local nVetor    := 0
Local aArea     := GetArea()
Local aAreaDEL  := DEL->(GetArea())
Local nX        := 0        

Default lValida	:= .F.                         
Default lRespCart	:= .F.
Default cStatus   := ""
Default lAviso	:= .F. 

//Quando a chamada da rotina for a partir da validação do ID no cadastro do motorista, pois essa rotina tb eh chamada quando informa o cartão do motorista no complemento da viagem.
If !lValida .And. !lRespCart
	nPosStatus:= GDFieldPos( "DEL_STATUS" )
EndIf

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'FindCard'
	oObjPam:_URL :=  PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			nVetor := Len(oObjPam:oWSResponseTo:oReturn:oFieldTo)
			lRet := .T.
			For nX := 1 To Len(oObjPam:oWSResponseTo:oReturn:oFieldTo)
				If oObjPam:OWSResponseTo:oReturn:oFieldTo[nX]:cKey  == 'viagem.cartao.status.id'
					Exit
				EndIf
			Next
			If lRespCart
				M->DDQ_STATUS := oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue
			ElseIf lValida
				DbSelectArea("DEL")
				DEL->(DbSetOrder(2))
				If DEL->(DbSeek(xFilial("DEL") + DA4->DA4_COD + '02' + aFields[4][2]))
					RecLock("DEL", .F.)
					If nVetor == 4 .And. DEL->DEL_STATUS <>  oObjPam:oWSResponseTo:oReturn:oFieldTo[4]:cValue
						DEL->DEL_STATUS := oObjPam:oWSResponseTo:oReturn:oFieldTo[4]:cValue
					ElseIf DEL->DEL_STATUS <>  oObjPam:oWSResponseTo:oReturn:oFieldTo[7]:cValue
						DEL->DEL_STATUS := oObjPam:oWSResponseTo:oReturn:oFieldTo[7]:cValue
					EndIf
					MsUnlock()
				EndIf
				If nVetor == 4
					If oObjPam:oWSResponseTo:oReturn:oFieldTo[4]:cValue == '3'
						Help("",1, "TMSPAM004",,,3,0)
						lRet := .F.
					EndIf
				Else
					If oObjPam:oWSResponseTo:oReturn:oFieldTo[7]:cValue == '3'
						Help("",1, "TMSPAM004",,,3,0)
						lRet := .F.
					EndIf
				EndIf
			Else
				If nVetor == 4
					aCols[n][nPosStatus] := oObjPam:oWSResponseTo:oReturn:oFieldTo[4]:cValue
				Else	
					aCols[n][nPosStatus] := oObjPam:oWSResponseTo:oReturn:oFieldTo[7]:cValue
				EndIf
			EndIf
		ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "4"
			If lAviso 
				Aviso('PAMCARD',oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,{'Ok'})
				lRet := .T.
			Else			
				Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
				lRet := .F.
			EndIf
		Else
			If lAviso
				Aviso('PAMCARD',oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,{'Ok'})
				
				lRet := .T.
			Else
				Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
				lRet := .F.
			EndIf
		EndIf
		If Len(oObjPam:oWSResponseTo:oReturn:oFieldTo) == 7
			cStatus := oObjPam:oWSResponseTo:oReturn:oFieldTo[7]:cValue
		EndIf
	Else
		Help("",1, "TMSPAM003",,,3,0)
		lRet := .F.
	EndIf
	
	RestArea(aAreaDEL)
	RestArea(aArea)
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamInsCard ³ Autor:³ Thiago Torelli         ³ Data:³02/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Insere um Cartão Portador no Sistema Pamcard	                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamInsCard()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamInsCard(aFields)
Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet     := .T.

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'InsertCardFreight'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue <> "0"
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			lRet := .F.
		EndIf
	Else
		Help("",1, "TMSPAM003",,,3,0)
		lRet := .F.
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamFindFav ³ Autor:³ Thiago Torelli         ³ Data:³02/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Procura um Favorecido no Sistema Pamcard.	                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamFindFav()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamFindFav(aFields)
Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet     := .T.

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'FindFavored'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			lRet := .T.
		ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "4"
			lRet := .F.     
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			lRet:= .F.
		EndIf
	Else
		aMsgErr := TMSErrOper('02',, '2')
		lRet:= .F.
	EndIf
EndIf
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamInsFav          ³ Autor:³ Thiago Torelli ³ Data:³02/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Insere um Favorecido no Sistema Pamcard		                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamInsFav()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamInsFav(aFields)
Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet     := .T.
Local aMsgErr  := {}

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'InsertFavored'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue <> "0"
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			lRet := .F.
		EndIf
	Else
		aMsgErr := TMSErrOper('02',, '2')
		lRet := .F.
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamFindAcc ³ Autor:³ Thiago Torelli         ³ Data:³02/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Busca uma Conta de Favorecido no Pamcard.		                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamFindAcc()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamFindAcc(aFields)
Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet     := .T.
Local aMsgErr	:= {}

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'FindFavoredAccount'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			lRet := .T.
		ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "4"
			lRet := .F.
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
		EndIf
	Else
		aMsgErr := TMSErrOper('02',, '2')
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamInsAcc    ³ Autor:³ Thiago Torelli    Data:³02/01/2012     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Insere uma Conta de Favorecido no Pamcard.		              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamInsAcc(	 )                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamInsAcc(aFields)

Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet     := .T.
Local aMsgErr  := {}

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'InsertFavoredAccount'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue <> "0"
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
		EndIf
	Else
		aMsgErr := TMSErrOper('02',, '2')
	EndIf
EndIf
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamVldFor  ³ Autor:³ Thiago Torelli         ³ Data:³02/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Valida Dados do Fornecedor/Motorista.		                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamVldFor()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamVldFor(cCodFor, cLojFor, lRespCart)
Local lRet 		 := .T.
Local aArea		 := GetArea()
Local aAreaSA2   := SA2->(GetArea())     

Default lRespCart := .F.

DbSelectArea("SA2")
DbSetOrder(1)    

If DbSeek(xFilial("SA2") + cCodFor + cLojFor)
	If lRespCart //--Valida dados do Responsável do Cartão
		If Empty(SA2->A2_RNTRC)
			lRet := .F.
		Else
			lRet := .T.
		EndIf	
	Else //--Valida dados do motorista e Fornecedor
		If  Empty(DA4->DA4_RG) .Or.  Empty(DTOC(DA4->DA4_DATNAS)) .Or. Empty(DA4->DA4_RGEST) .Or. Empty(SA2->A2_END)  .Or.; 
			Empty(SA2->A2_MUN) .Or. Empty(SA2->A2_EST) .Or. Empty(SA2->A2_CEP) .Or. Empty(SA2->A2_TEL) .Or. Empty(SA2->A2_DDD) .Or.;
			Empty(SA2->A2_COD_MUN) .Or. Empty(SA2->A2_RNTRC) .Or. Empty(SA2->A2_BAIRRO)
			lRet := .F.
		Else
			lRet := .T.
		EndIf
	EndIf	
Else
	lRet := .F.
EndIf

RestArea(aAreaSA2)
RestArea(aArea)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamFdRNTRC ³ Autor:³ Thiago Torelli         ³ Data:³13/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Busca RNTRC para Veiculo e Reboques			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamFdRNTRC()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamFdRNTRC(cCodFor, cLojaFor)
Local cTipoCGC := ''
Local cRNTRC   := ''
Local cRetCert := ''
Local aArea    := GetArea()
Local aAreaSA2 := SA2->(GetArea())
Local aFields  := Array(8,2)

Local oObjPam

Local nCount   := 0
Local nCount2  := 1

Local lRet     := .T.

DbSelectArea("SA2")
DbSetOrder(1)

If DbSeek(xFilial("SA2") + cCodFor + cLojaFor)
	If (SA2->A2_TIPO) == 'F'
		cTipoCGC := "2"
		cRNTRC	 := "5"
	ElseIf (SA2->A2_TIPO) == 'J'
		cTipoCGC := "1"
		cRNTRC	 := "6"
	EndIf
	
	aRetCNPJ := PamCNPJEmp('02', cFilAnt) //Função para obter CNPJ da contrante e filial de origem
	
	lRet := PamCertDig('02', @cRetCert)
	
	If lRet
		aFields[1][1] := 'viagem.contratante.documento.numero'
		aFields[1][2] := aRetCNPJ[1]
		aFields[2][1] := 'viagem.unidade.documento.tipo'
		aFields[2][2] := aRetCNPJ[2]
		aFields[3][1] := 'viagem.unidade.documento.numero'
		aFields[3][2] := aRetCNPJ[3]
		aFields[4][1] := 'viagem.favorecido.documento.qtde'
		aFields[4][2] := '2'
		aFields[5][1] := 'viagem.favorecido.documento1.tipo'
		aFields[5][2] := cTipoCGC
		aFields[6][1] := 'viagem.favorecido.documento1.numero'
		aFields[6][2] := Alltrim(SA2->A2_CGC)
		aFields[7][1] := 'viagem.favorecido.documento2.tipo'
		aFields[7][2] := cRNTRC
		aFields[8][1] := 'viagem.favorecido.documento2.numero'
		aFields[8][2] := AllTrim(SA2->A2_RNTRC)
		
		oObjPam := WSWSPamcardDocumentService():New()
		oObjPam:oWSarg0:ccertificate := cRetCert
		oObjPam:oWSarg0:ccontext := 'FindRNTRC'
		oObjPam:_URL := PamUrlWs()
		oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
		
		For nCount := 1 To Len(aFields)
			If !Empty(aFields[nCount][2])
				AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
				oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
				oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
				nCount2++
			EndIf
		Next nCount
		
		WsdlDbgLevel(3)
		
		If oObjPam:execute()
			nX := PamRetPos(oObjPam:oWSResponseTo:oReturn:oFieldTo, 'mensagem.codigo')
			If oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue == "0"
				RecLock("SA2", .F.)
				nX := PamRetPos(oObjPam:oWSResponseTo:oReturn:oFieldTo, 'viagem.antt.rntrc.situacao')
				
				If oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue == "Ativo"
					SA2->A2_STRNTRC := "1"
				ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue == "Inativo"
					SA2->A2_STRNTRC := "2"
					lRet := .F.
				EndIf
				
				nX := PamRetPos(oObjPam:oWSResponseTo:oReturn:oFieldTo, 'viagem.antt.rntrc.validade')
				SA2->A2_DTRNTRC := CToD(oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue)
				nX := PamRetPos(oObjPam:oWSResponseTo:oReturn:oFieldTo, 'viagem.antt.rntrc.tipo')
				
				If oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue == "TAC"
					SA2->A2_TPRNTRC :=  "1"
				ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue == "ETC"
					SA2->A2_TPRNTRC := "2"
				ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue == "CTC"
					SA2->A2_TPRNTRC := "3"
				EndIf
				
				nX := PamRetPos(oObjPam:oWSResponseTo:oReturn:oFieldTo, 'viagem.antt.rntrc.equiparado.tac')
				If oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue == "SIM"
					SA2->A2_EQPTAC := "1"
				ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue == "NAO"
					SA2->A2_EQPTAC := "2"
				EndIf
				
				MsUnlock()
			ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue == "6" .AND. IsInCallStack("TMSA240TOK")
				If !MsgYesNo(STR0019) // "Conexão com a ANTT está indisponível. Deseja continuar gerando um CIOT de contingência"
					lRet := .F.
				EndIf	
			Else
				lRet := .F.
			EndIf
		Else
			lRet := .F.
		EndIf
	EndIf
Else
	lRet := .F.
EndIf

RestArea(aAreaSA2)
RestArea(aArea)
Return lRet



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamConParc ³ Autor:³ Gilson da Silva        ³ Data:³06/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Consulta Parcela da Viagem.								       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ExpC1 = Filial Origem da Viagem                               ³±±
±±³           ³ExpC2 = Numero da Viagem                                      ³±±
±±³           ³ExpA1 = Dados da Transportadora                               ³±±
±±³           ³ExpC3 = Numero da Parcela                                     ³±±
±±³           ³ExpC4 = Id da Viagem na PAMCARD                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamConParc(ExpC1, ExpC2, ExpA1, ExpC3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS.												                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamConParc(cFilOri, cViagem, aRetCNPJ, cParc, cViagemId)
Local aFields    := {}
Local nRet       := 0


Default cViagemId := AllTrim(Posicione('DTQ',2,xFilial('DTQ')+cFilOri+cViagem,'DTQ_IDOPE'))

AAdd (aFields,{'viagem.id', cViagemId})
AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
If Len(cParc) <= TamSX3("DTY_PARCTC")[1]
	AAdd (aFields,{'viagem.parcela.numero', cParc} )
Else
	AAdd (aFields,{'viagem.parcela.numero.cliente', cParc} )
EndIf
nRet := PamConStPa(aFields) //Chamada da Função

Return nRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamConPdVg ³ Autor:³ Gilson da Silva        ³ Data:³09/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Consulta Status do Pedagio.									        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ExpC1 = Filial Origem da Viagem                               ³±±
±±³           ³ExpC2 = Numero da Viagem                                      ³±±
±±³           ³ExpA1 = Dados da Transportadora                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamConPdVg(ExpC1, ExpC2, ExpA1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS.												                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamConPdVg(cFilOri, cViagem, aRetCNPJ)
Local aFields    := {}
Local nRet       := 0
Local aArea      := GetArea()
Local aAreaDTR   := DTR->(GetArea())
Local aAreaDUP   := DUP->(GetArea())
Local lOk        := .F.

//Posiciona na tabela de Complementos da viagem (Veiculo da viagem).
DTR->(DbSetOrder(1))
DTR->(DbSeek(xFilial('DTR') + cFilOri + cViagem))

//Posiciona na tabela de Motorista da viagem.
DUP->(DbSetOrder(1))
If DUP->(DbSeek(xFilial('DUP')+cFilOri + cViagem))
	lOk := .T.
	If DUP->( FieldPos('DUP_CONDUT') ) > 0
		While DUP->(!EOF()) .And. xFilial('DUP')+DTR->DTR_FILORI+DTR->DTR_VIAGEM ==;
			DUP->DUP_FILIAL+DUP->DUP_FILORI+DUP->DUP_VIAGEM
			If DUP->DUP_CONDUT == '1'
				lOk := .T.
				Exit
			EndIf
			DUP->(DbSkip())
		EndDo
	EndIf
	If lOk .And. DUP->DUP_TPSPDG == '5' .And. DTR->DTR_VALPDG > 0
		If DTQ->(FieldPos("DTQ_IDPDG")) > 0 .And. !Empty(DTQ->DTQ_IDPDG)
			AAdd (aFields,{'viagem.id', AllTrim(DTQ->DTQ_IDPDG)})
		Else
			AAdd (aFields,{'viagem.id', AllTrim(DTQ->DTQ_IDOPE)})
		EndIf
		AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
		AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
		AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
		AAdd (aFields,{'viagem.cartao.numero', AllTrim(DUP->DUP_IDOPE)} )
		nRet := PamStPedag(aFields) //Chamada da Função
	Else
		nRet := 3
	EndIf
EndIf
		
RestArea(aAreaDTR)
RestArea(aAreaDUP)
RestArea(aArea)

Return nRet



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamConPdCt ³ Autor:³ Gilson da Silva        ³ Data:³09/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Consulta Status do Pedagio para Contrato						     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ExpC1 = Filial Origem da Viagem                               ³±±
±±³           ³ExpC2 = Numero da Viagem                                      ³±±
±±³           ³ExpA1 = Dados da Transportadora                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamConPdCt(ExpC1, ExpC2, ExpA1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS.												                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamConPdCt(cFilOri, cViagem, aRetCNPJ)
Local aFields    := {}
Local nRet       := 0        
Local aArea      := GetArea()
Local aAreaDTR   := DTR->(GetArea())
Local aAreaDUP   := DUP->(GetArea())
Local lOk        := .F.

//Posiciona na tabela de Complementos da viagem (Veiculo da viagem).
DTR->(DbSetOrder(1))
DTR->(DbSeek(xFilial('DTR') + cFilOri + cViagem))

//Posiciona na tabela de Motorista da viagem.
DUP->(DbSetOrder(1))
If DUP->(DbSeek(xFilial('DUP')+cFilOri + cViagem))
	lOk := .T.
	If DUP->( FieldPos('DUP_CONDUT') ) > 0
		While DUP->(!EOF()) .And. xFilial('DUP')+DTR->DTR_FILORI+DTR->DTR_VIAGEM ==;
			DUP->DUP_FILIAL+DUP->DUP_FILORI+DUP->DUP_VIAGEM
			If DUP->DUP_CONDUT == '1'
				lOk := .T.
				Exit
			EndIf
			DUP->(DbSkip())
		EndDo
	EndIf
	If lOk .And. DUP->DUP_TPSPDG == '5' .And. DTR->DTR_VALPDG > 0
		If DTQ->(FieldPos("DTQ_IDPDG")) > 0 .And. !Empty(DTQ->DTQ_IDPDG)
			AAdd (aFields,{'viagem.id', AllTrim(DTQ->DTQ_IDPDG)})
		Else
			AAdd (aFields,{'viagem.id', AllTrim(DTQ->DTQ_IDOPE)})
		EndIf
		AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
		AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
		AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
		AAdd (aFields,{'viagem.antt.ciot.numero', AllTrim(DTR->DTR_CIOT)} )
		nRet := PamStPedag(aFields) //Chamada da Função
	Else 
		nRet := 3
	Endif 
EndIf

RestArea(aAreaDTR)
RestArea(aAreaDUP)
RestArea(aArea)

Return nRet



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamIncViag ³ Autor:³ Gilson da Silva        ³ Data:³16/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Inclusao da Viagem no Sistema Pamcard     	                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamIncViag)                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamIncViag(cFilOri, cViagem, aRetCNPJ, lOnlyPdg )
Local cVgeIDCli  := PamDtHora()
Local cTipDoc    := Iif(DTQ->DTQ_SERTMS == "1", "11", "5") //Se a viagem for de coleta o tipo de docto sera 11-Ordem de Coleta, senão sera 5=Conhecimento.
Local cPlacaVei  := ''
Local cAliasDUD  := ''
Local cIDOpe     := '' 

Local lCfUtSaldo := GetMv('MV_TMSCFUS',,'.F.') //Empresa configurada para Utilizar o Saldo do Cartão.
Local lUtilSaldo := GetMv('MV_TMSUTSL',,'.F.') // Utiçiza o saldo do pedágio .

Local nQtdDoc    := 0
Local nAdiFre    := 0
Local nCont      := 0
Local lRet       := .F.
Local aFields    := {}
Local aAreaDTR   := DTR->(GetArea())
Local aAreaDUP   := DUP->(GetArea())
Local aAreaDA4   := DA4->(GetArea())
Local aAreaDA3   := DA3->(GetArea())
Local aAreaDTQ   := DTQ->(GetArea())
Local aAreaDUD   := DUD->(GetArea())
Local lOk        := .F.

Default lOnlyPdg := .F.

//Posiciona na tabela de Complementos da viagem (Veiculo da viagem).
DTR->(DbSetOrder(1))
DTR->(DbSeek(xFilial('DTR') + cFilOri + cViagem))

//Posiciona na tabela de Motorista da viagem.
DUP->(DbSetOrder(1))
If DUP->(DbSeek(xFilial('DUP')+cFilOri + cViagem))
	lOk := .T.
	If DUP->( FieldPos('DUP_CONDUT') ) > 0
		While DUP->(!EOF()) .And. xFilial('DUP')+DTR->DTR_FILORI+DTR->DTR_VIAGEM ==;
			DUP->DUP_FILIAL+DUP->DUP_FILORI+DUP->DUP_VIAGEM
			If DUP->DUP_CONDUT == '1'
				lOk := .T.
				Exit
			EndIf
			DUP->(DbSkip())
		EndDo
	EndIf
EndIf

If lOk
	//Posiciona na tabela de Motoristas.
	DA4->(DbSetOrder(1))
	DA4->(DbSeek(xFilial('DA4')+DUP->DUP_CODMOT))
	
	//Posiciona na tabela de veículos.
	DA3->(DbSetOrder(1))
	DA3->(DbSeek(xFilial('DA3')+DTR->DTR_CODVEI))
	
	cPlacaVei := StrTran(DA3->DA3_PLACA," ","")
	cPlacaVei := StrTran(cPlacaVei,"-","")
	
	AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
	AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
	AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
	
	//Verifica a quantidade de documentos da viagem
	cQuery := " SELECT COUNT(DUD_DOC) QTDDOC "
	cQuery += "   FROM " + RetSqlName("DUD")
	cQuery += " Where DUD_FILIAL = '"+xFilial("DUD")+"'"
	cQuery += " AND DUD_FILORI = '"+cFilAnt+"'"
	cQuery += " AND DUD_VIAGEM = '"+cViagem+"'"
	cQuery += " AND DUD_STATUS <> '9' "
	cQuery += " AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	cAliasDUD := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDUD,.F.,.T.)
	If (cAliasDUD)->(!Eof())
		nQtdDoc := (cAliasDUD)->QTDDOC
	EndIf		
	(cAliasDUD)->(DbCloseArea())
	
	nCont := 0
	If nQtdDoc > 0
		AAdd (aFields,{'viagem.documento.qtde', AllTrim(Str(nQtdDoc))})//Quantidade de doctos.
		DUD->(DbSetOrder(2))
		If DUD->(DbSeek(xFilial('DUD')+ cFilOri + cViagem))
			While DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == xFilial('DUD')+cFilOri+CViagem
				If DUD->DUD_STATUS <> '9'
					nCont++
					AAdd (aFields, {'viagem.documento'+AllTrim(Str(nCont))+'.tipo', cTipDoc}) //Se Coleta = 11 -ordem de coleta  se transferencia ou entrega = 5=conhecimento
					AAdd (aFields, {'viagem.documento'+AllTrim(Str(nCont))+'.numero', AllTrim(DUD->DUD_DOC)})
				EndIf
				DUD->(DbSkip())
			EndDo
		EndIf
	Else
		nCont := 1
		AAdd (aFields,{'viagem.documento.qtde', AllTrim(Str(nCont))})//Quantidade de doctos.
		AAdd (aFields, {'viagem.documento'+AllTrim(Str(nCont))+'.tipo', '5'}) //Se Coleta = 11 -ordem de coleta  se transferencia ou entrega = 5=conhecimento
		AAdd (aFields, {'viagem.documento'+AllTrim(Str(nCont))+'.numero', 'Nao Declarado'})	
	EndIf
	
	AAdd (aFields, {'viagem.contrato.numero', AllTrim(DTQ->DTQ_FILORI) + AllTrim(DTQ->DTQ_VIAGEM)} )
	AAdd (aFields, {'viagem.cartao.numero', AllTrim(DUP->DUP_IDOPE)} )
	AAdd (aFields, {'viagem.cartao.portador.documento.tipo', '2'} )
	AAdd (aFields, {'viagem.cartao.portador.documento.numero', AllTrim(DA4->DA4_CGC) } )
	AAdd (aFields, {'viagem.cartao.portador.nome', AllTrim(DA4->DA4_NOME)} )
	AAdd (aFields, {'viagem.veiculo.placa', cPlacaVei} )
	AAdd (aFields, {'viagem.veiculo.categoria', cValToChar(PamCatVeic(DTR->DTR_QTDEIX)) } )
	AAdd (aFields, {'viagem.data.partida', SubStr(DtoS(dDataBase),7,2) + '/' + SubStr(DtoS(dDataBase),5,2) + '/' + SubStr(DtoS(dDataBase),1,4) } )
	
	//-- Verifica se o cliente trabalha com rota ou com pontos de descarga para calculo de pedagio e envio do contrato
	If SuperGetMv("MV_PAMROTA",.F.,.T.)
		AAdd (aFields,{'viagem.rota.nome', AllTrim(DTQ->DTQ_ROTA) })  			
	Else        
		//-- Retorna pontos de descarga da viagem
		PamPtoDca(@aFields, cFilOri, cViagem )
	EndIf		
	
	If lOnlyPdg .And. DTR->DTR_VALPDG > 0
		AAdd (aFields,{'viagem.pedagio.solucao.id', AllTrim(DUP->DUP_TPSPDG) })
		AAdd (aFields,{'viagem.pedagio.valor', StrTran( AllTrim(TransForm( DTR->DTR_VALPDG, '@E 999999999.99')), ',','.' ) })
		
		If DUP->DUP_TPSPDG == '5' //Pedagio pago pelo sistema Pamcard
			AAdd (aFields,{'viagem.pedagio.status.id', '2'})
			AAdd (aFields,{'viagem.pedagio.roteirizar', 'N'})
			AAdd (aFields,{'viagem.pedagio.obter.praca', 'N'})
			If lCfUtSaldo
				AAdd (aFields, {'viagem.pedagio.utiliza.saldo', Iif(lUtilSaldo == .T., 'S', 'N')} )
			EndIf
			AAdd (aFields,{'viagem.pedagio.cartao', AllTrim(DUP->DUP_IDOPE)})
		EndIf
	Else
		If DTR->DTR_VALPDG > 0
			AAdd (aFields, {'viagem.pedagio.origem', '1'} )
			AAdd (aFields, {'viagem.pedagio.valor', StrTran( AllTrim(TransForm( DTR->DTR_VALPDG, '@E 999999999.99')), ',','.' ) } )
			AAdd (aFields, {'viagem.pedagio.status.id', '2' })
			AAdd (aFields, {'viagem.pedagio.roteirizar', 'N'} )
			AAdd (aFields, {'viagem.pedagio.obter.praca', 'N'} )
		EndIf	
		If DTR->DTR_VALPDG > 0 .And. lCfUtSaldo
			AAdd (aFields, {'viagem.pedagio.utiliza.saldo', Iif(lUtilSaldo == .T., 'S', 'N')} )
		EndIf
	EndIf

	If !lOnlyPdg
		nAdiFre	:= PamAdiFre(cFilOri, cViagem, DTR->DTR_CODVEI, .F.)
		
		AAdd (aFields, {'viagem.parcela.qtde', '1' })
		AAdd (aFields, {'viagem.parcela1.tipo', '1'} ) //Adiantamento
		AAdd (aFields, {'viagem.parcela1.origem', '1'}) //Valor fixo
		AAdd (aFields, {'viagem.parcela1.data', SubStr(DtoS(dDataBase),7,2) + '/' + SubStr(DtoS(dDataBase),5,2) + '/' + SubStr(DtoS(dDataBase),1,4) })
		If nAdiFre  > 0  //Funcao que retorna o valor de adiantamento do frete (Pega as despesas da tabela SDG que movimenta Banco).
			AAdd (aFields, {'viagem.parcela1.valor', StrTran( AllTrim(TransForm( nAdiFre, '@E 999999999.99')), ',','.' ) } )  //valor do adiantamento
		Else
			AAdd (aFields,{'viagem.parcela1.valor', '1.00'}) //Informar o Valor de R$ 1.00 - Normalmente para viagem que tera contrato por periodo, esse valor eh necessario para que o sistema Pamcard nao finaize a viagem.	
		EndIf
		AAdd (aFields, {'viagem.parcela1.base','N' })
		AAdd (aFields, {'viagem.parcela1.numero.cliente','1' })
		AAdd (aFields, {'viagem.parcela1.status.id', '1'}) //Status  Pendente
		AAdd (aFields, {'viagem.parcela1.efetivacao.tipo', '2'}) //Efetivação automatica
	
		lRet := PamInsTrip(aFields, @cIDOpe) //Chamada da Função
		
		If lRet			
			RecLock('DTQ',.F.)
			If lOnlyPdg .And. DTQ->(FieldPos("DTQ_IDPDG")) > 0 
				DTQ->DTQ_IDPDG := cIdOpe
			Else
				DTQ->DTQ_IDOPE := cIdOpe
			EndIf
			DTQ->(MsUnLock())
		EndIf
	EndIf
EndIf

RestArea(aAreaDTR)
RestArea(aAreaDUP)
RestArea(aAreaDA4)
RestArea(aAreaDA3)
RestArea(aAreaDTQ)
RestArea(aAreaDUD)

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamAltPaVg ³ Autor:³ Gilson da Silva        ³ Data:³17/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Altera o Status da Parcela da Viagem de pendente para liberada³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ExpC1 = Filial Origem da Viagem                               ³±±
±±³           ³ExpC2 = Numero da Viagem                                      ³±±
±±³           ³ExpA1 = Dados da Transportadora                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamAltPaVg(ExpC1, ExpC2, ExpA1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ Apontamento da Operacao de saida, viagem Frota Propria.      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamAltPaVg(cFilOri, cViagem, aRetCNPJ)
Local lRet       := .T.
Local aFields    := {}
Local nAdiFre    := 0
Local nRetParc   := 0
Local aArea      := GetArea()
Local aAreaDTQ   := DTQ->(GetArea())                 
Local cParAdi    := '1'

Local lCIOTPerio := .F.

//Posiciona na tabela de Complementos da viagem (Veiculo da viagem).
DTR->(DbSetOrder(1))
If !DTR->(DbSeek(xFilial('DTR') + cFilOri + cViagem))
	Help("",1, "REGNOIS")
	lRet := .F.
EndIf

If lRet
	lCIOTPerio := DTR->(FieldPos("DTR_TPCIOT")) > 0 .And. DTR->DTR_TPCIOT == "2"
	
	//-- Quando utiliza CIOT por período, o id da parcela conterá o nro da viagem pois não pode ser duplicado na pamcard
	If lCIOTPerio
		cParAdi := PamIdAdto()
	EndIf
	
	nAdiFre := PamAdiFre(cFilOri, cViagem, DTR->DTR_CODVEI, .F.)
	
	If nAdiFre > 0
		//Chama a rotina que consulta a parcela da viagem
		nRetParc := PamConParc(cFilOri, cViagem, aRetCNPJ, cParAdi )
		
		If nRetParc == 0   //Nao encontrou parcela.
			Return .T.
		EndIf
		
		If nRetParc == 1 .Or. nRetParc == 3   //Parcela pendente ou bloqueada.
			AAdd (aFields,{'viagem.id', AllTrim(DTQ->DTQ_IDOPE)})
			AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
			AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
			AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
			AAdd (aFields,{'viagem.parcela.qtde', '1' })
			AAdd (aFields,{'viagem.parcela1.numero', cParAdi} )
			AAdd (aFields,{'viagem.parcela1.status.id', '2' } ) //--Liberado para Pagto.
			
			lRet := PamAltStPa(aFields) //Chamada da Função
		Else
			Help("",1, "TMSPAM008",,,3,0)//		"O status da parcela da viagem no sistema Pamcard", " nao permite apontar a operacao de saida da viagem. ", "Entre no sistema Pamcard via Web e verifique."
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aAreaDTQ)
RestArea(aArea)

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamEstPaVg ³ Autor:³ Gilson da Silva        ³ Data:³17/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Altera Status da Parcela da Viagem de Liberada para Bloqueada ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ExpC1 = Filial Origem da Viagem                               ³±±
±±³           ³ExpC2 = Numero da Viagem                                      ³±±
±±³           ³ExpA1 = Dados da Transportadora                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamEstPaVg(ExpC1, ExpC2, ExpA1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ Estorno da operacao de saida, viagem frota propria.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamEstPaVg(cFilOri, cViagem, aRetCNPJ)
Local lRet         := .T.
Local aFields      := {}
Local nRetParc     := 0
Local aArea        := GetArea()
Local aAreaDTR     := DTR->(GetArea())
Local nRet         := 0                               
Local cParAdi	   := '1'
Local lCIOTPerio := .F.

//Posiciona na tabela de Complementos da viagem.
DTR->(DbSetOrder(1))
DTR->(DbSeek(xFilial('DTR') + cFilOri + cViagem))
                                                           
lCIOTPerio := DTR->(FieldPos("DTR_TPCIOT")) > 0 .And. DTR->DTR_TPCIOT == "2"

//-- Quando utiliza CIOT por período, o id da parcela conterá o nro da viagem pois não pode ser duplicado na pamcard
If lCIOTPerio
	cParAdi := PamIdAdto()
EndIf

//Chama a rotina que consulta o status do pedágio da viagem
nRet := PamConPdVg(cFilOri, cViagem, aRetCNPJ)
If nRet == 0 .Or. nRet == 5 .Or. nRet == 8
	If nRet == 5 .Or. nRet == 8
		Help("",1, "TMSPAM011",,oObjPam:oWSResponseTo:oReturn:oFieldTo[2]:cValue,4,0) //"Valor do pedagio ja carregado no cartão.", "Estorno não permitido."
	EndIf
	Return .F.
EndIf

//Chama a rotina que consulta a parcela da viagem
nRetParc := PamConParc(cFilOri, cViagem, aRetCNPJ,  cParAdi)

If nRetParc == 0     //Nao encontrou parcela
	Return .T.
EndIf

If nRetParc = 5 //Parcela já efetivada, nao permitir estornar a operacao de saida da viagem
	Help("",1, "TMSPAM009",,,3,0)  //"Parcela ja efetivada no sistema"###" Pamcard, estorno da saida ou exclusao"###" do contrato nao sera realizado."
	lRet := .F.
EndIf

If lRet
	aFields    := {}
	AAdd (aFields,{'viagem.id', AllTrim(DTQ->DTQ_IDOPE)})
	AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
	AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
	AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
	AAdd (aFields,{'viagem.parcela.qtde', '1' })
	AAdd (aFields,{'viagem.parcela1.numero', cParAdi} )
	AAdd (aFields,{'viagem.parcela1.status.id', '3' } ) //--Parcela Bloqueada
	lRet := PamAltStPa(aFields) //Chamada da Função
EndIf

RestArea(aAreaDTR)
RestArea(aArea)

Return lRet



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamExcVge  ³ Autor:³ Gilson da Silva        ³ Data:³17/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Exclui a viagem no Sitema Pamcard							        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamExcVge                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³Estorno do Fechamento, viagem frota propria.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamExcVge(cFilOri, cViagem, aRetCNPJ)
Local lRet       := .T.
Local aFields    := {}
Local nRet       := 0

//Chama a rotina que consulta o status do pedágio da viagem
nRet := PamConPdVg(cFilOri, cViagem, aRetCNPJ)
If nRet == 0 .Or. nRet == 5 .Or. nRet == 8
	If nRet == 5 .Or. nRet == 8
		Help("",1, "TMSPAM011",,oObjPam:oWSResponseTo:oReturn:oFieldTo[2]:cValue,4,0)//"Valor do pedagio ja carregado no cartão.", "Estorno não permitido."
	EndIf
	Return .F.
EndIf

If DTQ->(FieldPos("DTQ_IDPDG")) > 0 .And. !Empty(DTQ->DTQ_IDPDG)
	AAdd (aFields,{'viagem.id', AllTrim(DTQ->DTQ_IDPDG)})
Else
	AAdd (aFields,{'viagem.id', AllTrim(DTQ->DTQ_IDOPE)})
EndIf
AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )

lRet := PamCanTrip(aFields) //Chamada da Função

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamIncCont ³ Autor:³ Gilson da Silva        ³ Data:³16/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Inclusao do Contrato no Sistema Pamcard   	                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamIncCont)                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³No Fechamento da viagem.                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamIncCont(cFilOri, cViagem, aRetCNPJ)
Local cTipDoc    := Iif(DTQ->DTQ_SERTMS == "1", "11", "5") //Se a viagem for de coleta o tipo de docto sera 11-Ordem de Coleta, senão sera 5=Conhecimento.
Local cNatCarga  := ''
Local cQuery     := ''
Local cPlacaVei  := ''
Local cPlacaRb1  := ''
Local cPlacaRb2  := ''
Local cAliasDUD  := ''
Local cAliasDT6  := ''
Local cAliasDOC  := ''
Local cTpPessoa  := ''
Local cPesoVge   := ''
Local cCodMun    := ''   
Local lCfUtSaldo := GetMv('MV_TMSCFUS',,'.F.') //Empresa configurada para Utilizar o Saldo do Cartão.
Local lUtilSaldo := GetMV('MV_TMSUTSL',,'.F.') // Utiçiza o saldo do pedágio .
Local nFimCont   := GetMV('MV_FIMCONT',,0)    
Local lRet       := .T. 

Local nQtdDoc    	:= 0
Local nCont      	:= 0
Local nQtdVei    	:= 0
Local nAdiFre    	:= 0 
Local nValPdg	  	:= 0

Local aRet       	:= Array(3)
Local aFields    	:= {}
Local aAreaDTR   	:= DTR->(GetArea())
Local aAreaDUP   	:= DUP->(GetArea())
Local aAreaDA3   	:= DA3->(GetArea())
Local aAreaSA2   	:= SA2->(GetArea())
Local aAreaDTQ   	:= DTQ->(GetArea())
Local aAreaDA4   	:= DA4->(GetArea())
Local aAreaDDQ   	:= DDQ->(GetArea())
Local aAreaDEL   	:= DEL->(GetArea())
Local aAreaSA2_2

Local dFimContr  	:= dDataBase + nFimCont
Local lOk        	:= .F.                              
Local lQtdEix    	:= DTR->(FieldPos("DTR_QTEIX")) > 0
Local lQtdEixV   	:= DTR->(FieldPos("DTR_QTEIXV")) > 0
Local cCodOpe	  	:= ''
Local aVeiculos  	:= {}                              
Local aPtoDca	  	:= {}                              
Local cParAdi    	:= '1'
Local aCodFav	 	:= {}
Local cCodFav	  	:= ''
Local cLojFav	  	:= ''
Local nQtdFav	  	:= 1
Local nX			:= 0                       
Local lConta		:= .F. //Envia dados da conta bancaria.
Local aFav			:= {} //Dados dos Favorecidos
Local lExistFav	:= .F.            
Local cIdCli		:= ""         
Local nCount		:= 0
Local cCodBan		:= ""  
Local aTaxBan		:= {}                                                  
Local nQtdTaf		:= 0
Local nTxAdBan	:= 0
Local lCIOTPerio	:= .F.
Local lExpMot 	:= .F.
Local cCPFMot 	:= ''
Local aPrcPdgOP	:= {}

//Posiciona na tabela de Complementos da viagem (Veiculo da viagem).
DTR->(DbSetOrder(1))
If DTR->(!dbSeek(xFilial('DTR') + cFilOri + cViagem))
	Help( ' ', 1, 'TMSXFUNA24' ) //-- Complemento de viagem nao encontrado (DTR)
	Return .F.         
Else
	cCodOpe 	 := DTR->DTR_CODOPE	
	lCIOTPerio := DTR->(FieldPos("DTR_TPCIOT")) > 0 .And. DTR->DTR_TPCIOT == "2"
EndIf

//-- Quando utiliza CIOT por período, o id da parcela conterá o nro da viagem pois não pode ser duplicado na pamcard
If lCIOTPerio
	cParAdi := PamIdAdto()
EndIf

nRecDTR := DTR->(Recno())	
//Posiciona na tabela de viagens
DTQ->(DbSetOrder(2))
If DTQ->(!dbSeek(xFilial('DTQ') + cFilOri + cViagem))
	Help(' ', 1, 'TMSXFUNA07') 	//-- Viagem nao encontrada (DTQ).
	Return .F.                        
Else
	cRotaVge := DTQ->DTQ_ROTA	
EndIf
nRecDTQ := DTQ->(Recno())	

//Posiciona na tabela de Motorista da viagem.
DUP->(DbSetOrder(1))
If DUP->(DbSeek(xFilial('DUP') + cFilOri + cViagem))
	lOk := .T.
	If DUP->( FieldPos('DUP_CONDUT') ) > 0
		While DUP->(!EOF()) .And. xFilial('DUP')+DTR->DTR_FILORI+DTR->DTR_VIAGEM ==;
			DUP->DUP_FILIAL+DUP->DUP_FILORI+DUP->DUP_VIAGEM
			If DUP->DUP_CONDUT == '1'
				lOk := .T.
				Exit
			EndIf
			DUP->(DbSkip())
		EndDo
	EndIf
EndIf

DA4->(DbSetOrder(1))
If DA4->(MsSeek(xFilial("DA4")+DUP->DUP_CODMOT))
  cCPFMot := DA4->DA4_CGC
EndIF

If lOk
	
	//Posiciona na tabela de veículos.
	DA3->(DbSetOrder(1))
	DA3->(DbSeek(xFilial('DA3')+DTR->DTR_CODVEI))
	
	AAdd(aVeiculos,{ DTR->DTR_CODVEI, Iif(lQtdEix , DTR->DTR_QTDEIX , DA3->DA3_QTDEIX ) ,;
												 Iif(lQtdEixV, DTR->DTR_QTEIXV, DA3->DA3_QTDEIX ) })
												 
	/*	VERIFICA SE POSSUI FAVORECIDO NO VEICULO OU FORNECEDOR*/
	aCodFav := T250BscFav(DTR->DTR_CODVEI,DA3->DA3_CODFOR,DA3->DA3_LOJFOR)	// retorna o codigo do Favorecido 
	If !Empty(aCodFav)
		cCodFav := aCodFav[1][1]
		cLojFav := aCodFav[1][2]
		lExistFav := .T.
	EndIf	
	
	//Posiciona na Tabela de Fornecedor do veículo
	SA2->(dbSetOrder(1))
	SA2->(DbSeek(xFilial("SA2")+DA3->DA3_CODFOR+DA3->DA3_LOJFOR) )
	cTpPessoa := Iif(SA2->A2_TIPO=="F", '2', '1')
	
	cPlacaVei  := StrTran(DA3->DA3_PLACA," ","")
	cPlacaVei  := StrTran(cPlacaVei,"-","")
	
	cNatCarga:= PamVldCarg(cFilOri, cViagem)
	
	AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
	AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
	AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )

	If cTpPessoa == '1'
		AAdd (aFields,{'viagem.cartao.empresa.nome', AllTrim(SA2->A2_NOME)} )
		AAdd (aFields,{'viagem.cartao.empresa.cnpj', AllTrim(SA2->A2_CGC) } )				
	EndIf                                                          
	
	aFav := PamQtdFav(lExistFav)	
	IIf(Len(aFav)>1,nQtdFav++,)
	
	AAdd (aFields,{'viagem.contrato.numero',cFilOri+cViagem})
	
	If cTpPessoa == '2'
		lExpMot := AllTrim(cCPFMot) <> AllTrim(SA2->A2_CGC) .AND. !Empty(cCPFMot)
	Else
		If AliasIndic('DDQ')
			DDQ->(dbSetOrder(1))	
			If DDQ->(MsSeek(xFilial('DDQ')+DUP->DUP_IDOPE))
				lExpMot := AllTrim(cCPFMot) <> AllTrim(DDQ->DDQ_CGC) .AND. !Empty(cCPFMot)
			EndIf
		EndIf
	EndIf
	If lExpMot
	   AAdd (aFields,{'viagem.favorecido.qtde',AllTrim(Str(nQtdFav+1))})
	Else	
	   AAdd (aFields,{'viagem.favorecido.qtde',AllTrim(Str(nQtdFav))})
	EndIF	

	For nX := 1 To nQtdFav		
		If nX == 2 .And. aFav[nX][1] == '2' //Se houver necessidade de enviar o Favorecido Posiciona no SA2 do mesmo.
			If !SA2->(dbSeek(xFilial('SA2')+cCodFav+cLojFav))
				Help(' ', 1, 'TMSA24071') //'Não foi encontrado o favorecido', 'no cadastro de fornecedor.'
				lRet := .F.
				Exit
			EndIf
		EndIf          
		If lRet          			
			AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.tipo',AllTrim(Str(nX))})
			AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento.qtde', IIf(nx==1,'2','1')})  //Se for incluir o favorecido do veiculo ou fornecedor envia apenas um documento.
			AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento1.tipo', cTpPessoa})			
			AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento1.numero', AllTrim(SA2->A2_CGC)})
			If nX == 1 //Manda o RNTRC apenas do Proprietario do Veiculo
				AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento2.tipo', Iif(cTpPessoa== '1', '6', '5') })  //Se pessoa juridica o tipo de docto RNTRC eh igual a 6, senao o tipo de docto RNTRC eh igual a 5.
				AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento2.numero', AllTrim(SA2->A2_RNTRC)})
			EndIf
			If nX == 1
				AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.meio.pagamento', aFav[nX][2]})
				lConta := aFav[nX][2] <> '1'
			ElseIf DUP->(FieldPos('DUP_FORADT')>0)
				AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.meio.pagamento', aFav[nX][2]})
				lConta := aFav[nX][2] <> '1'
			EndIf

			If lConta
				AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.banco'	 , AllTrim(SA2->A2_BANCO)+ Iif(SA2->(FieldPos('A2_DVCTA')>0),AllTrim(SA2->A2_DVCTA),"") })
				AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.agencia', AllTrim(SA2->A2_AGENCIA)})
				AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.numero' , AllTrim(SA2->A2_NUMCON)	})
				AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.tipo'	 , AllTrim(SA2->A2_TPCONTA)})
			Else
				AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.cartao.numero', AllTrim(DUP->DUP_IDOPE)})
			EndIf			
		EndIf	
	Next
	
	If lExpMot
	  nX := nQtdFav + 1
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.tipo','3'})
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento.qtde','2'})
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento1.tipo','2'})
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento1.numero', AllTrim(DA4->DA4_CGC)})
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento2.tipo','3'})
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento2.numero', AllTrim(DA4->DA4_RG)})
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.documento2.uf', AllTrim(DA4->DA4_RGEST)})
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.nome', AllTrim(DA4->DA4_NOME)})	  
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.data.nascimento', SubStr(DtoS(DA4->DA4_DATNAS),7,2) + '/' + SubStr(DtoS(DA4->DA4_DATNAS),5,2) + '/' + SubStr(DtoS(DA4->DA4_DATNAS),1,4) } )	  
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.endereco.logradouro', AllTrim(FisGetEnd(DA4->DA4_END)[1])})
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.endereco.numero', AllTrim(cValtoChar( FisGetEnd(DA4->DA4_END)[2]))})
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.endereco.bairro', AllTrim(DA4->DA4_BAIRRO)})
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.endereco.cidade.ibge', TMS120CDUF(DA4->DA4_EST, '1') + AllTrim(DA4->DA4_CODMUN) } )
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.endereco.cep', AllTrim(DA4->DA4_CEP)})
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.telefone.ddd', AllTrim(DA4->DA4_DDD)})
	  AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.telefone.numero', AllTrim(StrTran(DA4->DA4_TEL,"-","")) } )
	  
	  DEL->( DbSetOrder(2) )
	  If DEL->( MsSeek(xFilial('DEL') + DA4->DA4_COD + cCodOpe ))
	    AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.meio.pagamento','1'})
	    AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.cartao.numero', AllTrim(DEL->DEL_IDOPE)})
	  Else	
	    aAreaSA2_2 := SA2->(GetArea())
	    SA2->(dbSetOrder(1))
	    SA2->(DbSeek(xFilial("SA2")+DA4->DA4_FORNEC+DA4->DA4_LOJA) )
	    AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.meio.pagamento','2'})	      
	    AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.banco', AllTrim(SA2->A2_BANCO)+ Iif(SA2->(FieldPos('A2_DVCTA')>0),AllTrim(SA2->A2_DVCTA),"") })
	    AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.agencia', AllTrim(SA2->A2_AGENCIA)})
	    AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.numero', AllTrim(SA2->A2_NUMCON)	})
	    AAdd (aFields,{'viagem.favorecido'+AllTrim(Str(nX))+'.conta.tipo', AllTrim(SA2->A2_TPCONTA)})
	    RestArea(aAreaSA2_2)
	  EndIf	  	  
	EndIF
	
	If lRet
		If nQtdFav > 1
			If !SA2->(dbSeek(xFilial('SA2')+DA3->DA3_CODFOR+DA3->DA3_LOJFOR))		
				Help(' ', 1, 'TMSA24072') //'Não foi encontrado o fornecedor do ', 'motorista no cadastro de fornecedor.'
				lRet := .F.
			EndIf
		EndIf
		If lRet
			nQtdVei:= 1
			If !Empty(DTR->DTR_CODRB1)
				nQtdVei++
			EndIf
			
			If !Empty(DTR->DTR_CODRB2)
				nQtdVei++
			EndIf
			
			AAdd (aFields,{'viagem.veiculo.qtde', cValToChar(nQtdVei)})
			AAdd (aFields,{'viagem.veiculo1.placa', AllTrim(cPlacaVei)})
			AAdd (aFields,{'viagem.veiculo1.rntrc', AllTrim(SA2->A2_RNTRC) })
			
			If !Empty(DTR->DTR_CODRB1)
				//Posiciona na tabela de veículos.
				DA3->(DbSetOrder(1))
				DA3->(DbSeek(xFilial('DA3')+DTR->DTR_CODRB1))
				
				AAdd(aVeiculos,{ DTR->DTR_CODRB1, Iif(lQtdEix , 0, DA3->DA3_QTDEIX ) ,;
			 							  					 Iif(lQtdEixV, 0, DA3->DA3_QTDEIX ) })
				
				//Posiciona na Tabela de Fornecedor do primeiro reboque
				SA2->(dbSetOrder(1))
				SA2->(DbSeek(xFilial("SA2")+DA3->DA3_CODFOR+DA3->DA3_LOJFOR) )
				
				cPlacaRB1  := StrTran(DA3->DA3_PLACA," ","")
				cPlacaRB1  := StrTran(cPlacaRB1,"-","")
				
				AAdd (aFields,{'viagem.veiculo2.placa', AllTrim(cPlacaRB1)})
				AAdd (aFields,{'viagem.veiculo2.rntrc', AllTrim(SA2->A2_RNTRC)})
			EndIf
			
			If !Empty(DTR->DTR_CODRB2)
				//Posiciona na tabela de veículos.
				DA3->(DbSetOrder(1))
				DA3->(DbSeek(xFilial('DA3')+DTR->DTR_CODRB2))
				
				AAdd(aVeiculos,{ DTR->DTR_CODRB2, Iif(lQtdEix , 0, DA3->DA3_QTDEIX ) ,;
															 Iif(lQtdEixV, 0, DA3->DA3_QTDEIX ) })
				
				//Posiciona na Tabela de Fornecedor do segundo reboque
				SA2->(dbSetOrder(1))
				SA2->(DbSeek(xFilial("SA2")+DA3->DA3_CODFOR+DA3->DA3_LOJFOR) )
				
				cPlacaRB2  := StrTran(DA3->DA3_PLACA," ","")
				cPlacaRB2  := StrTran(cPlacaRB2,"-","")
				
				AAdd (aFields,{'viagem.veiculo3.placa', AllTrim(cPlacaRB2)})
				AAdd (aFields,{'viagem.veiculo3.rntrc', AllTrim(SA2->A2_RNTRC) })
			EndIf
			
			AAdd (aFields,{'viagem.veiculo.categoria', AllTrim(cValToChar( PamCatVeic(DTR->DTR_QTDEIX) ) ) })
			AAdd (aFields,{'viagem.data.partida', SubStr(DtoS(dDataBase),7,2) + '/' + SubStr(DtoS(dDataBase),5,2) + '/' + SubStr(DtoS(dDataBase),1,4) })
			
			If lCIOTPerio
				dFimContr := DTR->DTR_DTFMCI
			EndIf			
			AAdd (aFields,{'viagem.data.termino', SubStr(DtoS(dFimContr),7,2) + '/' + SubStr(DtoS(dFimContr),5,2) + '/' + SubStr(DtoS(dFimContr),1,4) })
			
			nValPdg := DTR->DTR_VALPDG
			
			//-- Verifica se o cliente trabalha com rota ou com pontos de descarga para calculo de pedagio e envio do contrato
			If SuperGetMv("MV_PAMROTA",.F.,.T.)
				AAdd (aFields,{'viagem.rota.nome', AllTrim(DTQ->DTQ_ROTA) })  	
			Else                                                  
				PamPtoDca(@aFields, cFilOri, cViagem, @aPtoDca )
				If DEG->(FieldPos('DEG_CALPDG')) > 0 .And. Posicione('DEG',1,xFilial('DEG')+cCodOpe,'DEG_CALPDG') == '2' //-- Calcula pela operadora
					//-- Retorna pontos de descarga da viagem                      
					nValPdg := TmsCalPdg(aVeiculos,cRotaVge,cCodOpe,,aPtoDca,,@aPrcPdgOP)
					If nValPdg > 0
						RecLock('DTR',.F.)
						DTR->DTR_VALPDG := nValPdg
						MsUnLock()
					EndIf
				EndIf	
			EndIf		
			
			If nValPdg > 0 .And. !lCIOTPerio
				AAdd (aFields,{'viagem.pedagio.solucao.id', AllTrim(DUP->DUP_TPSPDG) })
				AAdd (aFields,{'viagem.pedagio.valor', StrTran( AllTrim(TransForm( nValPDG, '@E 999999999.99')), ',','.' ) })
				
				If DUP->DUP_TPSPDG == '5' //Pedagio pago pelo sistema Pamcard
					If DEG->(FieldPos('DEG_CALPDG')) > 0 .And. Posicione('DEG',1,xFilial('DEG')+cCodOpe,'DEG_CALPDG') == '1' //-- Calcula pela operadora
						AAdd (aFields,{'viagem.pedagio.status.id', '1'})
						AAdd (aFields,{'viagem.pedagio.roteirizar', 'N'})
						AAdd (aFields,{'viagem.pedagio.obter.praca', 'N'})
						If lCfUtSaldo
							AAdd (aFields, {'viagem.pedagio.utiliza.saldo', Iif(lUtilSaldo == .T., 'S', 'N')} )
						EndIf
						AAdd (aFields,{'viagem.pedagio.cartao.numero', AllTrim(DUP->DUP_IDOPE)})
					Else
						AAdd (aFields,{'viagem.pedagio.status.id', '2'})
						AAdd (aFields,{'viagem.pedagio.roteirizar', 'N'})
						AAdd (aFields,{'viagem.pedagio.obter.praca', 'N'})
						If lCfUtSaldo
							AAdd (aFields, {'viagem.pedagio.utiliza.saldo', Iif(lUtilSaldo == .T., 'S', 'N')} )
						EndIf
						AAdd (aFields,{'viagem.pedagio.cartao.numero', AllTrim(DUP->DUP_IDOPE)})

						If !Empty(aPrcPdgOP)
							AAdd (aFields, {'viagem.pedagio.praca.qtde', cValToChar(Len(aPrcPdgOP))})
							For nCount := 1 to Len(aPrcPdgOP)
								AAdd (aFields, {'viagem.pedagio.praca'+cValToChar(nCount)+'.id', cValToChar(aPrcPdgOP[nCount][1]) })
								AAdd (aFields, {'viagem.pedagio.praca'+cValToChar(nCount)+'.valor', cValToChar(aPrcPdgOP[nCount][2]) })
							Next nCount
						EndIf
					EndIf
				EndIf
			EndIf                                                                                                           
				
			AAdd(aFields,{'viagem.carga.natureza', AllTrim(cNatCarga)})
			
			If DTQ->DTQ_SERTMS == '1' //Viagem de coleta   
				//Somatoria do Peso da viagem  
				cQuery := " SELECT SUM(DT6_PESO) PESO "
				cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
				cQuery +=              RetSqlName("DT6") + " DT6, "
				cQuery +=              RetSqlName("DT5") + " DT5, "
				cQuery +=              RetSqlName("DUE") + " DUE, "
				cQuery +=              RetSqlName("SA1") + " SA1R, "
				cQuery +=              RetSqlName("SA1") + " SA1D "
				cQuery += " WHERE DUD.DUD_FILIAL = '" + xFilial("DUD")+"'"
				cQuery += " AND DUD.DUD_FILORI = '" + cFilOri+"'"
				cQuery += " AND DUD.DUD_VIAGEM = '" + cViagem + "'"
				cQuery += " AND DUD.DUD_STATUS <> '9' "
				cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += " AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
				cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
				cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
				cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
				cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += " AND DT5.DT5_FILIAL = '" + xFilial("DT5") + "'"
				cQuery += " AND DT5.DT5_FILDOC = DT6.DT6_FILDOC"
				cQuery += " AND DT5.DT5_DOC = DT6.DT6_DOC"
				cQuery += " AND DT5.DT5_SERIE = DT6.DT6_SERIE"
				cQuery += " AND DT5.D_E_L_E_T_ = ' ' "  
				cQuery += " AND DUE.DUE_FILIAL = '" + xFilial("DUE")+"'""
				cQuery += " AND DUE.DUE_DDD = DT5_DDD "
				cQuery += " AND DUE.DUE_TEL = DT5_TEL "
				cQuery += " AND DUE.D_E_L_E_T_ = ' ' "  
				cQuery += " AND SA1R.A1_FILIAL = '" + xFilial("SA1")+"'"
				cQuery += " AND SA1R.A1_COD    = DUE_CODCLI "
				cQuery += " AND SA1R.A1_LOJA   = DUE_LOJCLI "  
				cQuery += " AND SA1R.A1_TIPO <> 'X' "
				cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "  
				cQuery += " AND SA1D.A1_FILIAL = '" + xFilial("SA1")+"'"  
				cQuery += " AND SA1D.A1_COD    = DT5_CLIDES "
				cQuery += " AND SA1D.A1_LOJA   = DT5_LOJDES "  
				cQuery += " AND SA1D.A1_TIPO   <> 'X' "
				cQuery += " AND SA1D.D_E_L_E_T_ = ' '
			
				cQuery := ChangeQuery(cQuery)
				
				cAliasDT6 := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDT6,.F.,.T.)
				
				cPesoVge := Iif( (cAliasDT6)->PESO == 0, '1',  AllTrim(TransForm( (cAliasDT6)->PESO, PesqPict('DT6','DT6_VALFRE'))) )
				cPesoVge := StrTran(cPesoVge, '.','')
				cPesoVge := StrTran(cPesoVge, ',','.')
				(cAliasDT6)->(DbCloseArea())
				
				//Quantidade de documentos da viagem
				cQuery := " SELECT COUNT(DUD_DOC) QTDDOC "
				cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
				cQuery +=              RetSqlName("DT6") + " DT6, "
				cQuery +=              RetSqlName("DT5") + " DT5, "
				cQuery +=              RetSqlName("DUE") + " DUE, "
				cQuery +=              RetSqlName("SA1") + " SA1R,"
				cQuery +=              RetSqlName("SA1") + " SA1D "
				cQuery += " WHERE DUD.DUD_FILIAL = '"+xFilial("DUD")+"'"
				cQuery += " AND DUD.DUD_FILORI = '"+cFilOri+"'"
				cQuery += " AND DUD.DUD_VIAGEM = '"+cViagem+"'"
				cQuery += " AND DUD.DUD_STATUS <> '9' "
				cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += " AND DT6.DT6_FILIAL = '"+xFilial("DT6") + "'"
				cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
				cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
				cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
				cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += " AND DT5.DT5_FILIAL = '"+xFilial("DT5") + "'"
				cQuery += " AND DT5.DT5_FILDOC = DT6.DT6_FILDOC"
				cQuery += " AND DT5.DT5_DOC = DT6.DT6_DOC"
				cQuery += " AND DT5.DT5_SERIE = DT6.DT6_SERIE"
				cQuery += " AND DT5.D_E_L_E_T_ = ' ' "  
				cQuery += " AND DUE.DUE_FILIAL = '"+xFilial("DUE")+"'""
				cQuery += " AND DUE.DUE_DDD = DT5_DDD "
				cQuery += " AND DUE.DUE_TEL = DT5_TEL "
				cQuery += " AND DUE.D_E_L_E_T_ = ' ' "  
				cQuery += " AND SA1R.A1_FILIAL = '"+xFilial("SA1")+"'"
				cQuery += " AND SA1R.A1_COD    = DUE_CODCLI "
				cQuery += " AND SA1R.A1_LOJA   = DUE_LOJCLI "    
				cQuery += " AND SA1R.A1_TIPO <> 'X' "
				cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "  
				cQuery += " AND SA1D.A1_FILIAL = '"+xFilial("SA1")+"'"  
				cQuery += " AND SA1D.A1_COD    = DT5_CLIDES "
				cQuery += " AND SA1D.A1_LOJA   = DT5_LOJDES " 
				cQuery += " AND SA1D.A1_TIPO   <> 'X' " 
				cQuery += " AND SA1D.D_E_L_E_T_ = ' '
				
				cQuery := ChangeQuery(cQuery)
				
				cAliasDUD := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDUD,.F.,.T.) 
				nQtdDoc := (cAliasDUD)->QTDDOC
				(cAliasDUD)->(DbCloseArea()) 
				
				//Seleciona os documentos da viagem                                                                                          
				cQuery := " SELECT DUD_FILDOC, DUD_DOC, DUD_SERIE, DT6_QTDVOL, SA1R.A1_PESSOA PESSOAREM, SA1R.A1_EST ESTREM, SA1R.A1_COD_MUN COD_MUNREM, "
				cQuery += " SA1R.A1_CGC CGCREM, SA1R.A1_NOME NOMEREM, SA1R.A1_END ENDREM, SA1R.A1_BAIRRO BAIRROREM , SA1R.A1_CEP CEPREM,"
				cQuery += " SA1D.A1_PESSOA PESSOADES, SA1D.A1_EST ESTDES, SA1D.A1_COD_MUN COD_MUNDES, SA1D.A1_CGC CGCDES, SA1D.A1_NOME NOMEDES, "
				cQuery += "  SA1D.A1_END ENDDES, SA1D.A1_BAIRRO BAIRRODES, SA1D.A1_CEP CEPDES "
				cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
				cQuery +=              RetSqlName("DT6") + " DT6, "
				cQuery +=              RetSqlName("DT5") + " DT5, "
				cQuery +=              RetSqlName("DUE") + " DUE, "
				cQuery +=              RetSqlName("SA1") + " SA1R, "
				cQuery +=              RetSqlName("SA1") + " SA1D "
				cQuery += " WHERE DUD.DUD_FILIAL = '"+xFilial("DUD")+"'"
				cQuery += " AND DUD.DUD_FILORI = '"+cFilOri+"'"
				cQuery += " AND DUD.DUD_VIAGEM = '"+cViagem+"'"
				cQuery += " AND DUD.DUD_STATUS <> '9' "
				cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += " AND DT6.DT6_FILIAL = '"+xFilial("DT6") + "'"
				cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
				cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
				cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
				cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += " AND DT5.DT5_FILIAL = '"+xFilial("DT5") + "'"
				cQuery += " AND DT5.DT5_FILDOC = DT6.DT6_FILDOC"
				cQuery += " AND DT5.DT5_DOC = DT6.DT6_DOC"
				cQuery += " AND DT5.DT5_SERIE = DT6.DT6_SERIE"
				cQuery += " AND DT5.D_E_L_E_T_ = ' ' "  
				cQuery += " AND DUE.DUE_FILIAL = '"+xFilial("DUE")+"'""
				cQuery += " AND DUE.DUE_DDD = DT5_DDD "
				cQuery += " AND DUE.DUE_TEL = DT5_TEL "
				cQuery += " AND DUE.D_E_L_E_T_ = ' ' "  
				cQuery += " AND SA1R.A1_FILIAL = '"+xFilial("SA1")+"'"
				cQuery += " AND SA1R.A1_COD    = DUE_CODCLI "
				cQuery += " AND SA1R.A1_LOJA   = DUE_LOJCLI "    
				cQuery += " AND SA1R.A1_TIPO <> 'X' "
				cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "  
				cQuery += " AND SA1D.A1_FILIAL = '"+xFilial("SA1")+"'"  
				cQuery += " AND SA1D.A1_COD    = DT5_CLIDES "
				cQuery += " AND SA1D.A1_LOJA   = DT5_LOJDES " 
				cQuery += " AND SA1D.A1_TIPO   <> 'X' " 
				cQuery += " AND SA1D.D_E_L_E_T_ = ' '    
				cQuery += " ORDER BY DUD_DOC, DUD_SERIE
				cQuery := ChangeQuery(cQuery)
				
				cAliasDOC := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDOC,.F.,.T.) 
			  
			Else//Viagens de Transferencia e Entrega
				
				//Somatoria do Peso da viagem      
				cQuery := " SELECT SUM(DT6_PESO) PESO "
				cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
				cQuery +=              RetSqlName("DT6") + " DT6, "
				cQuery +=              RetSqlName("SA1") + " SA1R, "
				cQuery +=              RetSqlName("SA1") + " SA1D, "
				cQuery += " WHERE DUD.DUD_FILIAL = '" + xFilial("DUD")+"'"
				cQuery += " AND DUD.DUD_FILORI = '" + cFilOri+"'"
				cQuery += " AND DUD.DUD_VIAGEM = '" + cViagem+"'"
				cQuery += " AND DUD.DUD_STATUS <> '9' "
				cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += " AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
				cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
				cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
				cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
				cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += " AND SA1R.A1_FILIAL = '" + xFilial("SA1")+"'"  
				cQuery += " AND SA1R.A1_COD  = DT6.DT6_CLIREM "
				cQuery += " AND SA1R.A1_LOJA = DT6.DT6_LOJREM "  
				cQuery += " AND SA1R.A1_TIPO <> 'X' "
				cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "   
				cQuery += " AND SA1D.A1_FILIAL = '" + xFilial("SA1")+"'"  
				cQuery += " AND SA1D.A1_COD    = DT6.DT6_CLIDES "
				cQuery += " AND SA1D.A1_LOJA   = DT6.DT6_LOJDES "  
				cQuery += " AND SA1D.A1_TIPO <> 'X' "
				cQuery += " AND SA1D.D_E_L_E_T_ = ' ' "    
				
				cQuery := ChangeQuery(cQuery)
				
				cAliasDT6 := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDT6,.F.,.T.)
				
				cPesoVge := Iif( (cAliasDT6)->PESO == 0, '1',  AllTrim(TransForm( (cAliasDT6)->PESO, PesqPict('DT6','DT6_VALFRE'))) )
				cPesoVge := StrTran(cPesoVge, '.','')
				cPesoVge := StrTran(cPesoVge, ',','.')  
				(cAliasDT6)->(DbCloseArea())
				
				//Quantidade de documentos da viagem
				cQuery := " SELECT COUNT(DUD_DOC) QTDDOC  "
				cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
				cQuery +=              RetSqlName("DT6") + " DT6, "
				cQuery +=              RetSqlName("SA1") + " SA1R, "
				cQuery +=              RetSqlName("SA1") + " SA1D, "
				cQuery += " WHERE DUD.DUD_FILIAL = '" + xFilial("DUD")+"'"
				cQuery += " AND DUD.DUD_FILORI = '" + cFilOri+"'"
				cQuery += " AND DUD.DUD_VIAGEM = '" + cViagem+"'"
				cQuery += " AND DUD.DUD_STATUS <> '9' "
				cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += " AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
				cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
				cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
				cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
				cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += " AND SA1R.A1_FILIAL = '" + xFilial("SA1")+"'"  
				cQuery += " AND SA1R.A1_COD  = DT6.DT6_CLIREM "
				cQuery += " AND SA1R.A1_LOJA = DT6.DT6_LOJREM "  
				cQuery += " AND SA1R.A1_TIPO <> 'X' "
				cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "   
				cQuery += " AND SA1D.A1_FILIAL = '" + xFilial("SA1")+"'"  
				cQuery += " AND SA1D.A1_COD    = DT6.DT6_CLIDES "
				cQuery += " AND SA1D.A1_LOJA   = DT6.DT6_LOJDES "  
				cQuery += " AND SA1D.A1_TIPO <> 'X' "
				cQuery += " AND SA1D.D_E_L_E_T_ = ' ' "    
				
				cQuery := ChangeQuery(cQuery)
				
				cAliasDUD := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDUD,.F.,.T.) 
				nQtdDoc := (cAliasDUD)->QTDDOC
				(cAliasDUD)->(DbCloseArea()) 
				
				//Seleciona os documentos da viagem
				cQuery := " SELECT DUD_FILDOC, DUD_DOC, DUD_SERIE, DT6_QTDVOL, SA1R.A1_PESSOA PESSOAREM, SA1R.A1_EST ESTREM, SA1R.A1_COD_MUN COD_MUNREM, "
				cQuery += " SA1R.A1_CGC CGCREM, SA1R.A1_NOME NOMEREM, SA1R.A1_END ENDREM, SA1R.A1_BAIRRO BAIRROREM , SA1R.A1_CEP CEPREM,"
				cQuery += " SA1D.A1_PESSOA PESSOADES, SA1D.A1_EST ESTDES, SA1D.A1_COD_MUN COD_MUNDES, SA1D.A1_CGC CGCDES, SA1D.A1_NOME NOMEDES, "
				cQuery += " SA1D.A1_END ENDDES, SA1D.A1_BAIRRO BAIRRODES, SA1D.A1_CEP CEPDES "
				cQuery += " FROM " + RetSqlName("DUD") + " DUD, "
				cQuery +=            RetSqlName("DT6") + " DT6, "
				cQuery +=            RetSqlName("SA1") + " SA1R, "
				cQuery +=            RetSqlName("SA1") + " SA1D "
				cQuery += " WHERE DUD.DUD_FILIAL = '"+xFilial("DUD")+"'"
				cQuery += " AND DUD.DUD_FILORI = '"+cFilOri+"'"
				cQuery += " AND DUD.DUD_VIAGEM = '"+cViagem+"'"
				cQuery += " AND DUD.DUD_STATUS <> '9' "
				cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
				cQuery += " AND DT6.DT6_FILIAL = '"+xFilial("DT6") + "'"
				cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
				cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
				cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
				cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
				cQuery += " AND SA1R.A1_FILIAL = '"+xFilial("SA1")+"'"
				cQuery += " AND SA1R.A1_COD    = DT6.DT6_CLIREM "
				cQuery += " AND SA1R.A1_LOJA   = DT6.DT6_LOJREM "    
				cQuery += " AND SA1R.A1_TIPO <> 'X' "
				cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "  
				cQuery += " AND SA1D.A1_FILIAL = '"+xFilial("SA1")+"'"  
				cQuery += " AND SA1D.A1_COD    = DT6.DT6_CLIDES "
				cQuery += " AND SA1D.A1_LOJA   = DT6.DT6_LOJDES " 
				cQuery += " AND SA1D.A1_TIPO   <> 'X' " 
				cQuery += " AND SA1D.D_E_L_E_T_ = ' '    
				cQuery += " ORDER BY DUD_DOC, DUD_SERIE
				cQuery := ChangeQuery(cQuery)
				
				cAliasDOC := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDOC,.F.,.T.) 
			EndIf		
			
			AAdd (aFields,{'viagem.carga.peso', cPesoVge })  //Peso da viagem
			AAdd (aFields,{'viagem.documento.qtde', Iif(nQtdDoc == 0, '1', AllTrim(Str(nQtdDoc)) )})//Quantidade de doctos.   
			
			If nQtdDoc > 0  
				(cAliasDOC)->(dbGoTop()) 
				
				nCont := 0
				While (cAliasDOC)->(!Eof())
			
					nCont++
							
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.tipo', cTipDoc})//Se Coleta = 11 -ordem de coleta  se transferencia ou entrega = 5=conhecimento
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.numero',  AllTrim((cAliasDOC)->DUD_FILDOC)+"-"+AllTrim((cAliasDOC)->DUD_DOC)})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.serie', AllTrim((cAliasDOC)->DUD_SERIE)})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.quantidade', AllTrim(cValToChar((cAliasDOC)->DT6_QTDVOL))})
					
					//Informacoes do Remetente
					cTpPessoa := Iif((cAliasDOC)->PESSOAREM=="F", '2', '1')
			  		cCodMun   := TMS120CDUF((cAliasDOC)->ESTREM, '1') + AllTrim((cAliasDOC)->COD_MUNREM)
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal.qtde', '2'})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.tipo', '1'})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.documento.tipo', AllTrim(cTpPessoa)})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.documento.numero', AllTrim((cAliasDOC)->CGCREM)})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.nome', SubStr(AllTrim((cAliasDOC)->NOMEREM),1,40)})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.logradouro', SubStr(AllTrim((cAliasDOC)->ENDREM),1,40)})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.numero', '01'})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.bairro', Substr(AllTrim((cAliasDOC)->BAIRROREM),1,30) })
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.cidade.ibge', AllTrim(cCodMun)})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.cep', AllTrim((cAliasDOC)->CEPREM)})
							
					//Informacoes do Destinatario  
					cTpPessoa := Iif((cAliasDOC)->PESSOADES=="F", '2', '1')
					cCodMun   := 	TMS120CDUF((cAliasDOC)->ESTDES, '1') + AllTrim((cAliasDOC)->COD_MUNDES)
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.tipo', '2'})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.documento.tipo', AllTrim(cTpPessoa) })
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.documento.numero', AllTrim((cAliasDOC)->CGCDES)})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.nome', SubStr(AllTrim((cAliasDOC)->NOMEDES),1,40) })
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.logradouro', SubStr(AllTrim((cAliasDOC)->ENDDES),1,40) })
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.numero', '01'})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.bairro', SubStr(AllTrim((cAliasDOC)->BAIRRODES),1,40) })
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.cidade.ibge', AllTrim(cCodMun)})
					AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.cep', AllTrim((cAliasDOC)->CEPDES)})
				
					(cAliasDOC)->(DbSkip())
				EndDo 
			Else   //Viagem vazia ou viagem sem informacao dos documentos.
				nCont := 1
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.tipo', '5'})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.numero',  'Nao Declarado'}) 
				
				//Informacoes da Transportadora
				cCodMun   := AllTrim(SM0->M0_CODMUN)
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal.qtde', '2'})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.tipo', '1'})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.documento.tipo', '1'})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.documento.numero', AllTrim(SM0->M0_CGC)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.nome', SubStr(AllTrim(SM0->M0_NOMECOM),1,40)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.logradouro', SubStr(AllTrim(SM0->M0_ENDCOB),1,40)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.numero', '01'})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.bairro', Substr(AllTrim(SM0->M0_BAIRCOB),1,30) })
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.cidade.ibge', AllTrim(cCodMun)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.cep', AllTrim(SM0->M0_CEPCOB)})
						
				
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.tipo', '2'})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.documento.tipo', '1' })
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.documento.numero', AllTrim(SM0->M0_CGC)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.nome', SubStr(AllTrim(SM0->M0_NOMECOM),1,40) })
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.logradouro', SubStr(AllTrim(SM0->M0_ENDCOB),1,40) })
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.numero', '01'})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.bairro', SubStr(AllTrim(SM0->M0_BAIRCOB),1,40) })
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.cidade.ibge', AllTrim(cCodMun)})
				AAdd (aFields,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.cep', AllTrim(SM0->M0_CEPCOB)})
			EndIf	
			(cAliasDOC)->(DbCloseArea()) 

			If DUP->(FieldPos('DUP_QTDSAQ')>0)
				cCodBan	:= PamCodBan(DUP->DUP_CODMOT, AllTrim(DUP->DUP_IDOPE))
				nTxAdBan	:= PamTaxTot(cCodBan, DUP->DUP_QTDSAQ, DUP->DUP_QTDTRA)
			EndIf
			
	
			DTR->(dbGoTo(nRecDTR))
			nAdiFre := PamAdiFre(cFilOri, cViagem, DTR->DTR_CODVEI, .F. )

			//-- Quando tem taxa de banco, divide adiantamento da taxa de banco
			If lCIOTPerio .And. !Empty(nTxAdBan) .And. !Empty(nAdiFre)
				AAdd (aFields,{'viagem.parcela.qtde', '2'})
			Else
				AAdd (aFields,{'viagem.parcela.qtde', '1'})
			EndIf
			AAdd (aFields,{'viagem.parcela1.efetivacao.tipo', '2'})//Efetivacao automatica

			If !lCIOTPerio
				nAdiFre += nTxAdBan
			EndIf
			
			If nAdiFre + nTxAdBan == 0 
				AAdd (aFields,{'viagem.parcela1.valor', '1.00'}) //Informar o Valor de R$ 1.00 - Normalmente para viagem que tera contrato por periodo, esse valor eh necessario para que o sistema Pamcard nao finaize a viagem.
			ElseIf !Empty(nAdiFre)
				AAdd (aFields,{'viagem.parcela1.valor', StrTran( AllTrim(TransForm( nAdiFre , '@E 999999999.99')), ',','.' )})
			ElseIf !Empty(nTxAdBan)
				AAdd (aFields,{'viagem.parcela1.valor', StrTran( AllTrim(TransForm( nTxAdBan , '@E 999999999.99')), ',','.' )})
			EndIf

			AAdd (aFields,{'viagem.parcela1.subtipo', '1'}) //1=Adiantamento
			AAdd (aFields,{'viagem.parcela1.status.id', '1'})//Pendente
			AAdd (aFields,{'viagem.parcela1.data', SubStr(DtoS(dDataBase),7,2) + '/' + SubStr(DtoS(dDataBase),5,2) + '/' + SubStr(DtoS(dDataBase),1,4)})
			AAdd (aFields,{'viagem.parcela1.favorecido.tipo.id', IIf(nQtdFav > 1,'2','1')})//Se existir favorecido manda a parcela para o subcontratante.
			AAdd (aFields,{'viagem.parcela1.numero.cliente', cParAdi})//Adiantamento
			//-- Quando tem taxa de banco, divide adiantamento da taxa de banco
			If lCIOTPerio .And. !Empty(nTxAdBan) .And. !Empty(nAdiFre)
				AAdd (aFields,{'viagem.parcela2.efetivacao.tipo', '2'})//Efetivacao automatica
				AAdd (aFields,{'viagem.parcela2.valor', StrTran( AllTrim(TransForm( nTxAdBan , '@E 999999999.99')), ',','.' )})
				AAdd (aFields,{'viagem.parcela2.subtipo', '1'}) //1=Adiantamento
				AAdd (aFields,{'viagem.parcela2.status.id', '1'})//Pendente
				AAdd (aFields,{'viagem.parcela2.data', SubStr(DtoS(dDataBase),7,2) + '/' + SubStr(DtoS(dDataBase),5,2) + '/' + SubStr(DtoS(dDataBase),1,4)})
				AAdd (aFields,{'viagem.parcela2.favorecido.tipo.id', IIf(nQtdFav > 1,'2','1')})//Se existir favorecido manda a parcela para o subcontratante.
				AAdd (aFields,{'viagem.parcela2.numero.cliente', '1'})//Adiantamento
			EndIf			
			nAdiFre := PamAdiFre(cFilOri, cViagem, DTR->DTR_CODVEI, .F. )
			If nAdiFre > 0 //Existe Adiantamento de Frete
				AAdd (aFields,{'viagem.frete.valor.bruto', StrTran( AllTrim(TransForm( nAdiFre , '@E 999999999.99')), ',','.' )})
			Else //Informar o Valor de R$ 1.00
				AAdd (aFields,{'viagem.frete.valor.bruto', '1.00'})
			EndIf
			
			If !DUP->(FieldPos('DUP_QTDSAQ')>0)
				AAdd (aFields,{'viagem.frete.item.qtde', '0'})
			Else
				If !Empty(cCodBan)
					nQtdTaf := DUP->DUP_QTDSAQ + DUP->DUP_QTDTRA
					aTaxBan := PamTaxBan(cCodBan, DUP->DUP_QTDSAQ, DUP->DUP_QTDTRA)	
					If !Empty(aTaxBan)
						AAdd (aFields,{'viagem.frete.item.qtde', AllTrim(Str(Len(aTaxBan)))})
						For nCount := 1 to Len(aTaxBan)
							//aTaxBan[1] DJB_CODBAN
							//aTaxBan[2] DJB_TARIFA
							//aTaxBan[3] DJB_CODTAF
							//aTaxBan[4] VALOR
							//aTaxBan[5] QTDTARIFA
							AAdd (aFields,{'viagem.frete.item'+cValToChar(nCount)+'.tipo', aTaxBan[nCount][3]  })
							AAdd (aFields,{'viagem.frete.item'+cValToChar(nCount)+'.tarifa.quantidade', AllTrim(Str(aTaxBan[nCount][5])) })
							AAdd (aFields,{'viagem.frete.item'+cValToChar(nCount)+'.valor', StrTran( AllTrim(TransForm(aTaxBan[nCount][4], '@E 999999999.99')), ',','.' )})
						Next nCount
					EndIf
				Else
					AAdd (aFields,{'viagem.frete.item.qtde', '0'})
				EndIf
			EndIf
			
			If DTQ->(FieldPos("DTQ_IDCLI")) > 0 .And. !Empty(DTQ->DTQ_IDCLI)
				cIdCli := AllTrim(DTQ->DTQ_IDCLI) 
			EndIf
			
			lRet := PamInsCont(aFields, @aRet, cIdCli) //Chamada da Função
			
			If lRet .And. nValPdg > 0 .And. lCIOTPerio
				//-- Para CIOT por período, o pedágio será gerado em viagem à parte na Pamcard, por limitações do sistema deles.
				lRet := PamIncViag(cFilOri, cViagem, aRetCNPJ, .T.)
			EndIf
		EndIf
		If lRet        		
			DTR->(dbGoTo(nRecDTR))
			RecLock('DTR',.F.)			
			DTR->DTR_CIOT   := aRet[1]  //Retorno do sistema Pamcard com o nr do CIOT - viagem.antt.ciot.numero		
			MsUnLock()
		
			DTQ->(dbGoTo(nRecDTQ))
			RecLock('DTQ',.F.)
			DTQ->DTQ_IDOPE  := aRet[2]  //Retorno do Sistema Pamcard  - viagem.id
			If DTQ->(FieldPos("DTQ_IDCLI")) > 0
				DTQ->DTQ_IDCLI := aRet[3]  //Retorno do Sistema Pamcard  - viagem.id.cliente
			EndIf
			MsUnLock()
			
			If AliasInDic("DJL")
				RecLock("DJL",.T.)
				DJL_FILIAL := xFilial("DJL")
				DJL_CIOT   := DTR->DTR_CIOT
				DJL_CODVEI := DTR->DTR_CODVEI
				DJL_DATINI := dDataBase
				DJL_DATFIM := DTR->DTR_DTFMCI
				DJL_DATFEC := CtoD('')
				DJL_STATUS := '1'
				DJL->(MsUnLock())
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aAreaDTR)
RestArea(aAreaDUP)
RestArea(aAreaDA3)
RestArea(aAreaSA2)
RestArea(aAreaDTQ)
RestArea(aAreaDA4)
RestArea(aAreaDDQ)
RestArea(aAreaDEL)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamLibPaAd ³ Autor:³ Gilson da Silva        ³ Data:³08/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Libera Parcela do adiantamento do contrato no sistema Pamcard.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ExpC1 = Filial Origem da Viagem                               ³±±
±±³           ³ExpC2 = Numero da Viagem                                      ³±±
±±³           ³ExpA1 = Dados da Transportadora                               ³±±
±±³           ³ExpN1 = Valor do Adiantamento                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamLibPaAd(ExpC1, ExpC2, ExpA1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ Apto Operação de Saida da viagem Frota Terceiro/Agregado.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamLibPaAd(cFilOri, cViagem, aRetCNPJ, nAdiFre)

Local cParAdi      := '1'
Local lRet         := .T.
Local aFields      := {}
Local aAreaDTR     := DTR->(GetArea())
Local aArea        := GetArea()
Local lCIOTPerio := .F.
Local cParc        := '1'

//Posiciona na tabela de Complementos da viagem.
DTR->(DbSetOrder(1))
DTR->(DbSeek(xFilial('DTR') + cFilOri + cViagem))

lCIOTPerio := DTR->(FieldPos("DTR_TPCIOT")) > 0 .And. DTR->DTR_TPCIOT == "2"

//-- Quando utiliza CIOT por período, o id da parcela conterá o nro da viagem pois não pode ser duplicado na pamcard
If lCIOTPerio
	cParAdi := PamIdAdto()
EndIf

aFields := {}
AAdd (aFields,{'viagem.id', AllTrim(DTQ->DTQ_IDOPE) })
AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1] } )
AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3] } )

//Consulta parcela e somente libera se estiver com o status 1=pendente ou 3=bloqueada.  
//Chama a rotina que consulta a parcela da viagem
nRetParc := PamConParc(cFilOri, cViagem, aRetCNPJ, cParAdi )

If nRetParc == 1 .Or. nRetParc == 3   //Parcela pendente ou bloqueada.
	If cParAdi != '1'
		nRetParc := PamConParc(cFilOri, cViagem, aRetCNPJ, '1' )
		
		If nRetParc == 1 .Or. nRetParc == 3   //Parcela pendente ou bloqueada.
			AAdd (aFields,{'viagem.parcela.qtde', '2' })
			
			AAdd (aFields,{'viagem.parcela'+cParc+'.numero.cliente', '1' } )
			AAdd (aFields,{'viagem.parcela'+cParc+'.status.id', '2' } )
			cParc := Soma1(cParc)
		Else
			AAdd (aFields,{'viagem.parcela.qtde', '1' })
		EndIf
	Else
		AAdd (aFields,{'viagem.parcela.qtde', '1' })
	EndIf
	AAdd (aFields,{'viagem.parcela'+cParc+'.numero.cliente', cParAdi } )
	AAdd (aFields,{'viagem.parcela'+cParc+'.status.id', '2' } )
	AAdd (aFields,{'viagem.antt.ciot.numero', AllTrim(DTR->DTR_CIOT)} )
	

	lRet := PamAltStPa(aFields) //Chamada da Função
EndIf
	
RestArea(aAreaDTR)
RestArea(aArea)

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamLibPaCt ³ Autor:³ Gilson da Silva        ³ Data:³17/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Inclui/Altera/libera valor da Parcela Saldo a Pagar e Impostos³±±
±±³			  ³no sistema Pamcard. 											           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ExpC1 = Filial Origem da Viagem                               ³±±
±±³           ³ExpC2 = Numero da Viagem                                      ³±±
±±³           ³ExpA1 = Dados da Transportadora                               ³±±
±±³           ³ExpC3 = Numero do Contrato                                    ³±±
±±³           ³ExpD1 = Data do Vencimento da Parcela			                 ³±±
±±³           ³ExpN1 = Valor da parcela a ser gerada na PAMCARD	           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamLibPaCt(ExpC1, ExpC2, ExpA1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ Apto Operação de Saida da viagem Frota Terceiro/Agregado,    ³±±
±±³		     ³ quando gerar o contrato de carreteiro apos apontar a saida   ³±±
±±³		     ³ da viagem, Na Liberação do Contrato.         			        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamLibPaCt(cFilOri, cViagem, aRetCNPJ, cContrat,dDtPgtSld)

Local lRet       := .T.
Local aFields    := {}
Local nValFre	 := 0
Local nVlrBru    := 0
Local nAdiFre    := 0
Local nIRRF      := 0
Local nSEST      := 0
Local nINSS      := 0
Local nISS       := 0
Local nPIS       := 0
Local nCOFINS    := 0
Local nCSLL      := 0

Local nAdiFrePar := 0
Local nIRRFPar   := 0
Local nSESTPar   := 0
Local nINSSPar   := 0
Local nISSPar    := 0
Local nPISPar    := 0
Local nCOFINSPar := 0
Local nCSLLPar   := 0
Local nVLRDEB    := 0
Local nQtdImp    := 0
Local nRetParc   := 0

Local cDesIRRF   := GetMV('MV_PAMIRRF',,'1')
Local cDesINSS   := GetMV('MV_PAMINSS',,'2')
Local cDesSEST   := GetMV('MV_PAMSEST',,'3')
Local cDesDeb    := GetMV('MV_PAMDEB',,'41')
Local cDesISS    := GetMV('MV_PAMISS',,'61')
Local cDesPIS    := GetMV('MV_PAMPIS',,'62')
Local cDesCOFINS := GetMV('MV_PAMCOFI',,'63')
Local cDesCSLL   := GetMV('MV_PAMCSLL',,'241')

Local aAreaDTR   := DTR->(GetArea())
Local aAreaSA2   := SA2->(GetArea())
Local aArea      := GetArea()

Local cPrefixo      := TMA250GerPrf(cFilAnt)
Local cQuery 	    := ''
Local aAreaDTY      := DTY->(GetArea())
Local aAreaSE2      := SE2->(GetArea())   
Local cAliasDTY     := ''
Local cTipCTC       := Padr( GetMV("MV_TPTCTC"), Len( SE2->E2_TIPO ) )    // Tipo Contrato de Carreteiro
Local cParAdi	    := '1'
Local cParCTC	    := ''
Local nRecDTY       := DTY->(Recno())
Local nParCTC	    := 1
Local cStatus       := '2' //--1=Pendente;2=Liberada
Local cNumCli	    := '1'                                   
Local cSubTipo	    := Iif(DTY->DTY_TIPCTC <> '5','3','2')
Local cParDTY		:= '1'
Local cFavId		:= ''//1=Proprietario;2=SubContrante
Local aCodFav		:= {}
Local lExistFav	    := .F.
Local nCount		:= 0
Local cCodBan		:= ""
Local ntxAdBan	    := 0
Local aTaxBan		:= 0
Local lCIOTPerio  := .F.
Local nSumParcel    := 0
Local lPessoaJur    := .F.
Local aFields2      := {}
Local lExcPar1      := .F.

Default cContrat    := ''
Default dDtPgtSld   := dDataBase

//Posiciona na tabela de Complementos da viagem.
DTR->(DbSetOrder(1))
DTR->(DbSeek(xFilial('DTR') + cFilOri + cViagem))   
nAdiFre := PamAdiFre(cFilOri, cViagem, DTR->DTR_CODVEI, .T.)

lCIOTPerio := DTR->(FieldPos("DTR_TPCIOT")) > 0 .And. DTR->DTR_TPCIOT == "2"

//-- Quando utiliza CIOT por período, o id da parcela conterá o nro da viagem pois não pode ser duplicado na pamcard
If lCIOTPerio
	cParAdi := PamIdAdto()
EndIf

//Posiciona na tabela de Fornecedores
SA2->(dbSetOrder(1))
If SA2->(DbSeek(xFilial("SA2")+DTR->DTR_CODFOR+DTR->DTR_LOJFOR))
	
	// Verifica se é pessoa Juridica
	If (SA2->A2_TPRNTRC == '2' .And. SA2->A2_TIPO == 'J' .AND. SA2->A2_EQPTAC == '2' )
		lPessoaJur := .T.
	EndIf
	
EndIf

If Substr(FunName(),1,7) == "TMSA251"
	//--Obtem o 1.o Vencimento do titulo para passar essa informação ao sistema Pamcard como data para efetivacao do pagamento
	aVenctos := Condicao( DTY->DTY_VALFRE, SA2->A2_COND,, dDataBase )
	If Len(aVenctos) > 0
		dDtPgtSld := aVenctos[1,1]
	EndIf	
EndIf

nVlrBruPar := DTY->DTY_VALFRE
nIRRFPar   := DTY->DTY_IRRF
nSESTPar   := DTY->DTY_SEST
nINSSPar   := DTY->DTY_INSS
nISSPar    := DTY->DTY_ISS
nPISPar    := DTY->DTY_PIS
nCOFINSPar := DTY->DTY_COFINS
nCSLLpar   := DTY->DTY_CSLL      
nAdiFrePar := DTY->DTY_ADIFRE  

//Pegar os valores de frete, de todos os contratos da viagem. No PAMCARD todos farão parte do mesmo contrato.
cAliasDTY := GetNextAlias()
cQuery := " SELECT SUM(DTY_VALFRE) DTY_VALFRE, SUM(DTY_IRRF) DTY_IRRF, SUM(DTY_INSS) DTY_INSS,"
cQuery += "        SUM(DTY_SEST) DTY_SEST, SUM(DTY_ISS) DTY_ISS, SUM(DTY_PIS) DTY_PIS, "
cQuery += "        SUM(DTY_COFINS) DTY_COFINS, SUM(DTY_CSLL) DTY_CSLL, SUM(DTY_ADIFRE) DTY_ADIFRE"
cQuery += "    FROM " + RetSqlName("DTY")
cQuery += "    WHERE DTY_FILIAL = '" + xFilial("DTY")  + "' "
cQuery += "      AND DTY_FILORI = '" + cFilOri         + "'"		
cQuery += "      AND DTY_NUMCTC = '" + cContrat 	   + "'" 	
cQuery += "      AND D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasDTY, .F., .T.)
If (cAliasDTY)->(!Eof())
	nVlrBru	     :=  (cAliasDTY)->DTY_VALFRE
	nIRRF		 :=  (cAliasDTY)->DTY_IRRF
	nSEST		 :=  (cAliasDTY)->DTY_SEST
	nINSS 	     :=  (cAliasDTY)->DTY_INSS
	nISS	   	 :=  (cAliasDTY)->DTY_ISS
	nPIS		 :=  (cAliasDTY)->DTY_PIS
	nCOFINS      :=  (cAliasDTY)->DTY_COFINS
	nCSLL        :=  (cAliasDTY)->DTY_CSLL
	nAdiFre      :=  (cAliasDTY)->DTY_ADIFRE  
EndIf
(cAliasDTY)->( DbCloseArea() )

nVLRDEB := PamDebVge(cFilOri, cViagem, DTR->DTR_CODVEI)
nValFre := (nVlrBru - (nAdiFre + nIRRF + nSEST + nINSS + nISS + nPIS + nCOFINS + nCSLL + nVLRDEB) ) //--Valor da Parcela

If Empty(cTipCTC)
	cTipCTC := Padr( "C"+cFilAnt, Len( SE2->E2_TIPO ) ) // Tipo Contrato de Carreteiro
EndIf

DTQ->(dbSetOrder(2))
DTQ->(dbSeek(xFilial('DTQ')+cFilOri+cViagem))

If !lPessoaJur                        
	cParDTY := StrZero(Len(PamGetParc(cFilOri, cViagem, aRetCNPJ, DTQ->DTQ_IDOPE)) + 1 ,2)
	
	If cParDTY == '01' //--Não encontrou parcela na Pamcard.
		Return .F.
	EndIf
EndIf
aFields := {}
AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
AAdd (aFields,{'viagem.id', AllTrim(DTQ->DTQ_IDOPE)})

If !lPessoaJur     
	AAdd (aFields,{'viagem.antt.ciot.numero', AllTrim(DTR->DTR_CIOT)} )
Else
	AAdd (aFields,{'viagem.id.cliente', AllTrim(DTQ->DTQ_IDCLI)} )
	//viagem.documento.tipo 
	//viagem.documento.numero
	//viagem.cartao.numero
EndIf

//--Usa o E2_IDCNAB quando a parcela for gerada a partir da liberação de contrato
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona o IDCNAB do contrato no SE2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasDTY  := GetNextAlias()
cQuery := " SELECT "
cQuery += "   DTY_NUMCTC, SE2.R_E_C_N_O_ E2_RECNO, E2_IDCNAB, E2_NUM "
cQuery += "   FROM " + RetSqlName("DTY") + " DTY "
cQuery += "   JOIN " + RetSqlName("SE2") + " SE2 "
cQuery += "      ON SE2.E2_FILIAL       = '" + xFilial("SE2") 	+ "'"
cQuery += "     AND SE2.E2_PREFIXO      = '" + cPrefixo 			+ "'"
cQuery += "     AND SE2.E2_NUM          = DTY.DTY_NUMCTC"            
cQuery += "     AND SE2.E2_TIPO         = '" + cTipCTC			+ "'"
cQuery += "     AND SE2.E2_FORNECE      = DTY.DTY_CODFOR"
cQuery += "     AND SE2.E2_LOJA         = DTY.DTY_LOJFOR"
cQuery += "   WHERE DTY.DTY_FILIAL = '" + xFilial("DTY") 		+ "'"
cQuery += "     AND DTY.DTY_FILORI = '" + cFilOri 		 			+ "'"		
cQuery += "     AND DTY.DTY_NUMCTC = '" + cContrat 		 		+ "'" 	
cQuery += "     AND DTY.D_E_L_E_T_ = ' ' "
cQuery += "     AND SE2.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY DTY.DTY_NUMCTC"		
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasDTY, .F., .T.)
cNumCli := (cAliasDTY)->(E2_IDCNAB)
(cAliasDTY)->( dbCloseArea() )



aCodFav := T250BscFav(DTR->DTR_CODVEI,DA3->DA3_CODFOR,DA3->DA3_LOJFOR)	// retorna o codigo do Favorecido 
If !Empty(aCodFav)
	lExistFav := .T.
EndIf	        
 

If lPessoaJur                              
	aParCTC := PamGtParVg(cFilOri, cViagem, aRetCNPJ, DTQ->DTQ_IDOPE, 2)                                                                       
	AAdd (aFields,{'viagem.parcela.qtde', "1"})
Else
	//--Traz parcelas não excluídas na PAMCARD
	aParCTC := PamGetParc(cFilOri, cViagem, aRetCNPJ, DTQ->DTQ_IDOPE, 2)
	
	AAdd (aFields,{'viagem.parcela.qtde', AllTrim(Str(Len(aParCTC)+1))})
EndIf

If DUP->(FieldPos('DUP_FORADT') > 1)
	DUP->(DbSetOrder(1))
	If DUP->(DbSeek(xFilial('DUP')+cFilOri + cViagem))
		lOk := .T.
		If DUP->( FieldPos('DUP_CONDUT') ) > 0
			While DUP->(!EOF()) .And. xFilial('DUP')+DTR->DTR_FILORI+DTR->DTR_VIAGEM ==;
				DUP->DUP_FILIAL+DUP->DUP_FILORI+DUP->DUP_VIAGEM
				If DUP->DUP_CONDUT == '1'
					lOk := .T.
					Exit
				EndIf
				DUP->(DbSkip())
			EndDo
		EndIf
	EndIf		
	//Se o Tipo de Pagamento do Saldo for Cartão o ID enviado sera do proprietario do veiculo .1.
	If DUP->DUP_FORPAG == '1' .Or. !lExistFav
		cFavId := '1'
	Else //Se o Tipo do Pagamento do For Conta, verifica se Favorecido
		cFavId := '2'	//Se existir manda o subcontratado (favorecido)
	EndIf	
Else
	cFavId := '1' //Contratado	
EndIf    
                                                               
If DUP->(FieldPos('DUP_QTDSAQ')>0)
	cCodBan	:= PamCodBan(DUP->DUP_CODMOT, AllTrim(DUP->DUP_IDOPE))
	nTxAdBan	:= PamTaxTot(cCodBan, DUP->DUP_QTDSAQ, DUP->DUP_QTDTRA)
EndIf

If Substr(FunName(),1,6) == "TMSA25" .And. nAdifre == 0
	//Quando nao existe adiantameto no TMS, consulta a parcela de adiantamento no sistema Pamcard, pois no sistema Pamcard sempre existirá uma parcela de adiantamento e se gerar um contrato no TMS e exclui-lo, exclui a parcela de adiantamento no sistema Pamcard.
	nRetParc := PamConParc(cFilOri, cViagem, aRetCNPJ, cParAdi ) //Chama a rotina que consulta a parcela da viagem de Adiantamento			
		
	If nRetParc == 1 .Or. nRetParc == 2 //Existe a parcela de adiantamento e esta com o status pendente ou liberada.
					
		If lPessoaJur
			cParCTC := "1"	
			aFields2 := Aclone(aFields)	   
			AAdd (aFields2,{'viagem.parcela'+cParCTC+'.status.id', '4' }) // Excluida
			AAdd (aFields2,{'viagem.parcela'+cParCTC+'.numero.cliente', '1' })
			lExcPar1 := .T.
			
			cParCTC := "1"
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.tipo', cSubTipo}) //2=Intermediaria;3=Saldo Final
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.data',SubStr(DtoS(dDtPgtSld),7,2) + '/' + SubStr(DtoS(dDtPgtSld),5,2) + '/' + SubStr(DtoS(dDtPgtSld),1,4) })
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.valor', StrTran( AllTrim(TransForm( nValFre, '@E 999999999.99')), ',','.' )})
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.status.id', cStatus })//Liberada
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.efetivacao.tipo', '2'})//Efetivacao automatica
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.numero.cliente', cNumCli})//Saldo Final
		Else
			For nParCTC := 1 To Len(aParCTC)            
				cParCTC := AllTrim(Str(nParCTC))
				//Se na geracao do contrato de carreteiro nao existir adiantamento de Frete, zera o valor da primeira parcela que foi informado o valor de 1.00 no fechamento da viagem.
			   If AllTrim(aParCTC[nParCTC,1]) == '1'			   
					AAdd (aFields,{'viagem.parcela'+cParCTC+'.valor', IIF(nTxAdBan > 0, StrTran( AllTrim(TransForm( nTxAdBan, '@E 999999999.99')), ',','.' ), '0.00') })
					AAdd (aFields,{'viagem.parcela'+cParCTC+'.numero.cliente', '1' })
					nSumParcel += nTxAdBan
				Else
					cParCTC := AllTrim(Str(nParCTC))
					AAdd (aFields,{'viagem.parcela'+cParCTC+'.valor', StrTran( AllTrim(TransForm( aParCTC[nParCTC,2], '@E 999999999.99')), ',','.' )})
					AAdd (aFields,{'viagem.parcela'+cParCTC+'.numero.cliente', AllTrim(aParCTC[nParCTC,1]) })
					nSumParcel += aParCTC[nParCTC,2]
				EndIf	
			Next
			cParCTC := AllTrim(Str(nParCTC))
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.efetivacao.tipo', '2'})//Efetivacao automatica
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.valor', StrTran( AllTrim(TransForm( nValFre, '@E 999999999.99')), ',','.' )})
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.subtipo', cSubTipo}) //2=Intermediaria;3=Saldo Final
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.status.id', cStatus })//Liberada
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.data',SubStr(DtoS(dDtPgtSld),7,2) + '/' + SubStr(DtoS(dDtPgtSld),5,2) + '/' + SubStr(DtoS(dDtPgtSld),1,4) })
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.favorecido.tipo.id', cFavId})//SubContrante ou Contratado
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.numero.cliente', cNumCli})//Saldo Final		
			nSumParcel += nValFre
		EndIf
				
	Else
		
		If lPessoaJur
			cParCTC :=  "1"//AllTrim(Str(Len(aParCTC)+1))	
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.tipo', cSubTipo}) //2=Intermediaria;3=Saldo Final
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.data',SubStr(DtoS(dDtPgtSld),7,2) + '/' + SubStr(DtoS(dDtPgtSld),5,2) + '/' + SubStr(DtoS(dDtPgtSld),1,4) })
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.valor', StrTran( AllTrim(TransForm( nValFre, '@E 999999999.99')), ',','.' )})
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.status.id', cStatus })//Liberada
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.efetivacao.tipo', '2'})//Efetivacao automatica
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.numero.cliente', cNumCli})//Saldo Final
		Else
			For nParCTC := 1 To Len(aParCTC)                                                                       		
				cParCTC := AllTrim(Str(nParCTC))		
				If AllTrim(aParCTC[nParCTC,1]) == '1'			   
					AAdd (aFields,{'viagem.parcela'+cParCTC+'.valor', IIF(nTxAdBan > 0, StrTran( AllTrim(TransForm( nTxAdBan, '@E 999999999.99')), ',','.' ), '0.00') })
					AAdd (aFields,{'viagem.parcela'+cParCTC+'.numero.cliente', '1'})
					nSumParcel += nTxAdBan
				Else			                                                                
					AAdd (aFields,{'viagem.parcela'+cParCTC+'.valor', StrTran( AllTrim(TransForm( aParCTC[nParCTC,2], '@E 999999999.99')), ',','.' )})
					AAdd (aFields,{'viagem.parcela'+cParCTC+'.numero.cliente', AllTrim(aParCTC[nParCTC,1]) })
					nSumParcel += aParCTC[nParCTC,2]
				EndIf	
			Next 
			cParCTC := AllTrim(Str(nParCTC))
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.efetivacao.tipo', '2'})//Efetivacao automatica
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.valor', StrTran( AllTrim(TransForm( nValFre, '@E 999999999.99')), ',','.' )})
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.subtipo', cSubTipo}) //2=Intermediaria;3=Saldo Final
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.status.id', cStatus })//Liberada
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.data',SubStr(DtoS(dDtPgtSld),7,2) + '/' + SubStr(DtoS(dDtPgtSld),5,2) + '/' + SubStr(DtoS(dDtPgtSld),1,4) })
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.favorecido.tipo.id', cFavId})//Contratado
			AAdd (aFields,{'viagem.parcela'+cParCTC+'.numero.cliente', cNumCli})//Saldo Final		
			nSumParcel += nValFre
		EndIf
		
	EndIf
Else
                                        
	If lPessoaJur
		cParCTC := "1"// AllTrim(Str(Len(aParCTC)+1))
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.tipo', cSubTipo}) //2=Intermediaria;3=Saldo Final
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.data',SubStr(DtoS(dDtPgtSld),7,2) + '/' + SubStr(DtoS(dDtPgtSld),5,2) + '/' + SubStr(DtoS(dDtPgtSld),1,4) })
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.valor', StrTran( AllTrim(TransForm( nValFre, '@E 999999999.99')), ',','.' )})
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.status.id', cStatus })//Liberada
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.efetivacao.tipo', '2'})//Efetivacao automatica
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.numero.cliente', cNumCli})//Saldo Final
	Else
		
		 If Substr(FunName(),1,6) == "TMSA25"  
			For nParCTC := 1 To Len(aParCTC)
				cParCTC := AllTrim(Str(nParCTC))		                                                                
				AAdd (aFields,{'viagem.parcela'+cParCTC+'.valor', StrTran( AllTrim(TransForm( aParCTC[nParCTC,2], '@E 999999999.99')), ',','.' )})
				AAdd (aFields,{'viagem.parcela'+cParCTC+'.numero.cliente', AllTrim(aParCTC[nParCTC,1]) })//Parcela do Saldo a Pagar
				nSumParcel += aParCTC[nParCTC,2]
			Next
		EndIf	
		
		cParCTC := AllTrim(Str(nParCTC))
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.efetivacao.tipo', '2'})//Efetivacao automatica
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.valor', StrTran( AllTrim(TransForm( nValFre, '@E 999999999.99')), ',','.' )})
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.subtipo', cSubTipo}) //2=Intermediaria;3=Saldo Final
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.status.id', cStatus })//1=Pendente;2=Liberada
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.data',SubStr(DtoS(dDtPgtSld),7,2) + '/' + SubStr(DtoS(dDtPgtSld),5,2) + '/' + SubStr(DtoS(dDtPgtSld),1,4) })
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.favorecido.tipo.id', cFavId})//Contratado
		AAdd (aFields,{'viagem.parcela'+cParCTC+'.numero.cliente', cNumCli})//Saldo Final		
		nSumParcel += nValFre
	EndIf
	
EndIf

If lPessoaJur 
	lRet := PamInsParc(aFields) //Chamada da Função para Incluir novas parcelas do contrato , metodo InsertParcel.
	
	// Exclui a Primeira Parcela
	If lExcPar1 .AND. lRet
		lRet := PamAltStPa(aFields2)
	EndIf
Else
	//-- IMPORTANTE: qdo CIOT por período o valor bruto é o do CIOT e não do contrato que está liberando a parcela (DTY)
	AAdd (aFields,{'viagem.frete.valor.bruto', StrTran( AllTrim(TransForm( Max(nVlrBru,nSumParcel), '@E 999999999.99')), ',','.' )})
		
	If nIRRF > 0
		nQtdImp ++
	EndIf
	
	If nSEST > 0
		nQtdImp ++
	EndIf
	
	If nINSS > 0
		nQtdImp ++
	EndIf
	
	If nISS > 0
		nQtdImp ++
	EndIf
	
	If nPIS > 0
		nQtdImp ++
	EndIf
	
	If nCOFINS > 0
		nQtdImp ++
	EndIf
	
	If nCSLL > 0
		nQtdImp ++
	EndIf
	
	If nVLRDEB > 0
		nQtdImp ++
	EndIf
	
	If !Empty(cCodBan)
	
		nQtdTaf := DUP->DUP_QTDSAQ + DUP->DUP_QTDTRA
		aTaxBan := PamTaxBan(cCodBan, DUP->DUP_QTDSAQ, DUP->DUP_QTDTRA)	
		If !Empty(aTaxBan)
			AAdd (aFields,{'viagem.frete.item.qtde', AllTrim(Str(Len(aTaxBan)+ nQtdImp))})
			For nCount := 1 to Len(aTaxBan)
				//aTaxBan[1] DJB_CODBAN
				//aTaxBan[2] DJB_TARIFA
				//aTaxBan[3] DJB_CODTAF
				//aTaxBan[4] VALOR
				//aTaxBan[5] QTDTARIFA
				AAdd (aFields,{'viagem.frete.item'+cValToChar(nCount)+'.tipo', aTaxBan[nCount][3]  })
				AAdd (aFields,{'viagem.frete.item'+cValToChar(nCount)+'.tarifa.quantidade', AllTrim(Str(aTaxBan[nCount][5])) })
				AAdd (aFields,{'viagem.frete.item'+cValToChar(nCount)+'.valor', StrTran( AllTrim(TransForm(aTaxBan[nCount][4], '@E 999999999.99')), ',','.' )})
			Next nCount
		EndIf
	
	Else
		AAdd (aFields,{'viagem.frete.item.qtde', cValToChar(nQtdImp)})//Qtde de Impostos
	EndIf
	

	If !Empty(aTaxBan)
		nQtdImp := Len(aTaxBan)
	Else
		nQtdImp := 0
	EndIf
	
	If nIRRF > 0
		nQtdImp ++
		PamTagImp(cDesIRRF, @aFields, nQtdImp, nIRRF)
	EndIf
	
	If nINSS > 0
		nQtdImp ++
		PamTagImp(cDesINSS, @aFields, nQtdImp, nINSS)
	EndIf
	
	If nSEST > 0
		nQtdImp ++
		PamTagImp(cDesSEST, @aFields, nQtdImp, nSEST)
	EndIf
	
	If nVLRDEB > 0
		nQtdImp ++
		PamTagImp(cDesDeb, @aFields, nQtdImp, nVLRDEB)
	EndIf
	
	If nISS > 0
		nQtdImp ++
		PamTagImp(cDesISS, @aFields, nQtdImp, nISS)
	EndIf
	
	If nPIS > 0
		nQtdImp ++                                	
		PamTagImp(cDesPIS, @aFields, nQtdImp, nPIS)
	EndIf                                        	
	
	If nCOFINS > 0
		nQtdImp ++
		PamTagImp(cDesCOFINS, @aFields, nQtdImp, nCOFINS)
	EndIf
	
	If nCSLL > 0
		nQtdImp ++
		PamTagImp(cDesCSLL, @aFields, nQtdImp, nCSLL)
	EndIf
	
	If nVLRDEB > 0
		nQtdImp ++
		PamTagImp(cDesDeb, @aFields, nQtdImp, nCSLL)
	EndIf
	
	lRet := PamVlrParc(aFields) //Chamada da Função para Alterar o valor das parcelas do contrato de frete, metodo UpdateFreightContractValues.
EndIf 

If lRet .And. lDTYParCTC
	cQuery := " UPDATE " + RetSqlName("DTY") + " SET DTY_PARCTC = '"+cParDTY+"'"
	cQuery += " WHERE DTY_FILIAL = '" + xFilial("DTY")  + "' "
	cQuery += "   AND DTY_FILORI = '" + cFilOri         + "'"		
	cQuery += "   AND DTY_NUMCTC = '" + cContrat 	    + "'" 	
	cQuery += "   AND D_E_L_E_T_ = ' ' "
	lRet := TCSqlExec( cQuery ) == 0
EndIf	

RestArea(aAreaDTR)  
RestArea(aAreaSA2)
RestArea(aAreaDTY)
RestArea(aAreaSE2)
RestArea(aArea)

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamEstPaCt ³ Autor:³ Gilson da Silva        ³ Data:³17/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Altera Status  da Parcela de Adto do contrato no Pamcard      ³±±
±±³			  ³de Liberada para Bloqueada. Ou Exclui a parcela de Pagto.Saldo³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ExpC1 = Filial Origem da Viagem                               ³±±
±±³           ³ExpC2 = Numero da Viagem                                      ³±±
±±³           ³ExpA1 = Dados da Transportadora                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamEstPaCt(ExpC1, ExpC2, ExpA1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³Estorno da operacao de saida viagem,frota terceiro e agregado.³±±
±±³		      ³Exclusao do contrato de frete.							   	     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamEstPaCt(cFilOri, cViagem, aRetCNPJ, cNumCtc)
Local lRet       := .T.
Local aFields    := {}
Local nAdiFre    := 0
Local aAreaDTR   := DTR->(GetArea())
Local aAreaDTY   := DTY->(GetArea())
Local aAreaDTQ   := DTQ->(GetArea())
Local aArea      := GetArea()
Local nRet       := 0                             
Local cParAdi	  := '1'                                                 
Local aParCTC	  := {}
Local cParCTC 	  := '0'
Local nParCTC	  := 1                   

//Somatoria dos valores do contrato original e complementar
Local nVlrBru    := 0
Local nIRRF      := 0
Local nSEST      := 0
Local nINSS      := 0
Local nISS       := 0
Local nPIS       := 0
Local nCOFINS    := 0
Local nCSLL      := 0  
Local nVLRDEB	  := 0
Local nQtdImp	  := 0 

Local cDesIRRF   := GetMV('MV_PAMIRRF',,'1')
Local cDesINSS   := GetMV('MV_PAMINSS',,'2')
Local cDesSEST   := GetMV('MV_PAMSEST',,'3')
Local cDesDeb    := GetMV('MV_PAMDEB',,'41')
Local cDesISS    := GetMV('MV_PAMISS',,'61')
Local cDesPIS    := GetMV('MV_PAMPIS',,'62')
Local cDesCOFINS := GetMV('MV_PAMCOFI',,'63')
Local cDesCSLL   := GetMV('MV_PAMCSLL',,'241')

Local lIncParAdi   := .F.
Local lAtuVlr	   := .F. //Atualiza o Valor da Parcela. Usado para exclusão da parcela
Local lCIOTPerio := .F. 

Default cNumCTc := ''

//Posiciona na tabela de viagem.
DTQ->(DbSetOrder(2))
DTQ->(DbSeek(xFilial('DTQ') + cFilOri + cViagem))

//Posiciona na tabela de Complementos da viagem.
DTR->(DbSetOrder(1))
DTR->(DbSeek(xFilial('DTR') + cFilOri + cViagem))

lCIOTPerio := DTR->(FieldPos("DTR_TPCIOT")) > 0 .And. DTR->DTR_TPCIOT == "2"

//-- Quando utiliza CIOT por período, o id da parcela conterá o nro da viagem pois não pode ser duplicado na pamcard
If lCIOTPerio
	cParAdi := PamIdAdto()
EndIf

//Pegar os valores de frete, adiantamento e impostos do contrato original.
cAliasDTY := GetNextAlias()
cQuery := " SELECT SUM(DTY_VALFRE) DTY_VALFRE, SUM(DTY_IRRF) DTY_IRRF, SUM(DTY_INSS) DTY_INSS, SUM(DTY_SEST) DTY_SEST, SUM(DTY_ISS) DTY_ISS, " 
cQuery += " 	SUM(DTY_PIS) DTY_PIS, SUM(DTY_COFINS) DTY_COFINS, SUM(DTY_CSLL) DTY_CSLL "
cQuery += "    FROM " + RetSqlName("DTY")
cQuery += "    WHERE DTY_FILIAL = '" + xFilial("DTY")  + "' "
cQuery += "      AND DTY_FILORI = '" + cFilOri + "' "
cQuery += "      AND DTY_VIAGEM = '" + cViagem + "' "   
cQuery += "      AND (DTY_TIPCTC = '1' OR DTY_NUMCTC <> '" + cNumCtc + "') "    
cQuery += "      AND D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasDTY, .F., .T.)

If (cAliasDTY)->(!Eof())
	nVlrBru   :=  (cAliasDTY)->DTY_VALFRE
	nIRRF     :=  (cAliasDTY)->DTY_IRRF
	nSEST     :=  (cAliasDTY)->DTY_SEST
	nINSS     :=  (cAliasDTY)->DTY_INSS
	nISS      :=  (cAliasDTY)->DTY_ISS
	nPIS      :=  (cAliasDTY)->DTY_PIS
	nCOFINS   :=  (cAliasDTY)->DTY_COFINS
EndIf
(cAliasDTY)->( DbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄp¿
//³Se for estorno de contrato de complemento considera o valor das despesas que não movimentam banco.  ³
//³Quando o estorno é do saldo não deve enviar as despesas, pois a despesa será deletada no Financeiro.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄpÙ
If DTY->DTY_TIPCTC == '5'
	nVLRDEB := PamDebVge(cFilOri, cViagem, DTR->DTR_CODVEI)
EndIf	

//Verifica se tem adiantamento para a viagem                                                                                  
nAdiFre  := PamAdiFre(cFilOri, cViagem,DTR->DTR_CODVEI, .T. )
nVlrBru += nAdiFre                                                                                                            

aFields    := {}					                                                                                            
AAdd (aFields,{'viagem.id', AllTrim(DTQ->DTQ_IDOPE)})
AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )

//Chama a rotina que consulta o status do pedágio e da parcela de adiantamento, nao chamar quando exclusao do contrato no TMS.
If Substr(FunName(),1,6) <> "TMSA25" .And. Substr(FunName(),1,4) <> "FINA"
	If DTR->DTR_VALPDG > 0
		nRet := PamConPdCt(cFilOri, cViagem, aRetCNPJ)
		If nRet == 0 .Or. nRet == 5 .Or. nRet == 8
			If  nRet == 5 .Or. nRet == 8
				Help("",1, "TMSPAM011",,oObjPam:oWSResponseTo:oReturn:oFieldTo[2]:cValue,4,0)//"Valor do pedagio ja carregado no cartão.", "Estorno não permitido."
			EndIf
			Return .F.
		EndIf
	EndIf
	
	If nAdiFre > 0
		nRetParc := PamConParc(cFilOri, cViagem, aRetCNPJ, cParAdi ) //Chama a rotina que consulta a parcela de Adiantamento.
		If nRetParc = 5 //Parcela ja efetivada, nao permitir estornar a operacao de saida da viagem
			Help("",1, "TMSPAM009",, ,3,0)  //"Parcela ja efetivada no sistema"###" Pamcard, estorno da saida ou exclusao"###" do contrato nao sera realizado."
			Return .F.
		EndIf
		
		If nRetParc == 2  //Somente faz o bloqueio da parcela com status de Liberada.
			If cParAdi != '1' .And. (!lCIOTPerio .Or. Len(PamVgsCiot(DTR->DTR_CIOT)) == 1)
				nRetParc := PamConParc(cFilOri, cViagem, aRetCNPJ, '1' ) //Chama a rotina que consulta a parcela de Adiantamento.
				If nRetParc = 5 //Parcela ja efetivada, nao permitir estornar a operacao de saida da viagem
					Help("",1, "TMSPAM009",, ,3,0)  //"Parcela ja efetivada no sistema"###" Pamcard, estorno da saida ou exclusao"###" do contrato nao sera realizado."
					Return .F.
				Else
					AAdd (aFields,{'viagem.parcela.qtde', '2' })
					AAdd (aFields,{'viagem.parcela1.numero.cliente', '1' } )
					AAdd (aFields,{'viagem.parcela1.status.id', '3' })  //Parcela Bloqueada
					AAdd (aFields,{'viagem.parcela2.numero.cliente', cParAdi } )
					AAdd (aFields,{'viagem.parcela2.status.id', '3' })  //Parcela Bloqueada
				EndIf
			Else
				AAdd (aFields,{'viagem.parcela.qtde', '1' })
				AAdd (aFields,{'viagem.parcela1.numero.cliente', cParAdi } )
				AAdd (aFields,{'viagem.parcela1.status.id', '3' })  //Parcela Bloqueada
			EndIf
			
			AAdd (aFields,{'viagem.antt.ciot.numero', AllTrim(DTR->DTR_CIOT)} )
			lRet := PamAltStPa(aFields) //Chamada da Função
		EndIf
	EndIf
EndIf

If lRet .And. (Substr(FunName(),1,6) == "TMSA25" .Or. Substr(FunName(),1,4) == "FINA")  //Entra na rotina quando a chamada for originada do fonte que libera o contrato.
	lAtuVlr := .T.
	//Verifica se existe contrato de carreteiro.
	DTY->(dbSetOrder(1))
	If DTY->(DbSeek(xFilial('DTY')+cNumCtc))//Se existir Contrato de Carreteiro, exclui a parcela de saldo a pagar.
		
		//Chama a rotina que consulta a parcela da viagem Saldo Final
		nRetParc := PamConParc(cFilOri, cViagem, aRetCNPJ, Alltrim(Str(Val(DTY->DTY_PARCTC))) )
		
		If nRetParc = 5 //Parcela ja efetivada, nao permitir estornar a operacao de saida da viagem
			Help("",1, "TMSPAM009",, ,4,0)  //"Parcela ja efetivada no sistema"###" Pamcard, estorno da saida ou exclusao"###" do contrato nao sera realizado."
			Return .F.                                               		
		EndIf                                                                                       
		
		If nRetParc == 2 .Or. nRetParc == 3   //Somente faz a exclusao da parcela com o status de Liberada ou Bloqueada.
			//--Traz todas as parcelas já informadas na PAMCARD inclusive as excluídas! Necessario para confrontar o DTY_PARCTC com as parcelas 
			aParCTC:= PamGetParc(cFilOri, cViagem, aRetCNPJ, DTQ->DTQ_IDOPE, 1)
			For nParCTC := 1 To Len(aParCTC)
				If AllTrim(aParCTC[nParCTC,3]) <> '4'
					cParCTC := Soma1(cParCTC)
					If nParCTC == Val(DTY->DTY_PARCTC) //--Manda a exclusão da parcela estornada 
					//--Se não for a única parcela e o adiantamento e não existir adiantamento. Altera o valor da parcela para 1.00 e o Tipo.
					//--Porque na PAMCARD sempre é necessário existir uma parcela.
						If cParCTC == '1' .And. nAdiFre == 0						
							lIncParAdi := .T.
						EndIf
						AAdd (aFields,{'viagem.parcela'+cParCtc+'.valor', '0.00' })
						AAdd (aFields,{'viagem.parcela'+cParCtc+'.numero.cliente',AllTrim(aParCTC[nParCTC,1]) })//Numero Id do Cliente						
					Else
						AAdd (aFields,{'viagem.parcela'+cParCTC+'.valor', StrTran( AllTrim(TransForm( (aParCTC[nParCTC,2]), '@E 999999999.99')), ',','.' )})
						AAdd (aFields,{'viagem.parcela'+cParCTC+'.numero.cliente', AllTrim(aParCTC[nParCTC,1]) })//Numero Id Cliente
					EndIf	
				EndIf	
			Next	
		EndIf
	EndIf
	aParCTC:= PamGetParc(cFilOri, cViagem, aRetCNPJ, DTQ->DTQ_IDOPE, 2)        
	If lIncParAdi                                                
		//--Traz parcelas não excluídas! Parcelas excluídas não devem ser enviadas na exclusão de outra.
		AAdd (aFields,{'viagem.parcela.qtde', AllTrim(Str(Len(aParCTC)+1))})
		cParCtc := Soma1(cParCtc)
		AAdd (aFields,{'viagem.parcela'+cParCtc+'.valor', '1.00' })
		AAdd (aFields,{'viagem.parcela'+cParCtc+'.numero.cliente',cParAdi})//Numero Id do Cliente
		AAdd (aFields,{'viagem.parcela'+cParCtc+'.subtipo','1'}) //1=Adiantamento
		AAdd (aFields,{'viagem.parcela'+cParCtc+'.status.id', '1'})//Pendente
		AAdd (aFields,{'viagem.parcela'+cParCtc+'.data', SubStr(DtoS(dDataBase),7,2) + '/' + SubStr(DtoS(dDataBase),5,2) + '/' + SubStr(DtoS(dDataBase),1,4)})
		AAdd (aFields,{'viagem.parcela'+cParCtc+'.favorecido.tipo.id', cFavId})//Contratado
		AAdd (aFields,{'viagem.frete.valor.bruto', '1.00'})
	Else                                                                   
		AAdd (aFields,{'viagem.parcela.qtde', AllTrim(Str(Len(aParCTC)))})
		AAdd (aFields,{'viagem.frete.valor.bruto', StrTran( AllTrim(TransForm( nVlrBru, '@E 999999999.99')), ',','.' ) })
	EndIf	

EndIf                                                                                              
If lRet	
	If nIRRF > 0
		nQtdImp ++
	EndIf
	
	If nSEST > 0
		nQtdImp ++
	EndIf
	
	If nINSS > 0
		nQtdImp ++
	EndIf
	
	If nISS > 0
		nQtdImp ++
	EndIf
	
	If nPIS > 0
		nQtdImp ++
	EndIf
	
	If nCOFINS > 0
		nQtdImp ++
	EndIf
	
	If nCSLL > 0
		nQtdImp ++
	EndIf
	
	If nVLRDEB > 0
		nQtdImp ++
	EndIf
	
	AAdd (aFields,{'viagem.frete.item.qtde', cValToChar(nQtdImp)})//Qtde de Impostos/Debitos e Creditos
	
	nQtdImp := 0    
	
	//Serão informado os valores dos impostos do contrato Original, pois o contrato complementar esta sendo excluiido ou estornado a liberacao.
	If nIRRF > 0
		nQtdImp ++
		PamTagImp(cDesIRRF, @aFields, nQtdImp, nIRRF)
	EndIf
	
	If nINSS > 0
		nQtdImp ++
		PamTagImp(cDesINSS, @aFields, nQtdImp, nINSS)
	EndIf
	
	If nSEST > 0
		nQtdImp ++
		PamTagImp(cDesSEST, @aFields, nQtdImp, nSEST)
	EndIf
	
	If nISS > 0
		nQtdImp ++
		PamTagImp(cDesISS, @aFields, nQtdImp, nISS)
	EndIf
	
	If nPIS > 0
		nQtdImp ++
		PamTagImp(cDesPIS, @aFields, nQtdImp, nPIS)
	EndIf
	
	If nCOFINS > 0
		nQtdImp ++
		PamTagImp(cDesCOFINS, @aFields, nQtdImp, nCOFINS)
	EndIf
	
	If nCSLL > 0
		nQtdImp ++
		PamTagImp(cDesCSLL, @aFields, nQtdImp, nCSLL)
	EndIf
	
	If nVLRDEB > 0
		nQtdImp ++
		PamTagImp(cDesDeb, @aFields, nQtdImp, nVLRDEB)
	EndIf
	If lAtuVlr //--So atualiza o valor da parcela caso seja estorno do saldo a pagar ou complemento. 
		lRet := PamVlrParc(aFields) //Chamada da Função para Alterar o valor do saldo a pagar e dos impostos no sistema Pamcard.
	EndIf	
EndIf
RestArea(aAreaDTR)
RestArea(aAreaDTY)
RestArea(aAreaDTQ)
RestArea(aArea)
Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamExcCtr  ³ Autor:³ Gilson da Silva        ³ Data:³17/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Exclui o Contrato de Frete no Sitema Pamcard	    			     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamExcCtr                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ Estorno do Fechamento, viagem terceiro e agregado.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamExcCtr(cFilOri, cViagem, aRetCNPJ)
Local lRet       := .T.
Local aFields    := {}
Local nRet       := 0

//Chama a rotina que consulta o status do pedágio da viagem
nRet := PamConPdVg(cFilOri, cViagem, aRetCNPJ)
If nRet == 0 .Or. nRet == 5 .Or. nRet == 8
	If  nRet == 5 .Or. nRet == 8
		Help("",1, "TMSPAM011",,oObjPam:oWSResponseTo:oReturn:oFieldTo[2]:cValue,4,0)//"Valor do pedagio ja carregado no cartão.", "Estorno não permitido."
	EndIf
	Return .F.
EndIf

AAdd (aFields,{'viagem.id', AllTrim(DTQ->DTQ_IDOPE)})
AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
AAdd (aFields,{'viagem.antt.cancelamento.motivo', STR0010} )  //"Contrato cancelado para corrigir informacoes."
AAdd (aFields,{'viagem.antt.ciot.numero', AllTrim(DTR->DTR_CIOT)} )

lRet := PamCanTrip(aFields) //Chamada da Função

If lRet
	RecLock('DTR',.F.)
	DTR->DTR_CIOT := ' '
	MsUnLock()
EndIf


Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamInsTrip ³ Autor:³ Thiago T Gamito        ³ Data:³17/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Inclui Viagem no Sistema Pamcard		  		    			        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamInsTrip()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ Fechamento da viagem, frota propria.                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamInsTrip(aFields, cIDOpe)
Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet
Local nX
Local aMsgErr  := {}

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'InsertTrip'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		nX := PamRetPos(oObjPam:oWSResponseTo:oReturn:oFieldTo, 'mensagem.codigo')
		If nX > 0 .And. oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue == "0"
			If (nX := PamRetPos(oObjPam:oWSResponseTo:oReturn:oFieldTo, 'viagem.id')) > 0
				cIDOpe := AllTrim(oObjPam:oWSResponseTo:oReturn:oFieldTo[nX]:cValue)
				lRet := .T.
			Else
				aMsgErr := TMSErrOper('02',, '2')
				lRet := .F.
			EndIf
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			lRet := .F.
		EndIf
	Else
		aMsgErr := TMSErrOper('02',, '2')
		lRet := .F.
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamInsCont ³Autor: ³Thiago T Gamito         ³Data: ³17/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Inclui Contrato de Frete no Sistema Pamcard		  		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamInsCont() 			                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamInsCont(aFields, aRet, cIdCli)
Local nCount   := 1
Local nCount2  := 2
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet     := .T.
Local aMsgErr  := {}

Default cIdCli := ""

If Empty(cIdCli)
	cIdCli := PamDtHora()
EndIf

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'InsertFreightContract'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[1]:ckey := 'viagem.id.cliente'
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[1]:cvalue:= cIdCli
	aRet[3] := cIdCli
			
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue:= aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			
			For nCount := 1 To Len(oObjPam:oWSResponseTo:oReturn:oFieldTo) 
				If oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cKey == 'viagem.id' 
					aRet[2] := oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cValue
            ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cKey == 'viagem.antt.ciot.numero' 
            	aRet[1] := oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cValue
				EndIf	
			Next nCount
			lRet := .T.
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			lRet := .F.
		EndIf
	Else
		aMsgErr := TMSErrOper('02',, '2') 
			Help("",1, "TMSPAM003",, STR0011,4,0)//"Verifique se as informacoes no cadastro da operadora estão corretas."
		lRet := .F.
	EndIf
EndIf

Return lRet



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamConStPa ³Autor: ³Thiago T Gamito         ³Data: ³17/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Consulta Status da Parcela no Sistema Pamcard	  		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamConStPa()              		                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamConStPa(aFields)
Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local nRet     := 0
Local lRet     := .T.

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'FindParcelStatus'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo, WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			For nCount := 1 To Len(oObjPam:oWSResponseTo:oReturn:oFieldTo) 
				If oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cKey == 'viagem.parcela.status.id' 
					nRet := Val(oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cValue)
					Exit
				EndIf	
			Next	
		EndIf
	EndIf
EndIf

Return nRet




/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamStPedag ³Autor: ³Gilson da Silva         ³Data: ³09/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Consulta Status do Pedagio no Sistema Pamcard	  		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamStPedag()              		                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamStPedag(aFields)
Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local nRet     := 0
Local lRet     := .T.

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'FindTollStatus'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			nRet := Val(oObjPam:oWSResponseTo:oReturn:oFieldTo[4]:cValue)
		Else
			Help("",1, "TMSPAM003",,oObjPam:oWSResponseTo:oReturn:oFieldTo[2]:cValue,4,0)
		EndIf
	EndIf
EndIf

Return nRet



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamAltStPa ³Autor: ³Thiago T Gamito         ³Data: ³17/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Altera Status da Parcela no Sistema Pamcard	     		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamAltStPa()                   		                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamAltStPa(aFields)
Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet     := .T.
Local aMsgErr  := {}

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'UpdateParcelStatus'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			lRet := .T.
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			lRet := .F.
		EndIf
	Else
		aMsgErr := TMSErrOper('02',, '2')
		lRet := .F.
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamCanTrip ³Autor: ³Thiago T Gamito         ³Data: ³17/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Cancela uma Viagem/Contrato no Sistema Pamcard	    	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³Cancel()				          		                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamCanTrip(aFields)
Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet     := .T.
Local aMsgErr  := {}

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'CancelTrip'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			lRet := .T.
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			lRet := .F.
		EndIf
	Else
		aMsgErr := TMSErrOper('02',, '2')
		lRet := .F.
	EndIf
EndIf          

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PamTagImp  ³ Autor ³ Gilson da Silva      ³ Data ³ 16/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta a Tag dos Tipos de Impostos                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PamTagImp(cTipoImp, aFields, nQtdImp, nValor)
AAdd (aFields,{'viagem.frete.item'+AllTrim(cValToChar(nQtdImp))+'.tipo', AllTrim(cTipoImp ) })
AAdd (aFields,{'viagem.frete.item'+AllTrim(cValToChar(nQtdImp))+'.valor',StrTran( AllTrim(TransForm( nValor, '@E 999999999.99')), ',','.' ) })
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PamVldCarg ³ Autor ³ Gilson da Silva      ³ Data ³ 19/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Se Frota Terceiro ou Agregado e Carga do tipo Lotacao,      ³±±
±±³			 ³valida se tem a informacao do codigo harmonizado da natureza³±±
±±³			 ³do produto na tabela SB1.  								           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PamVldCarg(cFilOri, cViagem)
Local aArea   	  := GetArea()
Local cQuery     := ""
Local cAliasQry  := GetNextAlias()    
Local cNatPadCrg := GetMV('MV_PAMNATC',,'0001') // Natureza Padrão para as cargas.   
Local cNatCarga  := ""     
Local cTpCarga   := DTR->DTR_TIPCRG

If cTpCarga == '2'    
	cNatCarga := cNatPadCrg
Else	
	cQuery += "SELECT B1_TNATREC "
	cQuery += " FROM " + RetSqlName("DUD") + " DUD, "
	cQuery += RetSqlName("DTC") + " DTC, "
	cQuery += RetSqlName("SB1") + " SB1 "
	cQuery += " WHERE "
	cQuery += " DUD.DUD_FILIAL = '" + xFilial("DUD") + "' AND "
	cQuery += " DUD.DUD_FILORI = '" + cFilOri + "' AND "
	cQuery += " DUD.DUD_VIAGEM = '" + cViagem + "' AND "
	cQuery += " DUD.DUD_STATUS = '3' AND "
	cQuery += " DUD.D_E_L_E_T_ = ' ' AND "
	cQuery += " DTC.DTC_FILIAL = '" + xFilial("DTC") + "' AND "
	cQuery += " DTC.DTC_FILDOC = DUD.DUD_FILDOC AND "
	cQuery += " DTC.DTC_DOC    = DUD.DUD_DOC AND "
	cQuery += " DTC.DTC_SERIE  = DUD.DUD_SERIE AND "
	cQuery += " DTC.D_E_L_E_T_ = ' ' AND "
	cQuery += " SB1.B1_FILIAL = '" + xFilial("SB1") + "' AND "
	cQuery += " SB1.B1_COD = DTC.DTC_CODPRO AND "
	cQuery += " SB1.D_E_L_E_T_ = ' '  "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)     
	cNatCarga := (cAliasQry)->B1_TNATREC
	(cAliasQry)->( dbCloseArea() )
	If Empty(cNatCarga)
		cNatCarga := cNatPadCrg
	EndIf
EndIf
RestArea(aArea)

Return cNatCarga



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamVlrParc ³ Autor:³ Thiago Torelli         ³ Data:³19/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Atualiza Valores para os Contrato no Sistema Pamcard			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamVlrParc()											                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamVlrParc(aFields)
Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'UpdateValuesFreightContract'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
		
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			lRet := .T.
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			lRet := .F.
		EndIf
	Else
		lRet := .F.
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PamDtUltCh³ Autor ³ Gilson da Silva     		             ³ Data ³ 03/02/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna a data de chegada da viagem na ultima filial da rota.     		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PamDtUltCh(ExpC1,ExpC2)	                                     		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Filial Origem da Viagem          				                         ³±±
±±³          ³ExpC2 = Viagem                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMS 						                        	         			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PamDtUltCh(cFilOri, cViagem)

Local cQuery 	:= ""
LocAL cAliasQry := ""
Local cAtivChg  := GetMV("MV_ATIVCHG")
Local dDtUltChg

cQuery += "SELECT MAX(DTW_SEQUEN) DTW_SEQUEN "
cQuery += " FROM " + RetSqlName("DTW") + " DTW "
cQuery += " WHERE "
cQuery += " DTW.DTW_FILIAL = '" + xFilial("DTW") + "' AND "
cQuery += " DTW.DTW_FILORI = '" + cFilOri + "' AND "
cQuery += " DTW.DTW_VIAGEM = '" + cViagem + "' AND "
cQuery += " DTW.DTW_ATIVID = '" + cAtivChg +  "' AND "
cQuery += " DTW.D_E_L_E_T_ = ' '"
cAliasQry := GetNextAlias()
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
dDtUltChg := Posicione("DTW",1,xFilial("DTW")+cFilOri+cViagem+(cAliasQry)->DTW_SEQUEN,"DTW_DATPRE")
(cAliasQry)->( dbCloseArea() )

Return (dDtUltChg)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PamAdiFre ³ Autor ³ Gilson da Silva     		             ³ Data ³ 03/02/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna o valor das despesas da viagem de Adiantamento de Frete.   		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PamAdiFre(ExpC1,ExpC2, ExpC3)	                                		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Filial Origem da Viagem          				                         ³±±
±±³          ³ExpC2 = Viagem                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMS 						                        	         			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PamAdiFre(cFilOri, cViagem, cCodVei, lAllBco)

Local cQuery 	:= ""
LocAL cAliasQry := ""
Local nAdiFre   := 0
Local cCodOpe   := '02'  //Codigo da operadora Pamcard no TMS.
Local aAreaDTY  := DTY->(GetArea())
Local aArea     := GetArea()

Default cCodVei   := ''
Default lAllBco := .T.

DEG->(DbSetOrder(1)) //-- DEG_FILIAL+DEG_CODOPE
If DEG->(DbSeek(xFilial('DEG')+cCodOpe))

	cQuery += "SELECT SUM (DG_VALCOB) DG_VALCOB "
	cQuery += " FROM " + RetSqlName("SDG") + " SDG, "
	cQuery += RetSqlName("DT7") + " DT7 "
	cQuery += " WHERE "
	cQuery += " SDG.DG_FILIAL  = '" + Iif(Empty(xFilial("SDG")),xFilial('SDG'),cFilOri) + "' AND "
	cQuery += " SDG.DG_FILORI  = '" + cFilOri + "' AND "
	cQuery += " SDG.DG_VIAGEM  = '" + cViagem + "' AND "
	cQuery += " SDG.DG_CODVEI  = '" + cCodVei + "' AND "
	If !lAllBco
		cQuery += " SDG.DG_BANCO   = '" + DEG->DEG_BANCO 	+ "' AND "
		cQuery += " SDG.DG_AGENCIA = '" + DEG->DEG_AGENCI 	+ "' AND "
		cQuery += " SDG.DG_NUMCON  = '" + DEG->DEG_NUMCON 	+ "' AND "
	EndIf
	cQuery += " SDG.DG_ORIGEM <> 'DTY' AND "
	cQuery += " SDG.D_E_L_E_T_ = ' ' AND "
	cQuery += " DT7.DT7_FILIAL = '" + xFilial("DT7") + "' AND "
	cQuery += " DT7.DT7_CODDES = SDG.DG_CODDES AND "
	cQuery += " DT7.DT7_MOVBCO = '1' AND"
	cQuery += " DT7.D_E_L_E_T_ = ' '  "
	cAliasQry := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	
	If (cAliasQry)->(!Eof())
		nAdiFre := (cAliasQry)->DG_VALCOB
	EndIf	
	
	(cAliasQry)->( dbCloseArea() )
EndIf
RestArea(aAreaDTY)
RestArea(aArea)

Return (nAdiFre)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PamDebVge ³ Autor ³ Gilson da Silva     		             ³ Data ³ 03/02/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna o valor das despesas da viagem que nao movimentam banco (Debitos).   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PamDebVge(ExpC1,ExpC2)	                                     		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Filial Origem da Viagem          				                         ³±±
±±³          ³ExpC2 = Viagem                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMS 						                        	         			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PamDebVge(cFilOri, cViagem, cCodVei)

Local   cQuery 	:= ""
LocAL   cAliasQry := ""
Local   nDebVge   := 0
Default cCodVei   := ''

cQuery += "SELECT SUM (DG_VALCOB) DG_VALCOB "
cQuery += " FROM " + RetSqlName("SDG") + " SDG, "
cQuery += RetSqlName("DT7") + " DT7 "
cQuery += " WHERE "
cQuery += " SDG.DG_FILORI = '" + cFilOri + "' AND "
cQuery += " SDG.DG_VIAGEM = '" + cViagem + "' AND "
cQuery += " SDG.DG_CODVEI = '" + cCodVei + "' AND "
cQuery += " SDG.DG_ORIGEM <> 'DTY' AND "
cQuery += " SDG.D_E_L_E_T_ = ' ' AND "
cQuery += " DT7.DT7_FILIAL = '" + xFilial("DT7") + "' AND "
cQuery += " DT7.DT7_CODDES = SDG.DG_CODDES AND "
cQuery += " DT7.DT7_MOVBCO <> '1' AND"
cQuery += " DT7.D_E_L_E_T_ = ' '  "
cAliasQry := GetNextAlias()
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

If (cAliasQry)->(!Eof())
	nDebVge := (cAliasQry)->DG_VALCOB
EndIf
(cAliasQry)->( dbCloseArea() )

Return (nDebVge)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamGetParc ³ Autor:³ Gilson da Silva        ³ Data:³10/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Obtem o numero da Parcela Saldo Final no sistema Pamcard.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ExpC1 = Filial Origem da Viagem                               ³±±
±±³           ³ExpC2 = Numero da Viagem                                      ³±±
±±³           ³ExpA1 = Dados da Transportadora                               ³±±
±±³           ³ExpC3 = Id Ope                                                ³±±
±±³           ³ExpC4 = nAcao (1=Inclusao;2=Estorno)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamGetParc(ExpC1, ExpC2, ExpA1, Expc3, Expc4)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS.												                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamGetParc(cFilOri, cViagem, aRetCNPJ, cIdOpe, nAcao)
Local aFields    := {}
Local aParCTC   := '' //numero da parcela do Saldo a pagar ou complemento

Default nAcao := 1

AAdd (aFields,{'viagem.id', AllTrim(cIdOpe)})
AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
AAdd (aFields,{'viagem.antt.ciot.numero', AllTrim(DTR->DTR_CIOT)} )
AAdd (aFields,{'viagem.pedagio.obter.praca', 'N'} )
AAdd (aFields,{'viagem.pedagio.obter.rota', 'N'} )
AAdd (aFields,{'viagem.obter.favorecido', 'S'} )
AAdd (aFields,{'viagem.obter.documento', 'N' } )
AAdd (aFields,{'viagem.obter.valores' , 'S' } )
AAdd (aFields,{'viagem.obter.veiculo', 'N' } )
AAdd (aFields,{'viagem.obter.quitacao', 'N' } )

aParCTC := PamSldParc(aFields,nAcao) //Chamada da Função

Return aParCTC

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamGetParc ³ Autor:³ Gilson da Silva        ³ Data:³10/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Obtem o numero da Parcela Saldo Final no sistema Pamcard.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ExpC1 = Filial Origem da Viagem                               ³±±
±±³           ³ExpC2 = Numero da Viagem                                      ³±±
±±³           ³ExpA1 = Dados da Transportadora                               ³±±
±±³           ³ExpC3 = Id Ope                                                ³±±
±±³           ³ExpC4 = nAcao (1=Inclusao;2=Estorno)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamGetParc(ExpC1, ExpC2, ExpA1, Expc3, Expc4)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS.												                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamGtParVg(cFilOri, cViagem, aRetCNPJ, cIdOpe, nAcao)
Local aFields    := {}
Local aParCTC   := '' //numero da parcela do Saldo a pagar ou complemento

Default nAcao := 1

AAdd (aFields,{'viagem.id', AllTrim(cIdOpe)})
AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
//viagem.documento.tipo
//viagem.documento.numero 
//viagem.cartao.numero 
AAdd (aFields,{'viagem.pedagio.obter.praca', 'N'} )
AAdd (aFields,{'viagem.pedagio.obter.rota', 'N'} )
AAdd (aFields,{'viagem.obter.uf', 'N'} )


aParCTC := PamSldParc(aFields,nAcao,.T.) //Chamada da Função

Return aParCTC

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamSldParc ³ Autor:³ Gilson da Silva        ³ Data:³10/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Pesquisa numero da Parcela de Saldo a pagar no sistema Pamcard³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamSldParc()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamSldParc(aFields,nAcao,lViagem)  
Local nCount 		:= 1
Local nCount2  	:= 1 
Local nQtdParc    := 0    
Local nParc       := 0
Local nPos        := 0  
Local oObjPam
Local cRetCert 	:= '' //Certificado Digital
Local lRet     	:= .T.
Local nVlrPar		:= 0
Local cNumCli		:= ''
Local aParCTC   := {}                         
Local cStatus		:= ''     
Local cCartao    := ""     

Default nAcao := 1
Default lViagem := .F.

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	
	If lViagem
		oObjPam:oWSarg0:ccontext := 'FindTrip'
	Else
		oObjPam:oWSarg0:ccontext := 'FindFreightContract'
	EndIf
	
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo, WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)

	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"  	
			nPos := Ascan(oObjPam:oWSResponseTo:oReturn:oFieldTo,{|x| AllTrim(x:cKey)=="viagem.parcela.qtde"})
			nQtdParc := Val(oObjPam:oWSResponseTo:oReturn:oFieldTo[nPos]:cValue)
			For nParc := 1  To nQtdParc
				//--Só traz as parcelas que não foram excluídas se a acao for 2--Estorno
				nPos := Ascan(oObjPam:oWSResponseTo:oReturn:oFieldTo,{|x| AllTrim(x:cKey)=="viagem.parcela"+Alltrim(Str(nParc))+".status.id"})
				cStatus := Iif(nPos >0,AllTrim(oObjPam:oWSResponseTo:oReturn:oFieldTo[nPos]:cValue),'')
				If nAcao == 1 .Or. cStatus <> '4'
					nPos := Ascan(oObjPam:oWSResponseTo:oReturn:oFieldTo,{|x| AllTrim(x:cKey)=="viagem.parcela"+Alltrim(Str(nParc))+".numero.cliente"}) 
					cNumCli := Iif(nPos >0,AllTrim(oObjPam:oWSResponseTo:oReturn:oFieldTo[nPos]:cValue),'')
					nPos := Ascan(oObjPam:oWSResponseTo:oReturn:oFieldTo,{|x| AllTrim(x:cKey)=="viagem.parcela"+Alltrim(Str(nParc))+".valor"})
					nVlrPar := Iif(nPos >0,Val(AllTrim(oObjPam:oWSResponseTo:oReturn:oFieldTo[nPos]:cValue)),0)
					nPos := Ascan(oObjPam:oWSResponseTo:oReturn:oFieldTo,{|x| AllTrim(x:cKey)=="viagem.favorecido"+Alltrim(Str(nParc))+".cartao.numero"})
					cCartao := Iif(nPos >0,Val(AllTrim(oObjPam:oWSResponseTo:oReturn:oFieldTo[nPos]:cValue)),0)
					AAdd(aParCTC,{cNumCli,nVlrPar, cStatus, cCartao})	
				EndIf	
			Next
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)			
		EndIf
	Else	
		Help("",1, "TMSPAM003",,,3,0)
	EndIf		
	
EndIf    

Return aParCTC

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamInsCtPF ³ Autor:³ Gilson da Silva        ³ Data:³10/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Insere cartao portador frete p/o contratado no sistema Pamcard³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamInsCtPF()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamInsCtPF(aRetCNPJ, cCodFor, cLojFor, cIdOpe, lRespCart)
Local lRet 		 := .T.
Local aFields   := {}
Local aArea     := GetArea()
Local aAreaSA2  := SA2->(GetArea()) 
Local cTpPessoa := ''
Local cEmissorRg := ''                                 
                                                                 
Default lRespCart := .F.

DbSelectArea("SA2")
DbSetOrder(1)    

If DbSeek(xFilial("SA2") + cCodFor + cLojFor) 
	
	If SA2->A2_TIPO == 'J'
		cTpPessoa := '1'
	EndIf

	AAdd (aFields,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
	AAdd (aFields,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
	AAdd (aFields,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
	AAdd (aFields,{'viagem.cartao.numero',  cIdOpe })
   If lRespCart  		
		//--Dados do Portador do Cartão (Motorista)
		AAdd (aFields,{'viagem.cartao.portador.documento.tipo', '2' } )
		AAdd (aFields,{'viagem.cartao.portador.documento.numero', AllTrim(M->DDQ_CGC) } )
		AAdd (aFields,{'viagem.cartao.portador.rg', AllTrim(M->DDQ_RG) } ) 
		AAdd (aFields,{'viagem.cartao.portador.uf.rg', AllTrim(M->DDQ_RGEST) } )
		If !Empty(M->DDQ_RGORG)
			Do Case
				Case Upper(AllTrim(M->DDQ_RGORG)) == 'SSP'
					cEmissorRg	:=	'01'
				Case Upper(AllTrim(M->DDQ_RGORG)) == 'CNH'
					cEmissorRg	:=	'02'
				Case Upper(AllTrim(M->DDQ_RGORG)) == 'MMA'
					cEmissorRg	:=	'03'
				Case Upper(AllTrim(M->DDQ_RGORG)) == 'DIC'
					cEmissorRg	:=	'04'
				Case Upper(AllTrim(M->DDQ_RGORG)) == 'POF'
					cEmissorRg	:=	'05'
				Case Upper(AllTrim(M->DDQ_RGORG)) == 'IFP'
					cEmissorRg	:=	'06'
				Case Upper(AllTrim(M->DDQ_RGORG)) == 'POM'
					cEmissorRg	:=	'07'
				Case Upper(AllTrim(M->DDQ_RGORG)) == 'IPF'
					cEmissorRg	:=	'08'
				Case Upper(AllTrim(M->DDQ_RGORG)) == 'SES'
					cEmissorRg	:=	'09'
				Case Upper(AllTrim(M->DDQ_RGORG)) == 'MAE'
					cEmissorRg	:=	'10'
				Case Upper(AllTrim(M->DDQ_RGORG)) == 'MEX'
					cEmissorRg	:=	'11'
			EndCase
			AAdd (aFields,{'viagem.cartao.portador.rg.emissor.id', cEmissorRg } )
		EndIF
		If !Empty(M->DDQ_RGDT)
			AAdd (aFields,{'viagem.cartao.portador.rg.emissao.data', SubStr(DtoS(M->DDQ_RGDT),7,2) + '/' + SubStr(DtoS(M->DDQ_RGDT),5,2) + '/' + SubStr(DtoS(M->DDQ_RGDT),1,4) } )
		EndIF
		If SA2->A2_TIPO == 'F'
			AAdd (aFields,{'viagem.cartao.portador.rntrc', AllTrim(SA2->A2_RNTRC) } )
		Else
			AAdd (aFields,{'viagem.cartao.portador.rntrc', "" } )
		EndIF 
		AAdd (aFields,{'viagem.cartao.portador.nome', AllTrim(M->DDQ_NOME) } )
		AAdd (aFields,{'viagem.cartao.portador.data.nascimento', SubStr(DtoS(M->DDQ_DTNASC),7,2) + '/' + SubStr(DtoS(M->DDQ_DTNASC),5,2) + '/' + SubStr(DtoS(M->DDQ_DTNASC),1,4) } )
		AAdd (aFields,{'viagem.cartao.portador.nacionalidade.id', '1' } )		
		If !Empty(M->DDQ_ESTNAT) .AND. !Empty(M->DDQ_CMUNAT)
			AAdd (aFields,{'viagem.cartao.portador.naturalidade.ibge', AllTrim(TMS120CdUf(M->DDQ_ESTNAT,'1')+M->DDQ_CMUNAT) } )
		EndIF
		If !Empty(M->DDQ_SEXO)
			If M->DDQ_SEXO == '1'
				AAdd (aFields,{'viagem.cartao.portador.sexo', 'M' } )
			EndIf
			If M->DDQ_SEXO == '2'
				AAdd (aFields,{'viagem.cartao.portador.sexo', 'F' } )
			EndIf
		EndIF		
		AAdd (aFields,{'viagem.cartao.portador.endereco.logradouro', AllTrim(FisGetEnd(M->DDQ_END)[1]) } )
		AAdd (aFields,{'viagem.cartao.portador.endereco.numero', AllTrim(cValtoChar( FisGetEnd(M->DDQ_END)[2]))} )
		AAdd (aFields,{'viagem.cartao.portador.endereco.bairro', AllTrim(M->DDQ_BAIRRO) } )
		AAdd (aFields,{'viagem.cartao.portador.endereco.cidade', AllTrim(M->DDQ_MUN) } )
		AAdd (aFields,{'viagem.cartao.portador.endereco.uf', AllTrim(M->DDQ_EST) } )
		AAdd (aFields,{'viagem.cartao.portador.endereco.pais', 'BRASIL' } )
		AAdd (aFields,{'viagem.cartao.portador.endereco.cep', AllTrim(M->DDQ_CEP) } )
		If !Empty(M->DDQ_TPPROP)
			AAdd (aFields,{'viagem.cartao.portador.endereco.propriedade.tipo.id', AllTrim(CValToChar(Val(M->DDQ_TPPROP))) } )
		EndIF
		If !Empty(M->DDQ_RESDES)
			AAdd (aFields,{'viagem.cartao.portador.endereco.reside.desde', AllTrim(SUBSTR(M->DDQ_RESDES,1,2)+'/'+SUBSTR(M->DDQ_RESDES,3,4)) } )
		EndIF
		AAdd (aFields,{'viagem.cartao.portador.telefone.ddd', StrZero(Val(M->DDQ_DDD),3) } )
		AAdd (aFields,{'viagem.cartao.portador.telefone.numero', AllTrim(StrTran(M->DDQ_TEL,"-","")) } )
		
		If DDQ->(FieldPos("DDQ_OPECEL")) > 0
			If !Empty(M->DDQ_OPECEL)
				AAdd (aFields,{'viagem.cartao.portador.celular.operadora.id', AllTrim(M->DDQ_OPECEL) } )
			EndIF 		
		EndIF
		If DDQ->(FieldPos("DDQ_DDDCEL")) > 0
			If !Empty(M->DDQ_DDDCEL)
				AAdd (aFields,{'viagem.cartao.portador.celular.ddd', StrZero(Val(M->DDQ_DDDCEL),3) } )
			EndIF
		EndIF
		If DDQ->(FieldPos("DDQ_CEL")) > 0
			If !Empty(M->DDQ_CEL)
				AAdd (aFields,{'viagem.cartao.portador.celular.numero', AllTrim(StrTran(M->DDQ_CEL,"-","")) } )
			EndIF
		EndIF
   Else   
		//--Dados do Portador do Cartão (Motorista)
		AAdd (aFields,{'viagem.cartao.portador.documento.tipo', '2' } )
		AAdd (aFields,{'viagem.cartao.portador.documento.numero', AllTrim(DA4->DA4_CGC) } )
		AAdd (aFields,{'viagem.cartao.portador.rg', AllTrim(DA4->DA4_RG) } ) 
		AAdd (aFields,{'viagem.cartao.portador.uf.rg', AllTrim(DA4->DA4_RGEST) } )
		AAdd (aFields,{'viagem.cartao.portador.rntrc', "" } ) 
		AAdd (aFields,{'viagem.cartao.portador.nome', AllTrim(DA4->DA4_NOME) } )
		AAdd (aFields,{'viagem.cartao.portador.data.nascimento', SubStr(DtoS(DA4->DA4_DATNAS),7,2) + '/' + SubStr(DtoS(DA4->DA4_DATNAS),5,2) + '/' + SubStr(DtoS(DA4->DA4_DATNAS),1,4) } )
		AAdd (aFields,{'viagem.cartao.portador.endereco.logradouro', AllTrim(DA4->DA4_END) } )
		AAdd (aFields,{'viagem.cartao.portador.endereco.numero', '1' } )
		AAdd (aFields,{'viagem.cartao.portador.endereco.bairro', AllTrim(DA4->DA4_BAIRRO) } )
		AAdd (aFields,{'viagem.cartao.portador.endereco.cidade', AllTrim(DA4->DA4_MUN) } )
		AAdd (aFields,{'viagem.cartao.portador.endereco.uf', AllTrim(DA4->DA4_EST) } )
		AAdd (aFields,{'viagem.cartao.portador.endereco.pais', 'Brasil' } )
		AAdd (aFields,{'viagem.cartao.portador.endereco.cep', AllTrim(DA4->DA4_CEP) } )
		AAdd (aFields,{'viagem.cartao.portador.telefone.ddd', AllTrim(DA4->DA4_DDD)})
		AAdd (aFields,{'viagem.cartao.portador.telefone.numero', AllTrim(StrTran(DA4->DA4_TEL,"-","")) } )
	EndIf
	If cTpPessoa == '1'
		AAdd (aFields,{'viagem.cartao.empresa.nome',  AllTrim(SA2->A2_NOME) })
		AAdd (aFields,{'viagem.cartao.empresa.cnpj',  SA2->A2_CGC })
	EndIf	
	lRet := PamInsCard(aFields)
	
Else     
	Help('',1,'TMSA24061',,,3,0) //Não foi encontrado fornecedor'###'para este motorista.
	lRet := .F.
EndIf	                

RestArea(aAreaSA2)
RestArea(aArea)
Return lRet                                                         

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³Pamcary    ³ Autor:³ Gilson da Silva        ³ Data:³12/03/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Valida Integracao Pamcary			                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³Pamcary()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMSAE60                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/    
Function Pamcary(lHelp)   

Local   lRet  := .F.    
Default lHelp := .T.
                                 
If FindFunction("FWLSEnable")
   lRet := FWLSEnable(TOTVS_PAMCARY)
EndIf

If lHelp .And. !lRet   
	MsgAlert(STR0012) //"Sem licença de uso para Integração Pamcard"
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamPtoDca  ³ Autor:³ Richard Anderson       ³ Data:³01/10/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Retorna pontos de descarga da viagem                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamPtoDca(ExpA1, ExpC1, ExpC2, aExpA2)                        ³±±
±±³           ³ aExpA1 - Array contendo o XML da integracao PAMCARD até o    ³±±
±±³           ³          momento                                             ³±±
±±³           ³ cExpC1 - Filial de origem da viagem                          ³±±
±±³           ³ cExpC2 - Numero da viagem                                    ³±±
±±³           ³ cExpA2 - Pontos de descarga opicional                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ SIGATMS                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/    
Function PamPtoDca(aFields, cFilOri, cViagem, aPtoDca)

Local	  cCdrOri   := SuperGetMv("MV_CDRORI",,"")
Local   cCodMun   := ''
Local   cRotVge   := ''
Local   cSerTms   := ''
Local   cAliasQry := ''
Local   nCnt		:= 0
Local   nUltPto   := 0
Local   nI			:= 0
Local   aPtoUsr   := {}
Default cFilOri   := ''
Default cViagem   := ''
Default aPtoDca   := {}  

If DTQ->DTQ_TIPVIA == '2'
	If ExistBlock( "PAMPTDCA" )	//-- Permite incluir os pontos de descarga
		aPtoUsr := ExecBlock("PAMPTDCA",.F.,.F.,{ cFilOri, cViagem })
		If ValType(aPtoUsr) == "A"
			For nI := 1 To Len(aPtoUsr)
				If Ascan(aPtoDca,{ | e | e[2] == aPtoUsr[nI] }) == 0
					Aadd(aPtoDca, { cCdrOri, aPtoUsr[nI] } )
				EndIf					
			Next nI
		EndIf							
	Else
		aPtoDca := TmsRegDCA(cRotVge)
	EndIf
Else	
	If Empty(aPtoDca)
		cSerTms := Posicione("DTQ",2,xFilial("DTQ")+cFilOri+cViagem,"DTQ_SERTMS")
		cRotVge := DTQ->DTQ_ROTA
		If cSerTms == '1' //-- Coleta
			cQuery := " SELECT DUD_SEQUEN, DT5_CDRORI, DUE_CDRSOL "
			cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
			cQuery +=              RetSqlName("DT6") + " DT6, "
			cQuery +=              RetSqlName("DT5") + " DT5, "
			cQuery +=              RetSqlName("DUE") + " DUE  "
			cQuery += " WHERE DUD.DUD_FILIAL  = '"+xFilial("DUD")+"'"
			cQuery += "   AND DUD.DUD_FILORI  = '"+cFilOri+"'"
			cQuery += "   AND DUD.DUD_VIAGEM  = '"+cViagem+"'"
			cQuery += "   AND DUD.DUD_STATUS <> '9' "
			cQuery += "   AND DUD.D_E_L_E_T_  = ' ' "
			cQuery += "   AND DT6.DT6_FILIAL  = '"+xFilial("DT6") + "'"
			cQuery += "   AND DT6.DT6_FILDOC  = DUD.DUD_FILDOC"
			cQuery += "   AND DT6.DT6_DOC     = DUD.DUD_DOC"
			cQuery += "   AND DT6.DT6_SERIE   = DUD.DUD_SERIE"
			cQuery += "   AND DT6.D_E_L_E_T_  = ' ' "
			cQuery += "   AND DT5.DT5_FILIAL  = '"+xFilial("DT5") + "'"
			cQuery += "   AND DT5.DT5_FILDOC  = DT6.DT6_FILDOC"
			cQuery += "   AND DT5.DT5_DOC     = DT6.DT6_DOC"
			cQuery += "   AND DT5.DT5_SERIE   = DT6.DT6_SERIE"
			cQuery += "   AND DT5.D_E_L_E_T_  = ' ' "
			cQuery += "   AND DUE.DUE_FILIAL  = '"+xFilial("DUE")+"'""
			cQuery += "   AND DUE.DUE_DDD     = DT5_DDD "
			cQuery += "   AND DUE.DUE_TEL     = DT5_TEL "
			cQuery += "   AND DUE.D_E_L_E_T_  = ' ' "
			cQuery += " ORDER BY DUD_SEQUEN"
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
			While (cAliasQry)->(!Eof())
				If Ascan(aPtoDca,{ | e | e[1]+e[2] == (cAliasQry)->DT5_CDRORI+(cAliasQry)->DUE_CDRSOL }) == 0
					Aadd(aPtoDca,{ (cAliasQry)->DT5_CDRORI, (cAliasQry)->DUE_CDRSOL })
				EndIf
				(cAliasQry)->(dbSkip())
			EndDo
			(cAliasQry)->(dbCloseArea())
			
		ElseIf cSerTms == '2' //-- Transporte
			//--Envia Informacao do CODIBGE dos Municipios do Trecho, assim não será necessário enviar o nome da rota cadastrada no PAMCARD
			aPtoDca := TmsRegDCA(cRotVge)
			
		ElseIf cSerTms == '3' //-- Entrega	
			//Seleciona os documentos da viagem
			cQuery := " SELECT DUD_SEQUEN, DT6_CDRORI ,DT6_CDRCAL  "
			cQuery += " FROM " + RetSqlName("DUD") + " DUD, "
			cQuery +=            RetSqlName("DT6") + " DT6, "
			cQuery += " WHERE DUD.DUD_FILIAL  = '"+xFilial("DUD")+"'"
			cQuery += "   AND DUD.DUD_FILORI  = '"+cFilOri+"'"
			cQuery += "   AND DUD.DUD_VIAGEM  = '"+cViagem+"'"
			cQuery += "   AND DUD.DUD_STATUS <> '9' "
			cQuery += "   AND DUD.D_E_L_E_T_  = ' ' "
			cQuery += "   AND DT6.DT6_FILIAL  = '"+xFilial("DT6") + "'"
			cQuery += "   AND DT6.DT6_FILDOC  = DUD.DUD_FILDOC"
			cQuery += "   AND DT6.DT6_DOC     = DUD.DUD_DOC"
			cQuery += "   AND DT6.DT6_SERIE   = DUD.DUD_SERIE"
			cQuery += "   AND DT6.D_E_L_E_T_  = ' ' "
			cQuery += " ORDER BY DUD_SEQUEN"
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
			While (cAliasQry)->(!Eof())
				If Ascan(aPtoDca,{ | e | e[1]+e[2] == (cAliasQry)->DT6_CDRORI+(cAliasQry)->DT6_CDRCAL }) == 0
					Aadd(aPtoDca,{ (cAliasQry)->DT6_CDRORI, (cAliasQry)->DT6_CDRCAL })
				EndIf
				(cAliasQry)->(dbSkip())
			EndDo
			(cAliasQry)->(dbCloseArea())
		EndIf
	EndIf	
EndIf

If Len(aPtoDca) > 0
	cCodMun := Posicione("DUY",1,xFilial("DUY")+cCdrOri,"DUY_CODMUN")         
	AAdd(aFields, {'viagem.origem.cidade.ibge', TMS120CdUf(DUY->DUY_EST,'1')+cCodMun })
	
	nUltPto := Len(aPtoDca)
	cCodMun := Posicione("DUY",1,xFilial("DUY")+aPtoDca[nUltPto,2],"DUY_CODMUN")
	AAdd(aFields, {'viagem.destino.cidade.ibge', TMS120CdUf(DUY->DUY_EST,'1')+cCodMun} )
	
	If nUltPto > 2
		AAdd(aFields, {'viagem.ponto.qtde', Str(nUltPto-1)})
		For nCnt := 1 To (nUltPto - 1)
			cCodMun := Posicione('DUY',1,xFilial('DUY')+aPtoDca[nCnt,2],'DUY_CODMUN')
			AAdd(aFields, {'viagem.ponto'+AllTrim(Str(nCnt))+'.cidade.ibge', TMS120CdUf(DUY->DUY_EST,'1')+cCodMun})
		Next nCnt
	EndIf	
EndIf

Return aFields



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PamCanBx	ºAutor  ³Leandro Paulino     º Data ³  30/10/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua a exclusão da Parcela no PAMCARD - SIGATMS          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMS - INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function PamCanBx(cFilOri,cNum,cCodOpe)

Local lLibCTC 	 := SuperGetMv('MV_LIBCTC',.F.,.F.)
Local lRet		 := .T.    
Local aRetCNPJ  := {}
Local nRetParc	 := 0 
               
Default cFilOri := ''
Default cNum    := ''
Default cCodOpe := ''

If cCodOPe  == '02' .And. Substr(FunName(),1,4) == "FINA"
	
	DTY->(dbSetOrder(4))
	If !DTY->(dbSeek(xFilial('DTY')+cFilOri+cNum))
		Help('',1,'TMSPAM015',,,3,0) //"O contrato de carreteiro que originou o", " titulo nao foi encontrado.","Não foi possível estornar a baixa!" 
		lRet := .F.	
	EndIf
	If lRet
		aRetCNPJ   := PamCNPJEmp(DTY->DTY_CODOPE, DTY->DTY_FILORI) //Função para obter CNPJ da contrante e filial de origem
			                                                       
		DTQ->(dbSetOrder(2))
		If DTQ->(dbSeek(xFilial('DTQ') + DTY->(DTY_FILORI+DTY_VIAGEM)))			
			//Consulta parcela para saber se ja foi efetivada
			nRetParc := PamConParc(DTY->DTY_FILORI, DTY->DTY_VIAGEM, aRetCNPJ, AllTrim(Str(Val(DTY->DTY_PARCTC))),AllTrim(DTQ->DTQ_IDOPE) ) //Chama a rotina que consulta a parcela de Saldo Final.
			If nRetParc == 5 //Parcela Efetivada                         
				Help('',1,'TMSPAM014',,,3,0) //"Parcela ja efetivada no sistema", " Pamcard, estorno da liberação","do contrato não permitida."
				lRet:= .F.
			ElseIf nRetParc <> 4  //-- Se já foi excluido não chama função de estorno
				lRet := PamEstPaCt(DTY->DTY_FILORI, DTY->DTY_VIAGEM, aRetCNPJ, DTY->DTY_NUMCTC) //Modifica o status da parcela de liberada para Excluída						
			EndIf                             								
		Else
			Help('',1,'TMSPAM016',,,3,0) //"A viagem que originou o", " titulo nao foi encontrada.","Não foi possível estornar a baixa!" 
		EndIf
	EndIf
	If lRet
		RecLock('DTY',.F.)
		DTY->DTY_STATUS := IIf(lLibCTC,'2','1')
		MsUnLock()			
	EndIf			
EndIf             

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PamOrgEmisºAutor  ³Leandro Paulino     º Data ³  16/09/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua De/Para para o Orgao Emissor do RG				        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMS - INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PamOrgEmis(cOrgEmi)

Local cResult	 := ""

Default cOrgEmi := ""

Do Case 
	Case cOrgEmi == "SSP"  //--Secretaria de Seguranca Publica
		cResult := '1'
	Case cOrgEmi == "CNH"  //--Carteira Nacional de habilitacao
		cResult := '2'
	Case cOrgEmi == "MMA" //--Ministerio da Marinha
		cResult := '3'	  
	Case cOrgEmi == "DIC" //--Diretoria de Identificacao Civil
		cResult := '4'
	Case cOrgEmi == "POF" //--Policia Federal
		cResult := '5'                                         
	Case cOrgEmi == "IFP" //--Instituto Felix Pacheco
		cResult := '6'
	Case cOrgEmi == "POM" //--Policia Militar
		cResult := '7'
	Case cOrgEmi == "IPF" //--Instituto Pereira Faustino
		cResult := '8'
	Case cOrgEmi == "SES" //--Carteira de Estrangeiro
		cResult := '9'
	Case cOrgEmi == "MAE" //--Ministerio da Aeronautica
		cResult := '10'                                 
	Case cOrgEmi == "MEX" //--Ministerio do Exercito
		cResult := '11'	
EndCase 


Return cResult


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PamQtdFav ºAutor  ³Leandro Paulino     º Data ³  16/09/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para saber os favorecidos enviados				        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMS - INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±                                                          
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PamQtdFav(lExistFav)

Local aFav    := {}   
Local cFav1	  := ''//1=Proprietario;2=Favorecido
Local cFav2	  := ''//1=Proprietario;2=Favorecido
Local cPar1	  := ''//1=Cartao;2=Conta
Local cPar2	  := ''//1=Cartao;2=Conta

Default lExistFav := .F.                                                     

If DUP->(FieldPos('DUP_FORADT') > 0)
	If DUP->DUP_FORADT == DUP->DUP_FORPAG //--Se o Tipo do Pagto do Saldo e do Adto forem iguais
		If !lExistFav .Or. DUP->DUP_FORPAG == '1' //--Manda apenas um favorecido e a forma de pagamento.
			cFav1:='1'
			Aadd(aFav,{cFav1,DUP->DUP_FORPAG})
		Else	//Se existir Favorecido Envia o Proprietario como Favorecido1 e Favorecido(Protheus) como Favorecido2 na Pamcard.
			cFav1:= '1'                     
			cFav2:= '2'
			Aadd(aFav,{cFav1,DUP->DUP_FORPAG}) 
			Aadd(aFav,{cFav2,DUP->DUP_FORADT})
		EndIf
	ElseIf !lExistFav //Se a forma de Pagto for diferente e não existir favorecido, manda dois favorecidos(proprietario) um para cada forma de pagto.
		cFav1:= '1'                     
		cFav2:= '1' //O segundo favorecido sera o proprietario tambem, porem enviaremos dois para poder fazer o pagamento para o cartao e na conta corrente
		Aadd(aFav,{cFav1,DUP->DUP_FORPAG})
		Aadd(aFav,{cFav2,DUP->DUP_FORADT})
	Else //Se a forma de Pagto for diferente e existir favorecido, manda Favorecido1 e Favorecido(Protheus) como Favorecido2 na Pamcard.
		cPar1:= cFav1:= '1'                     
		cPar2:= cFav2:= '2'
		Aadd(aFav,{cFav1,cPar1})
		Aadd(aFav,{cFav2,cPar2})
	EndIf
Else
	Aadd(aFav,{'1',DUP->DUP_FORPAG})
EndIf	     

Return aFav

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PamRetPos ºAutor  ³Ramon Neves     º 	   Data ³  19/05/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que retorna posição da string no array		        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMS - INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD  		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±                                                          
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PamRetPos(oFieldTo, cStrPesq)
Local nX := 0

For nX := 1 To Len(oFieldTo)
	If oFieldTo[nX]:cKey  == cStrPesq
		Exit
	EndIf
Next

Return nX


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PamDtHora ºAutor  ³Felipe Barbieri   º	   Data ³  01/07/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que retorna a Data e Hora Atual				        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMS - INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD  		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±                                                          
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamDtHora() 
Local nHH, nMM , nSS, nMS := seconds() 
Local cData := DTOS(dDataBase)

nHH := int(nMS/3600) 
nMS -= (nHH*3600) 
nMM := int(nMS/60) 
nMS -= (nMM*60) 
nSS := int(nMS) 
nMS := (nMs - nSS)*1000
 
Return cData + strzero(nHH,2) + strzero(nMM,2) + strzero(nSS,2) + strzero(nMS,3) 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PamTaxBan ºAutor ³Fabio Marchiori SampaioData ³  11/12/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que retorna o bandeira (codigo do banco) do cartao  .±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMS - INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD  		    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±                                                          
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamCodBan(cCodMot, nIDOPE) 

Local cCodBan		:= ''

If DEL->(FieldPos('DEL_CODBAN') > 0 )

	DbSelectArea("DEL")
	DEL->(DbSetOrder(2)) //DEL_FILIAL+DEL_CODMOT+DEL_CODOPE+DEL_IDOPE                                                                                                                      
		If DEL->(DbSeek(xFilial("DEL") + cCodMot + '02' + nIDOPE))
			cCodBan := DEL->DEL_CODBAN
		Else
			DbSelectArea("DDQ")
			DDQ->(DbSetOrder(1)) //DDQ_FILIAL+DDQ_IDCART+DDQ_CODFOR+DDQ_LOJFOR                                                                                                                                                                                                                                           
				If DDQ->(DbSeek(xFilial("DDQ") + nIDOPE + DA3->DA3_CODFOR + DA3->DA3_LOJFOR))
					cCodBan := DDQ->DDQ_CODBAN
				EndIf
		EndIf

EndIf
					                                                                                                                      
Return(cCodBan)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PamTaxBan ºAutor ³Fabio Marchiori SampaioData ³  11/12/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que retorna a tarifa com os valores de saque e transf.±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMS - INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD  		    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±                                                          
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamTaxBan(cCodBan, nQtdSaq, nQtdTransf) 

Local aTaxBan		:= {}
Local nValor		:= 0

	DbSelectArea("DJB")
	DJB->(DbSetOrder(1))//DJB_FILIAL+DJB_CODBAN+DJB_TARIFA+DJB_CODTAF                                                                                                                     

	If DJB->(DbSeek(xFilial('DJB')+ cCodBan))
		While DJB->(!EOF()) .And. DJB->DJB_FILIAL == xFilial('DJB') .And. DJB->(DJB_CODBAN) == cCodBan
			If DJB->DJB_TARIFA == '1' // SAQUE
				nValor :=  nQtdSaq * DJB->DJB_VALOR
				AAdd(aTaxBan, {DJB->DJB_CODBAN, DJB->DJB_TARIFA, DJB->DJB_CODTAF, nValor, nQtdSaq} ) 
			Else //TRANSFERENCIA
				nValor :=  nQtdTransf * DJB->DJB_VALOR
				AAdd(aTaxBan, {DJB->DJB_CODBAN, DJB->DJB_TARIFA, DJB->DJB_CODTAF, nValor, nQtdTransf} )
			EndIf
		DJB->(DbSkip())
		EndDo
	EndIf

Return(aTaxBan)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PamTaxTot ºAutor ³Fabio Marchiori SampaioData ³  11/12/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que retorna a tarifa com os valores totais          .±±
±±º          ³ de saque e transf                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMS - INTEGRACAO VIA WEB SERVICE SISTEMA PAMCARD  		    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±                                                          
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamTaxTot(cCodBan, nQtdSaq, nQtdTransf) 

Local nValTot		:= 0
Local nValSaq		:= 0
Local nValTran	:= 0

	DbSelectArea("DJB")
	DJB->(DbSetOrder(1))//DJB_FILIAL+DJB_CODBAN+DJB_TARIFA+DJB_CODTAF                                                                                                                     

	If DJB->(DbSeek(xFilial('DJB')+ cCodBan))
		While DJB->(!EOF()) .And. DJB->(DJB_CODBAN) == cCodBan
			If DJB->DJB_TARIFA == '1' // SAQUE
				nValSaq :=  nQtdSaq * DJB->DJB_VALOR
			Else //TRANSFERENCIA
				nValTran :=  nQtdTransf * DJB->DJB_VALOR
			EndIf
		DJB->(DbSkip())
		EndDo
	nValTot := nValSaq + nValTran
	EndIf

Return(nValTot)



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamAltCont ³ Autor:³ Daniel Carlos Leme     ³ Data:³16/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Alteracao do Contrato (uso para CIOT por periodo - Agregados) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamAltCont()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³PAMCARD                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamAltCont(cCIOT,cParFil,cParVge,aRetCNPJ,lEstorno)
Local cTipDoc    := Iif(DTQ->DTQ_SERTMS == "1", "11", "5") //Se a viagem for de coleta o tipo de docto sera 11-Ordem de Coleta, senão sera 5=Conhecimento.
Local cNatCarga  := ''
Local cQuery     := ''
Local cPlacaVei  := ''
Local cPlacaRb1  := ''
Local cPlacaRb2  := ''
Local cAliasDUD  := ''
Local cAliasDT6  := ''
Local cAliasDOC  := ''
Local cTpPessoa  := ''
Local cPesoVge   := ''
Local cCodMun    := ''   
Local lCfUtSaldo := GetMv('MV_TMSCFUS',,'.F.') //Empresa configurada para Utilizar o Saldo do Cartão.
Local lUtilSaldo := GetMV('MV_TMSUTSL',,'.F.') // Utiçiza o saldo do pedágio .
Local nFimCont   := GetMV('MV_FIMCONT',,0)    
Local lRet       := .T. 

Local nQtdDoc    	:= 0
Local nCont      	:= 0
Local nQtdVei    	:= 0
Local nAdiFre    	:= 0 
Local nValPdg	  	:= 0
Local nValBru	  	:= 0

Local aRet       	:= Array(3)
Local aFieldsDoc   	:= {}
Local aFieldsVlr   	:= {}
Local aAreaDTR   	:= DTR->(GetArea())
Local aAreaDUP   	:= DUP->(GetArea())
Local aAreaDA3   	:= DA3->(GetArea())
Local aAreaSA2   	:= SA2->(GetArea())
Local aAreaDTQ   	:= DTQ->(GetArea())

Local lOk        	:= .F.                              
Local lQtdEix    	:= DTR->(FieldPos("DTR_QTEIX")) > 0
Local lQtdEixV   	:= DTR->(FieldPos("DTR_QTEIXV")) > 0
Local cCodOpe	  	:= ''
Local aVeiculos  	:= {}                              
Local aPtoDca	  	:= {}                              
Local cParAdi    	:= '1'
Local aCodFav	 	:= {}
Local cCodFav	  	:= ''
Local cLojFav	  	:= ''
Local nQtdFav	  	:= 1
Local nX			:= 0                       
Local lConta		:= .F. //Envia dados da conta bancaria.
Local aFav			:= {} //Dados dos Favorecidos
Local lExistFav		:= .F.            
Local cIdCli		:= ""         
Local nCount		:= 0
Local cFilOri		:= ""
Local cViagem		:= ""
Local cAliasDTR		:= ""
Local cIdOpe		:= ""
Local nParcela		:= 0
Local nAux			:= 0
Local lExcContr		:= .F.
Local cCodBan	    := ""
Local nTxAdBan      := 0
Local nQtdTaf       := 0
Local aTaxBan       := {}	

Default lEstorno := .F.

cQuery := " SELECT DTR_FILORI, DTR_VIAGEM "
cQuery += " FROM " + RetSqlName("DTR")
cQuery += " WHERE DTR_FILIAL = '" + xFilial("DTR") + "' "
cQuery += "   AND D_E_L_E_T_ = ' ' "
cQuery += "   AND DTR_CIOT   = '" + cCIOT + "' "
If lEstorno
	cQuery += " AND DTR_FILORI+DTR_VIAGEM <> '"+cParFil+cParVge+"'"
EndIf
cQuery += " GROUP BY DTR_FILORI, DTR_VIAGEM "
cQuery := ChangeQuery(cQuery)

cAliasDTR := GetNextAlias()
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDTR,.F.,.T.)

//-- Se é estorno e tem apenas 1 viagem no CIOT por período, estorna o contrato e, consequentemente, o CIOT.
If lEstorno .And. (cAliasDTR)->(Eof())
	lExcContr := .T.
EndIf	

Do While lRet .And. ((cAliasDTR)->(!Eof()) .Or. !Empty(cParVge))
	//-- Percorre primeiro todas as viagens anteriores com o CIOT e, por último, a viagem que está sendo vinculada ao CIOT
 	If (cAliasDTR)->(!Eof())
		cFilOri := (cAliasDTR)->DTR_FILORI
		cViagem := (cAliasDTR)->DTR_VIAGEM
	Else
		cFilOri := cParFil
		cViagem := cParVge
	EndIf

	aVeiculos := {} 	 
	//Posiciona na tabela de Complementos da viagem (Veiculo da viagem).
	DTR->(DbSetOrder(1))
	If DTR->(!dbSeek(xFilial('DTR') + cFilOri + cViagem))
		Help( ' ', 1, 'TMSXFUNA24' ) //-- Complemento de viagem nao encontrado (DTR)
		lRet := .F.
		Exit         
	Else
		cCodOpe := DTR->DTR_CODOPE	
	EndIf

	cParAdi := PamIdAdto()
	nRecDTR := DTR->(Recno())	

	//Posiciona na tabela de viagens
	DTQ->(DbSetOrder(2))
	If DTQ->(!dbSeek(xFilial('DTQ') + cFilOri + cViagem))
		Help(' ', 1, 'TMSXFUNA07') 	//-- Viagem nao encontrada (DTQ).
		lRet := .F.
		Exit         
	Else
		cRotaVge := DTQ->DTQ_ROTA
		//-- Guarda o ID da operação e o Id do cliente para colocá-lo na outra viagem.
		If !Empty(DTQ->DTQ_IDOPE)
			cIdOpe   := AllTrim( DTQ->DTQ_IDOPE )
			If DTQ->(FieldPos("DTQ_IDCLI")) > 0
				cIdcli := AllTrim( DTQ->DTQ_IDCLI )
			EndIf
		EndIf
	EndIf
	nRecDTQ := DTQ->(Recno())	
	
	//Posiciona na tabela de Motorista da viagem.
	DUP->(DbSetOrder(1))
	If DUP->(DbSeek(xFilial('DUP') + cFilOri + cViagem))
		lOk := .T.
		If DUP->( FieldPos('DUP_CONDUT') ) > 0
			While DUP->(!EOF()) .And. xFilial('DUP')+DTR->DTR_FILORI+DTR->DTR_VIAGEM ==;
				DUP->DUP_FILIAL+DUP->DUP_FILORI+DUP->DUP_VIAGEM
				If DUP->DUP_CONDUT == '1'
					lOk := .T.
					Exit
				EndIf
				DUP->(DbSkip())
			EndDo
		EndIf
	EndIf
	
	If lOk
		//Posiciona na tabela de veículos.
		DA3->(DbSetOrder(1))
		DA3->(DbSeek(xFilial('DA3')+DTR->DTR_CODVEI))
		
		AAdd(aVeiculos,{ DTR->DTR_CODVEI, Iif(lQtdEix , DTR->DTR_QTDEIX , DA3->DA3_QTDEIX ) ,;
													 Iif(lQtdEixV, DTR->DTR_QTEIXV, DA3->DA3_QTDEIX ) })
													 
		/*	VERIFICA SE POSSUI FAVORECIDO NO VEICULO OU FORNECEDOR*/
		aCodFav := T250BscFav(DTR->DTR_CODVEI,DA3->DA3_CODFOR,DA3->DA3_LOJFOR)	// retorna o codigo do Favorecido 
		If !Empty(aCodFav)
			cCodFav := aCodFav[1][1]
			cLojFav := aCodFav[1][2]
			lExistFav := .T.
		EndIf	
		
		//Posiciona na Tabela de Fornecedor do veículo
		SA2->(dbSetOrder(1))
		SA2->(DbSeek(xFilial("SA2")+DA3->DA3_CODFOR+DA3->DA3_LOJFOR) )
		cTpPessoa := Iif(SA2->A2_TIPO=="F", '2', '1')
		
		cPlacaVei  := StrTran(DA3->DA3_PLACA," ","")
		cPlacaVei  := StrTran(cPlacaVei,"-","")
		
		cNatCarga:= PamVldCarg(cFilOri, cViagem)
		
		If Empty(nCont)
		//--Inicia montagem do array de campos para Inclusão de documentos
			aFieldsDoc := {}
			AAdd (aFieldsDoc,{'viagem.contratante.documento.numero'	, aRetCNPJ[1]   } )
			AAdd (aFieldsDoc,{'viagem.unidade.documento.tipo'		, aRetCNPJ[2]   })
			AAdd (aFieldsDoc,{'viagem.unidade.documento.numero'		, aRetCNPJ[3]   } )
			AAdd (aFieldsDoc,{'viagem.antt.ciot.numero'				, AllTrim(cCIOT)} )

		EndIf
	
		aFav := PamQtdFav(lExistFav)	
		IIf(Len(aFav)>1,nQtdFav++,)

		If lRet
			If nQtdFav > 1
				If !SA2->(dbSeek(xFilial('SA2')+DA3->DA3_CODFOR+DA3->DA3_LOJFOR))		
					Help(' ', 1, 'TMSA24072') //'Não foi encontrado o fornecedor do ', 'motorista no cadastro de fornecedor.'
					lRet := .F.
				EndIf
			EndIf
			If lRet
				nQtdVei:= 1
				If !Empty(DTR->DTR_CODRB1)
					nQtdVei++
				EndIf
				
				If !Empty(DTR->DTR_CODRB2)
					nQtdVei++
				EndIf
				
				If !Empty(DTR->DTR_CODRB1) 
					//Posiciona na tabela de veículos.
					DA3->(DbSetOrder(1))
					DA3->(DbSeek(xFilial('DA3')+DTR->DTR_CODRB1))
					
					AAdd(aVeiculos,{ DTR->DTR_CODRB1, Iif(lQtdEix , 0, DA3->DA3_QTDEIX ) ,;
				 							  					 Iif(lQtdEixV, 0, DA3->DA3_QTDEIX ) })
					
					//Posiciona na Tabela de Fornecedor do primeiro reboque
					SA2->(dbSetOrder(1))
					SA2->(DbSeek(xFilial("SA2")+DA3->DA3_CODFOR+DA3->DA3_LOJFOR) )
					
					cPlacaRB1  := StrTran(DA3->DA3_PLACA," ","")
					cPlacaRB1  := StrTran(cPlacaRB1,"-","")
				EndIf
				
				If !Empty(DTR->DTR_CODRB2)
					//Posiciona na tabela de veículos.
					DA3->(DbSetOrder(1))
					DA3->(DbSeek(xFilial('DA3')+DTR->DTR_CODRB2))
					
					AAdd(aVeiculos,{ DTR->DTR_CODRB2, Iif(lQtdEix , 0, DA3->DA3_QTDEIX ) ,;
																 Iif(lQtdEixV, 0, DA3->DA3_QTDEIX ) })
					
					//Posiciona na Tabela de Fornecedor do segundo reboque
					SA2->(dbSetOrder(1))
					SA2->(DbSeek(xFilial("SA2")+DA3->DA3_CODFOR+DA3->DA3_LOJFOR) )
					
					cPlacaRB2  := StrTran(DA3->DA3_PLACA," ","")
					cPlacaRB2  := StrTran(cPlacaRB2,"-","")
					
				EndIf
				
				nValPdg := DTR->DTR_VALPDG
				
				//-- Verifica se o cliente trabalha com rota ou com pontos de descarga para calculo de pedagio e envio do contrato
				If !SuperGetMv("MV_PAMROTA",.F.,.T.)
					PamPtoDca(@aFieldsDoc, cFilOri, cViagem, @aPtoDca )
					If DEG->(FieldPos('DEG_CALPDG')) > 0 .And. Posicione('DEG',1,xFilial('DEG')+cCodOpe,'DEG_CALPDG') == '1' //-- Calcula pela operadora
						//-- Retorna pontos de descarga da viagem                      
						nValPdg := TmsCalPdg(aVeiculos,cRotaVge,cCodOpe,,aPtoDca)
						If nValPdg > 0 .And. Empty(DTR->DTR_CIOT)
							RecLock('DTR',.F.)
							DTR->DTR_VALPDG := nValPdg
							MsUnLock()
						EndIf
					EndIf	
				EndIf		
				
				If DTQ->DTQ_SERTMS == '1' //Viagem de coleta   
					//Somatoria do Peso da viagem  
					cQuery := " SELECT SUM(DT6_PESO) PESO "
					cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
					cQuery +=              RetSqlName("DT6") + " DT6, "
					cQuery +=              RetSqlName("DT5") + " DT5, "
					cQuery +=              RetSqlName("DUE") + " DUE, "
					cQuery +=              RetSqlName("SA1") + " SA1R, "
					cQuery +=              RetSqlName("SA1") + " SA1D "
					cQuery += " WHERE DUD.DUD_FILIAL = '" + xFilial("DUD")+"'"
					cQuery += " AND DUD.DUD_FILORI = '" + cFilOri+"'"
					cQuery += " AND DUD.DUD_VIAGEM = '" + cViagem + "'"
					cQuery += " AND DUD.DUD_STATUS <> '9' "
					cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
					cQuery += " AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
					cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
					cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
					cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
					cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
					cQuery += " AND DT5.DT5_FILIAL = '" + xFilial("DT5") + "'"
					cQuery += " AND DT5.DT5_FILDOC = DT6.DT6_FILDOC"
					cQuery += " AND DT5.DT5_DOC = DT6.DT6_DOC"
					cQuery += " AND DT5.DT5_SERIE = DT6.DT6_SERIE"
					cQuery += " AND DT5.D_E_L_E_T_ = ' ' "  
					cQuery += " AND DUE.DUE_FILIAL = '" + xFilial("DUE")+"'""
					cQuery += " AND DUE.DUE_DDD = DT5_DDD "
					cQuery += " AND DUE.DUE_TEL = DT5_TEL "
					cQuery += " AND DUE.D_E_L_E_T_ = ' ' "  
					cQuery += " AND SA1R.A1_FILIAL = '" + xFilial("SA1")+"'"
					cQuery += " AND SA1R.A1_COD    = DUE_CODCLI "
					cQuery += " AND SA1R.A1_LOJA   = DUE_LOJCLI "  
					cQuery += " AND SA1R.A1_TIPO <> 'X' "
					cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "  
					cQuery += " AND SA1D.A1_FILIAL = '" + xFilial("SA1")+"'"  
					cQuery += " AND SA1D.A1_COD    = DT5_CLIDES "
					cQuery += " AND SA1D.A1_LOJA   = DT5_LOJDES "  
					cQuery += " AND SA1D.A1_TIPO   <> 'X' "
					cQuery += " AND SA1D.D_E_L_E_T_ = ' '
				
					cQuery := ChangeQuery(cQuery)
					
					cAliasDT6 := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDT6,.F.,.T.)
					
					cPesoVge := Iif( (cAliasDT6)->PESO == 0, '1',  AllTrim(TransForm( (cAliasDT6)->PESO, PesqPict('DT6','DT6_VALFRE'))) )
					cPesoVge := StrTran(cPesoVge, '.','')
					cPesoVge := StrTran(cPesoVge, ',','.')
					(cAliasDT6)->(DbCloseArea())
					
					//Quantidade de documentos da viagem
					cQuery := " SELECT COUNT(DUD_DOC) QTDDOC "
					cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
					cQuery +=              RetSqlName("DT6") + " DT6, "
					cQuery +=              RetSqlName("DT5") + " DT5, "
					cQuery +=              RetSqlName("DUE") + " DUE, "
					cQuery +=              RetSqlName("SA1") + " SA1R,"
					cQuery +=              RetSqlName("SA1") + " SA1D "
					cQuery += " WHERE DUD.DUD_FILIAL = '"+xFilial("DUD")+"'"
					cQuery += " AND DUD.DUD_FILORI = '"+cFilOri+"'"
					cQuery += " AND DUD.DUD_VIAGEM = '"+cViagem+"'"
					cQuery += " AND DUD.DUD_STATUS <> '9' "
					cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
					cQuery += " AND DT6.DT6_FILIAL = '"+xFilial("DT6") + "'"
					cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
					cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
					cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
					cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
					cQuery += " AND DT5.DT5_FILIAL = '"+xFilial("DT5") + "'"
					cQuery += " AND DT5.DT5_FILDOC = DT6.DT6_FILDOC"
					cQuery += " AND DT5.DT5_DOC = DT6.DT6_DOC"
					cQuery += " AND DT5.DT5_SERIE = DT6.DT6_SERIE"
					cQuery += " AND DT5.D_E_L_E_T_ = ' ' "  
					cQuery += " AND DUE.DUE_FILIAL = '"+xFilial("DUE")+"'""
					cQuery += " AND DUE.DUE_DDD = DT5_DDD "
					cQuery += " AND DUE.DUE_TEL = DT5_TEL "
					cQuery += " AND DUE.D_E_L_E_T_ = ' ' "  
					cQuery += " AND SA1R.A1_FILIAL = '"+xFilial("SA1")+"'"
					cQuery += " AND SA1R.A1_COD    = DUE_CODCLI "
					cQuery += " AND SA1R.A1_LOJA   = DUE_LOJCLI "    
					cQuery += " AND SA1R.A1_TIPO <> 'X' "
					cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "  
					cQuery += " AND SA1D.A1_FILIAL = '"+xFilial("SA1")+"'"  
					cQuery += " AND SA1D.A1_COD    = DT5_CLIDES "
					cQuery += " AND SA1D.A1_LOJA   = DT5_LOJDES " 
					cQuery += " AND SA1D.A1_TIPO   <> 'X' " 
					cQuery += " AND SA1D.D_E_L_E_T_ = ' '
					
					cQuery := ChangeQuery(cQuery)
					
					cAliasDUD := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDUD,.F.,.T.) 
					nQtdDoc := (cAliasDUD)->QTDDOC
					(cAliasDUD)->(DbCloseArea()) 
					
					//Seleciona os documentos da viagem                                                                                          
					cQuery := " SELECT DUD_FILDOC, DUD_DOC, DUD_SERIE, DT6_QTDVOL, SA1R.A1_PESSOA PESSOAREM, SA1R.A1_EST ESTREM, SA1R.A1_COD_MUN COD_MUNREM, "
					cQuery += " SA1R.A1_CGC CGCREM, SA1R.A1_NOME NOMEREM, SA1R.A1_END ENDREM, SA1R.A1_BAIRRO BAIRROREM , SA1R.A1_CEP CEPREM,"
					cQuery += " SA1D.A1_PESSOA PESSOADES, SA1D.A1_EST ESTDES, SA1D.A1_COD_MUN COD_MUNDES, SA1D.A1_CGC CGCDES, SA1D.A1_NOME NOMEDES, "
					cQuery += "  SA1D.A1_END ENDDES, SA1D.A1_BAIRRO BAIRRODES, SA1D.A1_CEP CEPDES "
					cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
					cQuery +=              RetSqlName("DT6") + " DT6, "
					cQuery +=              RetSqlName("DT5") + " DT5, "
					cQuery +=              RetSqlName("DUE") + " DUE, "
					cQuery +=              RetSqlName("SA1") + " SA1R, "
					cQuery +=              RetSqlName("SA1") + " SA1D "
					cQuery += " WHERE DUD.DUD_FILIAL = '"+xFilial("DUD")+"'"
					cQuery += " AND DUD.DUD_FILORI = '"+cFilOri+"'"
					cQuery += " AND DUD.DUD_VIAGEM = '"+cViagem+"'"
					cQuery += " AND DUD.DUD_STATUS <> '9' "
					cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
					cQuery += " AND DT6.DT6_FILIAL = '"+xFilial("DT6") + "'"
					cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
					cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
					cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
					cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
					cQuery += " AND DT5.DT5_FILIAL = '"+xFilial("DT5") + "'"
					cQuery += " AND DT5.DT5_FILDOC = DT6.DT6_FILDOC"
					cQuery += " AND DT5.DT5_DOC = DT6.DT6_DOC"
					cQuery += " AND DT5.DT5_SERIE = DT6.DT6_SERIE"
					cQuery += " AND DT5.D_E_L_E_T_ = ' ' "  
					cQuery += " AND DUE.DUE_FILIAL = '"+xFilial("DUE")+"'""
					cQuery += " AND DUE.DUE_DDD = DT5_DDD "
					cQuery += " AND DUE.DUE_TEL = DT5_TEL "
					cQuery += " AND DUE.D_E_L_E_T_ = ' ' "  
					cQuery += " AND SA1R.A1_FILIAL = '"+xFilial("SA1")+"'"
					cQuery += " AND SA1R.A1_COD    = DUE_CODCLI "
					cQuery += " AND SA1R.A1_LOJA   = DUE_LOJCLI "    
					cQuery += " AND SA1R.A1_TIPO <> 'X' "
					cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "  
					cQuery += " AND SA1D.A1_FILIAL = '"+xFilial("SA1")+"'"  
					cQuery += " AND SA1D.A1_COD    = DT5_CLIDES "
					cQuery += " AND SA1D.A1_LOJA   = DT5_LOJDES " 
					cQuery += " AND SA1D.A1_TIPO   <> 'X' " 
					cQuery += " AND SA1D.D_E_L_E_T_ = ' '    
					cQuery += " ORDER BY DUD_DOC, DUD_SERIE
					cQuery := ChangeQuery(cQuery)
					
					cAliasDOC := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDOC,.F.,.T.) 
				  
				Else//Viagens de Transferencia e Entrega
					
					//Somatoria do Peso da viagem      
					cQuery := " SELECT SUM(DT6_PESO) PESO "
					cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
					cQuery +=              RetSqlName("DT6") + " DT6, "
					cQuery +=              RetSqlName("SA1") + " SA1R, "
					cQuery +=              RetSqlName("SA1") + " SA1D, "
					cQuery += " WHERE DUD.DUD_FILIAL = '" + xFilial("DUD")+"'"
					cQuery += " AND DUD.DUD_FILORI = '" + cFilOri+"'"
					cQuery += " AND DUD.DUD_VIAGEM = '" + cViagem+"'"
					cQuery += " AND DUD.DUD_STATUS <> '9' "
					cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
					cQuery += " AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
					cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
					cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
					cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
					cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
					cQuery += " AND SA1R.A1_FILIAL = '" + xFilial("SA1")+"'"  
					cQuery += " AND SA1R.A1_COD  = DT6.DT6_CLIREM "
					cQuery += " AND SA1R.A1_LOJA = DT6.DT6_LOJREM "  
					cQuery += " AND SA1R.A1_TIPO <> 'X' "
					cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "   
					cQuery += " AND SA1D.A1_FILIAL = '" + xFilial("SA1")+"'"  
					cQuery += " AND SA1D.A1_COD    = DT6.DT6_CLIDES "
					cQuery += " AND SA1D.A1_LOJA   = DT6.DT6_LOJDES "  
					cQuery += " AND SA1D.A1_TIPO <> 'X' "
					cQuery += " AND SA1D.D_E_L_E_T_ = ' ' "    
					
					cQuery := ChangeQuery(cQuery)
					
					cAliasDT6 := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDT6,.F.,.T.)
					
					cPesoVge := Iif( (cAliasDT6)->PESO == 0, '1',  AllTrim(TransForm( (cAliasDT6)->PESO, PesqPict('DT6','DT6_VALFRE'))) )
					cPesoVge := StrTran(cPesoVge, '.','')
					cPesoVge := StrTran(cPesoVge, ',','.')  
					(cAliasDT6)->(DbCloseArea())
					
					//Quantidade de documentos da viagem
					cQuery := " SELECT COUNT(DUD_DOC) QTDDOC  "
					cQuery += "   FROM " + RetSqlName("DUD") + " DUD, "
					cQuery +=              RetSqlName("DT6") + " DT6, "
					cQuery +=              RetSqlName("SA1") + " SA1R, "
					cQuery +=              RetSqlName("SA1") + " SA1D, "
					cQuery += " WHERE DUD.DUD_FILIAL = '" + xFilial("DUD")+"'"
					cQuery += " AND DUD.DUD_FILORI = '" + cFilOri+"'"
					cQuery += " AND DUD.DUD_VIAGEM = '" + cViagem+"'"
					cQuery += " AND DUD.DUD_STATUS <> '9' "
					cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
					cQuery += " AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
					cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
					cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
					cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
					cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
					cQuery += " AND SA1R.A1_FILIAL = '" + xFilial("SA1")+"'"  
					cQuery += " AND SA1R.A1_COD  = DT6.DT6_CLIREM "
					cQuery += " AND SA1R.A1_LOJA = DT6.DT6_LOJREM "  
					cQuery += " AND SA1R.A1_TIPO <> 'X' "
					cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "   
					cQuery += " AND SA1D.A1_FILIAL = '" + xFilial("SA1")+"'"  
					cQuery += " AND SA1D.A1_COD    = DT6.DT6_CLIDES "
					cQuery += " AND SA1D.A1_LOJA   = DT6.DT6_LOJDES "  
					cQuery += " AND SA1D.A1_TIPO <> 'X' "
					cQuery += " AND SA1D.D_E_L_E_T_ = ' ' "    
					
					cQuery := ChangeQuery(cQuery)
					
					cAliasDUD := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDUD,.F.,.T.) 
					nQtdDoc := (cAliasDUD)->QTDDOC
					(cAliasDUD)->(DbCloseArea()) 
					
					//Seleciona os documentos da viagem
					cQuery := " SELECT DUD_FILDOC, DUD_DOC, DUD_SERIE, DT6_QTDVOL, SA1R.A1_PESSOA PESSOAREM, SA1R.A1_EST ESTREM, SA1R.A1_COD_MUN COD_MUNREM, "
					cQuery += " SA1R.A1_CGC CGCREM, SA1R.A1_NOME NOMEREM, SA1R.A1_END ENDREM, SA1R.A1_BAIRRO BAIRROREM , SA1R.A1_CEP CEPREM,"
					cQuery += " SA1D.A1_PESSOA PESSOADES, SA1D.A1_EST ESTDES, SA1D.A1_COD_MUN COD_MUNDES, SA1D.A1_CGC CGCDES, SA1D.A1_NOME NOMEDES, "
					cQuery += " SA1D.A1_END ENDDES, SA1D.A1_BAIRRO BAIRRODES, SA1D.A1_CEP CEPDES "
					cQuery += " FROM " + RetSqlName("DUD") + " DUD, "
					cQuery +=            RetSqlName("DT6") + " DT6, "
					cQuery +=            RetSqlName("SA1") + " SA1R, "
					cQuery +=            RetSqlName("SA1") + " SA1D "
					cQuery += " WHERE DUD.DUD_FILIAL = '"+xFilial("DUD")+"'"
					cQuery += " AND DUD.DUD_FILORI = '"+cFilOri+"'"
					cQuery += " AND DUD.DUD_VIAGEM = '"+cViagem+"'"
					cQuery += " AND DUD.DUD_STATUS <> '9' "
					cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
					cQuery += " AND DT6.DT6_FILIAL = '"+xFilial("DT6") + "'"
					cQuery += " AND DT6.DT6_FILDOC = DUD.DUD_FILDOC"
					cQuery += " AND DT6.DT6_DOC = DUD.DUD_DOC"
					cQuery += " AND DT6.DT6_SERIE = DUD.DUD_SERIE"
					cQuery += " AND DT6.D_E_L_E_T_ = ' ' "
					cQuery += " AND SA1R.A1_FILIAL = '"+xFilial("SA1")+"'"
					cQuery += " AND SA1R.A1_COD    = DT6.DT6_CLIREM "
					cQuery += " AND SA1R.A1_LOJA   = DT6.DT6_LOJREM "    
					cQuery += " AND SA1R.A1_TIPO <> 'X' "
					cQuery += " AND SA1R.D_E_L_E_T_ = ' ' "  
					cQuery += " AND SA1D.A1_FILIAL = '"+xFilial("SA1")+"'"  
					cQuery += " AND SA1D.A1_COD    = DT6.DT6_CLIDES "
					cQuery += " AND SA1D.A1_LOJA   = DT6.DT6_LOJDES " 
					cQuery += " AND SA1D.A1_TIPO   <> 'X' " 
					cQuery += " AND SA1D.D_E_L_E_T_ = ' '    
					cQuery += " ORDER BY DUD_DOC, DUD_SERIE
					cQuery := ChangeQuery(cQuery)
					
					cAliasDOC := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDOC,.F.,.T.) 
				EndIf		
				
				If !lEstorno .Or. cParFil+cParVge != cFilOri+cViagem 

					If Empty(nCont)
						AAdd (aFieldsDoc,{'viagem.carga.peso', cPesoVge })  //Peso da viagem
						AAdd (aFieldsDoc,{'viagem.documento.qtde', Iif(nQtdDoc == 0, '1', AllTrim(Str(nQtdDoc)) )})//Quantidade de doctos.
					Else
						nAux := aScan(aFieldsDoc,{|x| x[1] == 'viagem.carga.peso'})  //Peso da viagem
						aFieldsDoc[nAux][2] := AllTrim(Str( Val(aFieldsDoc[nAux][2])+Val(cPesoVge) )) 
	
						nAux := aScan(aFieldsDoc,{|x| x[1] == 'viagem.documento.qtde'})  //Quantidade de doctos.
						aFieldsDoc[nAux][2] := AllTrim(Str( Val(aFieldsDoc[nAux][2])+Max(1,nQtdDoc) )) 
					EndIf

					If nQtdDoc > 0   
						(cAliasDOC)->(dbGoTop()) 
						
						While (cAliasDOC)->(!Eof())
					
							nCont++
									
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.tipo', cTipDoc})//Se Coleta = 11 -ordem de coleta  se transferencia ou entrega = 5=conhecimento
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.numero',  AllTrim((cAliasDOC)->DUD_FILDOC)+"-"+AllTrim((cAliasDOC)->DUD_DOC)})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.serie', AllTrim((cAliasDOC)->DUD_SERIE)})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.quantidade', AllTrim(cValToChar((cAliasDOC)->DT6_QTDVOL))})
							
							//Informacoes do Remetente
							cTpPessoa := Iif((cAliasDOC)->PESSOAREM=="F", '2', '1')
					  		cCodMun   := TMS120CDUF((cAliasDOC)->ESTREM, '1') + AllTrim((cAliasDOC)->COD_MUNREM)
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal.qtde', '2'})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.tipo', '1'})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.documento.tipo', AllTrim(cTpPessoa)})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.documento.numero', AllTrim((cAliasDOC)->CGCREM)})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.nome', SubStr(AllTrim((cAliasDOC)->NOMEREM),1,40)})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.logradouro', SubStr(AllTrim((cAliasDOC)->ENDREM),1,40)})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.numero', '01'})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.bairro', Substr(AllTrim((cAliasDOC)->BAIRROREM),1,30) })
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.cidade.ibge', AllTrim(cCodMun)})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.cep', AllTrim((cAliasDOC)->CEPREM)})
									
							//Informacoes do Destinatario  
							cTpPessoa := Iif((cAliasDOC)->PESSOADES=="F", '2', '1')
							cCodMun   := 	TMS120CDUF((cAliasDOC)->ESTDES, '1') + AllTrim((cAliasDOC)->COD_MUNDES)
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.tipo', '2'})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.documento.tipo', AllTrim(cTpPessoa) })
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.documento.numero', AllTrim((cAliasDOC)->CGCDES)})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.nome', SubStr(AllTrim((cAliasDOC)->NOMEDES),1,40) })
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.logradouro', SubStr(AllTrim((cAliasDOC)->ENDDES),1,40) })
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.numero', '01'})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.bairro', SubStr(AllTrim((cAliasDOC)->BAIRRODES),1,40) })
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.cidade.ibge', AllTrim(cCodMun)})
							AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.cep', AllTrim((cAliasDOC)->CEPDES)})
						
							(cAliasDOC)->(DbSkip())
						EndDo 
					Else   //Viagem vazia ou viagem sem informacao dos documentos.
						nCont++
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.tipo', '5'})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.numero',  'Nao Declarado'}) 
						
						//Informacoes da Transportadora
						cCodMun   := AllTrim(SM0->M0_CODMUN)
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal.qtde', '2'})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.tipo', '1'})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.documento.tipo', '1'})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.documento.numero', AllTrim(SM0->M0_CGC)})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.nome', SubStr(AllTrim(SM0->M0_NOMECOM),1,40)})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.logradouro', SubStr(AllTrim(SM0->M0_ENDCOB),1,40)})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.numero', '01'})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.bairro', Substr(AllTrim(SM0->M0_BAIRCOB),1,30) })
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.cidade.ibge', AllTrim(cCodMun)})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal1.endereco.cep', AllTrim(SM0->M0_CEPCOB)})
								
						
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.tipo', '2'})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.documento.tipo', '1' })
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.documento.numero', AllTrim(SM0->M0_CGC)})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.nome', SubStr(AllTrim(SM0->M0_NOMECOM),1,40) })
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.logradouro', SubStr(AllTrim(SM0->M0_ENDCOB),1,40) })
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.numero', '01'})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.bairro', SubStr(AllTrim(SM0->M0_BAIRCOB),1,40) })
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.cidade.ibge', AllTrim(cCodMun)})
						AAdd (aFieldsDoc,{'viagem.documento'+cValToChar(nCont)+'.pessoafiscal2.endereco.cep', AllTrim(SM0->M0_CEPCOB)})
					EndIf	
				EndIf	
				(cAliasDOC)->(DbCloseArea())
	
				nAdiFre := 0
				DTR->(dbGoTo(nRecDTR))
				nAdiFre := PamAdiFre(cFilOri, cViagem, DTR->DTR_CODVEI, .F. )
				
				nValBru += nAdiFre  
				If cParFil+cParVge == cFilOri+cViagem .And. nAdiFre > 0
					//-- Quando há taxas bancárias na primeira parcela, não a exclui. Apenas se for a parcela com valor mínimo (R$ 1,00).
				 	If lEstorno 
						aFieldsVlr := {}
						AAdd (aFieldsVlr,{'viagem.contratante.documento.numero'	, aRetCNPJ[1]   } )
						AAdd (aFieldsVlr,{'viagem.unidade.documento.tipo'		, aRetCNPJ[2]   } )
						AAdd (aFieldsVlr,{'viagem.unidade.documento.numero'		, aRetCNPJ[3]   } )
						AAdd (aFieldsVlr,{'viagem.antt.ciot.numero'				, AllTrim(cCIOT)} )
				 		
						AAdd (aFieldsVlr,{'viagem.parcela.qtde'					, '1' 			} )
						AAdd (aFieldsVlr,{'viagem.parcela1.numero.cliente'		, cParAdi		} )
						AAdd (aFieldsVlr,{'viagem.parcela1.status.id'			, '4' 			} ) //--Parcela Excluída
				 	ElseIf !lEstorno
					 	//--Inicia montagem do array de campos para Inclusão de parcelas
						aFieldsVlr := {}
						AAdd (aFieldsVlr,{'viagem.contratante.documento.numero'	, aRetCNPJ[1]   } )
						AAdd (aFieldsVlr,{'viagem.unidade.documento.tipo'		, aRetCNPJ[2]   } )
						AAdd (aFieldsVlr,{'viagem.unidade.documento.numero'		, aRetCNPJ[3]   } )
						AAdd (aFieldsVlr,{'viagem.antt.ciot.numero'				, AllTrim(cCIOT)} )

						AAdd (aFieldsVlr,{'viagem.parcela.qtde', AllTrim(Str(++nParcela))})
						AAdd (aFieldsVlr,{'viagem.parcela'+AllTrim(Str(nParcela))+'.efetivacao.tipo', '2'})//Efetivacao automatica
						AAdd (aFieldsVlr,{'viagem.parcela'+AllTrim(Str(nParcela))+'.valor', StrTran( AllTrim(TransForm( nAdiFre , '@E 999999999.99')), ',','.' )})
			
						If !Empty(DTR->DTR_CIOT)
							AAdd (aFieldsVlr,{'viagem.parcela'+AllTrim(Str(nParcela))+'.subtipo', '1'}) //1=Adiantamento
							AAdd (aFieldsVlr,{'viagem.parcela'+AllTrim(Str(nParcela))+'.status.id', '1'})//Pendente
							AAdd (aFieldsVlr,{'viagem.parcela'+AllTrim(Str(nParcela))+'.data', SubStr(DtoS(dDataBase),7,2) + '/' + SubStr(DtoS(dDataBase),5,2) + '/' + SubStr(DtoS(dDataBase),1,4)})
							AAdd (aFieldsVlr,{'viagem.parcela'+AllTrim(Str(nParcela))+'.favorecido.tipo.id', IIf(nQtdFav > 1,'2','1')})//Se existir favorecido manda a parcela para o subcontratante.
						Else
							AAdd (aFieldsVlr,{'viagem.parcela'+AllTrim(Str(nParcela))+'.subtipo', '1'}) //1=Adiantamento
							AAdd (aFieldsVlr,{'viagem.parcela'+AllTrim(Str(nParcela))+'.data', SubStr(DtoS(dDataBase),7,2) + '/' + SubStr(DtoS(dDataBase),5,2) + '/' + SubStr(DtoS(dDataBase),1,4)})
						EndIf
						AAdd (aFieldsVlr,{'viagem.parcela'+AllTrim(Str(nParcela))+'.numero.cliente',  cParAdi})//Adiantamento
						
						If DUP->(FieldPos('DUP_QTDSAQ')>0)
							cCodBan	:= PamCodBan(DUP->DUP_CODMOT, AllTrim(DUP->DUP_IDOPE))
							nTxAdBan:= PamTaxTot(cCodBan, DUP->DUP_QTDSAQ, DUP->DUP_QTDTRA)
						EndIf
						
						AAdd (aFieldsVlr,{'viagem.frete.valor.bruto', StrTran( AllTrim(TransForm( nValBru + nTxAdBan , '@E 999999999.99')), ',','.' )})
						
					EndIf
				EndIf
			EndIf
			DTR->(dbGoTo(nRecDTR))
		
			If lRet .And. (cAliasDTR)->(Eof())

				//-- Quando estorna a única viagem do CIOT por período, exclui-se o contrato
				If 	lEstorno .And. lExcContr
					lRet := PamExcCtr(cParFil, cParVge, aRetCNPJ) 
				Else
				    //-- Inclusão dos doctos no CIOT
					If (lRet := PamAltCtWs(aFieldsDoc, @aRet, cIdCli)) //Chamada da Função - Inclusão de doctos)
						If !Empty(aFieldsVlr)
							If !lEstorno 
								//-- Inclusão das parcelas no CIOT
								lRet := PamAltVrWs(aFieldsVlr, @aRet, cIdCli)  //Chamada da Função - Inclusão de parcelas
							Else
								//Chama a rotina que consulta a parcela da viagem
								nRetParc := PamConParc(cFilOri, cViagem, aRetCNPJ, cParAdi )
								
								//-- Exclusão de parcela de adiantamento
								If nRetParc == 1 .Or. nRetParc == 3   //Parcela pendente ou bloqueada.
									lRet := PamAltStPa(aFieldsVlr)
								ElseIf nRetParc != 0 .And. nRetParc != 4 //Nao encontrou parcela. ou está excluida
									Help('',1,'TMSPAM014',,,3,0) //"Parcela ja efetivada no sistema", " Pamcard, estorno da liberação","do contrato não permitida."
									lRet := .F.
								EndIf
							EndIf
						EndIf					
					EndIf					
				EndIf
				//-- Se houver valor de pedágio, trata-o em novas viagens					
				If lRet .And. DTR->DTR_VALPDG > 0
					
					If !lEstorno .And. DUP->DUP_TPSPDG == '5' //Pedagio pago pelo sistema Pamcard
						//-- Para CIOT por período, o valor do pedágio será lançado em outra viagem na pamcard, por limitações do sistema da Pamcard
						lRet := PamIncViag(cFilOri, cViagem, aRetCNPJ, .T.)
						
					ElseIf lEstorno .And. DTQ->(FieldPos("DTQ_IDPDG")) > 0 .And. !Empty(DTQ->DTQ_IDPDG)
						//-- Para estorno de viagem em CIOT por período
						lRet := PamExcVge(cFilOri, cViagem, aRetCNPJ)
					EndIf
				EndIf

				If lRet
					//-- Quando estorna a única viagem do CIOT por período, cancela o CIOT
					If 	lEstorno .And. lExcContr
						DJL->(DbSetOrder(1)) //-- DJL_FILIAL+DJL_CIOT+DJL_CODVEI
						If DJL->(DbSeek(xFilial("DJL")+cCIOT+DTR->DTR_CODVEI))
							RecLock("DJL",.F.)
							DJL->DJL_STATUS := "9" //--Cancelado
							MsUnLock()
						EndIf
					EndIf
					
					RecLock('DTR',.F.)			
					DTR->DTR_CIOT   := Iif(lEstorno,"",cCIOT)		
					MsUnLock()

					DTQ->(dbGoTo(nRecDTQ))
					RecLock('DTQ',.F.)
					DTQ->DTQ_IDOPE  := Iif(lEstorno,"",cIdOpe) //Retorno do Sistema Pamcard  - viagem.id
					If DTQ->(FieldPos("DTQ_IDCLI")) > 0
						DTQ->DTQ_IDCLI := Iif(lEstorno,"",cIdCli)  //Retorno do Sistema Pamcard  - viagem.id.cliente
					EndIf
					If lEstorno .And. DTR->DTR_VALPDG > 0 .And. DTQ->(FieldPos("DTQ_IDPDG")) > 0 .And. !Empty(DTQ->DTQ_IDPDG)
					 	DTQ->DTQ_IDPDG := "" //CIOT por período => Campo que guarda a viagem com o Vr. do Pedágio
					EndIf
					
					MsUnLock()
				EndIf
			EndIf
		EndIf
	EndIf

 	If (cAliasDTR)->(!Eof())
 		(cAliasDTR)->(DbSkip())
 	Else
 		cParVge := cParFil := ""
 	EndIf
EndDo
(cAliasDTR)->(DbCloseArea())

RestArea(aAreaDTR)
RestArea(aAreaDUP)
RestArea(aAreaDA3)
RestArea(aAreaSA2)
RestArea(aAreaDTQ)
Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamAltCtWs ³Autor: ³ Daniel Carlos Leme     ³Data: ³17/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Altera Contrato de Frete no Sistema Pamcard		  	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamAltCtWs() 		                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamAltCtWs(aFields, aRet, cIdCli)
Local nCount   := 1
Local nCount2  := 2
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet     := .T.
Local aMsgErr  := {}

Default cIdCli := ""

If Empty(cIdCli)
	cIdCli := PamDtHora()
EndIf

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'UpdateFreightContract'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[1]:ckey := 'viagem.id.cliente'
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[1]:cvalue:= cIdCli
	aRet[3] := cIdCli
			
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue:= aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			
			For nCount := 1 To Len(oObjPam:oWSResponseTo:oReturn:oFieldTo) 
				If oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cKey == 'viagem.id' 
					aRet[2] := oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cValue
	            ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cKey == 'viagem.antt.ciot.numero' 
	            	aRet[1] := oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cValue
				EndIf	
			Next nCount
			lRet := .T.
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			lRet := .F.
		EndIf
	Else
		aMsgErr := TMSErrOper('02',, '2') 
		Help("",1, "TMSPAM003",, STR0011,4,0)//"Verifique se as informacoes no cadastro da operadora estão corretas."
		lRet := .F.
	EndIf
EndIf

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamAltVrWs ³Autor: ³ Daniel Carlos Leme     ³Data: ³17/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Altera Valores no CIOT por periodo no sistema Pamcard         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamAltVrWs() 		                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamAltVrWs(aFields, aRet, cIdCli)
Local nCount   := 1
Local nCount2  := 2
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet     := .T.
Local aMsgErr  := {}

Default cIdCli := ""

If Empty(cIdCli)
	cIdCli := PamDtHora()
EndIf

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'UpdateValuesFreightContract'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[1]:ckey := 'viagem.id.cliente'
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[1]:cvalue:= cIdCli
	aRet[3] := cIdCli
			
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue:= aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			
			For nCount := 1 To Len(oObjPam:oWSResponseTo:oReturn:oFieldTo) 
				If oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cKey == 'viagem.id' 
					aRet[2] := oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cValue
	            ElseIf oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cKey == 'viagem.antt.ciot.numero' 
	            	aRet[1] := oObjPam:oWSResponseTo:oReturn:oFieldTo[nCount]:cValue
				EndIf	
			Next nCount
			lRet := .T.
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			lRet := .F.
		EndIf
	Else
		aMsgErr := TMSErrOper('02',, '2') 
		Help("",1, "TMSPAM003",, STR0011,4,0)//"Verifique se as informacoes no cadastro da operadora estão corretas."
		lRet := .F.
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamIdAdto  ³Autor: ³ Daniel Carlos Leme     ³Data: ³17/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Retorna o IDCNAB do adiantamento da viagem                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamIdAdto() 		                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamIdAdto()
Local aAreas	 := {DEG->(GetArea()),GetArea()}
Local cPrefixo 	 := TMA250GerPrf(DTR->DTR_FILORI)
Local cTipAdtoPA := Padr( "PA", Len( SE2->E2_TIPO ) )
Local cParcela 	 := ''
Local cRet		 := '1'
Local cAliasQry,cQuery

DEG->(DbSetOrder(1)) //-- DEG_FILIAL+DEG_CODOPE
If DEG->(MsSeek(xFilial('DEG')+DTR->DTR_CODOPE))

	cAliasQry  := GetNextAlias()
	cQuery := " SELECT E2_IDCNAB "
	cQuery += "   FROM " + RetSqlName("SE2") + " SE2 "
	cQuery += "   JOIN " + RetSqlName("SE5") + " SE5 "
	cQuery += "      ON SE5.E5_FILIAL       = SE2.E2_FILIAL "
	cQuery += "     AND SE5.E5_PREFIXO      = SE2.E2_PREFIXO "
	cQuery += "     AND SE5.E5_NUMERO       = SE2.E2_NUM "
	cQuery += "     AND SE5.E5_TIPO         = SE2.E2_TIPO "
	cQuery += "     AND SE5.E5_PARCELA      = SE2.E2_PARCELA "
	cQuery += "     AND SE5.E5_BANCO        = '" + DEG->DEG_BANCO 	+ "'"
	cQuery += "     AND SE5.E5_AGENCIA      = '" + DEG->DEG_AGENCI 	+ "'"
	cQuery += "     AND SE5.E5_CONTA        = '" + DEG->DEG_NUMCON 	+ "'"
	cQuery += "     AND SE5.D_E_L_E_T_      = ' ' "
	cQuery += "   WHERE SE2.E2_FILIAL       = '" + xFilial("SE2") 	+ "'"
	cQuery += "     AND SE2.E2_PREFIXO      = '" + cPrefixo 		+ "'"
	cQuery += "     AND SE2.E2_NUM          = '" + DTR->DTR_VIAGEM 	+ "'"            
	cQuery += "     AND SE2.E2_TIPO         = '" + cTipAdtoPA		+ "'"
	cQuery += "     AND SE2.E2_FORNECE      = '" + DTR->DTR_CREADI 	+ "'"
	cQuery += "     AND SE2.E2_LOJA         = '" + DTR->DTR_LOJCRE 	+ "'"
	cQuery += "     AND SE2.D_E_L_E_T_      = ' ' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	If (cAliasQry)->(!Eof()) .And. !Empty((cAliasQry)->E2_IDCNAB)
		cRet := (cAliasQry)->E2_IDCNAB
	EndIf

	(cAliasQry)->( dbCloseArea() )
EndIf

aEval(aAreas,{|xArea| RestArea(xArea)})
Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamVgsCiot ³Autor: ³ Daniel Carlos Leme     ³Data: ³17/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Retorna array com viagens utilizando um CIOT                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamVgsCiot() 		                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamVgsCiot(cCiot)
Local aRet  := {}
Local aArea := GetArea()

Local cAliasQry, cQuery 

cAliasQry := GetNextAlias()
cQuery := " SELECT DTR_FILORI, DTR_VIAGEM "
cQuery += " FROM " + RetSqlName("DTR")
cQuery += " WHERE DTR_FILIAL = '" + xFilial("DTR") + "'"
cQuery += "   AND D_E_L_E_T_ = ' '"
cQuery += "   AND DTR_CIOT   = '" + cCiot + "'"
cQuery += " GROUP BY DTR_FILORI, DTR_VIAGEM "
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
Do While (cAliasQry)->(!Eof())
	aAdd(aRet,{(cAliasQry)->DTR_FILORI,(cAliasQry)->DTR_VIAGEM})
	(cAliasQry)->(DbSkip())
EndDo
(cAliasQry)->(dbCloseArea())
RestArea(aArea)
Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamEncCIOT ³Autor: ³ Daniel Carlos Leme     ³Data: ³17/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Chama o WS para encerramento do CIOT por Periodo              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamEncCIOT() 		                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamEncCiot(cCiot,cCodVei)
Local lRet         := .T.
Local aFields      := {}
Local aRetWs       := Array(3)
Local aAreaDTR     := DTR->(GetArea())
Local aArea        := GetArea()
Local aViagens     := PamVgsCiot(cCiot)
Local nValBru      := 0
Local nI,cAliasQry,cQuery,aParCTC

If (lRet := !Empty(aViagens))
	For nI := 1 To Len(aViagens)
		cAliasQry := GetNextAlias()
		cQuery := " SELECT R_E_C_N_O_ NREG "
		cQuery += " FROM " + RetSqlName("DTY")
		cQuery += " WHERE DTY_FILIAL = '" + xFilial("DTY") + "'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery += "   AND DTY_FILORI = '" + aViagens[nI][1] + "'"
		cQuery += "   AND DTY_VIAGEM = '" + aViagens[nI][2] + "'"
	
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		lRet := (cAliasQry)->(!Eof())
		
		Do While lRet .And. (cAliasQry)->(!Eof())
			DTY->(dbGoto((cAliasQry)->NREG))
			lRet := DTY->(DTY_STATUS=='4' .Or. (Empty(DTY_STATUS) .And. !Empty(DTY_NUMPC))) .Or.; //-- "Contrato Quitado com Ped. Compra"
			        DTY->(DTY_STATUS=='5')
			(cAliasQry)->(DbSkip())
		EndDo
		(cAliasQry)->(dbCloseArea())
		
		If !lRet
			Exit
		EndIf
	Next nI 
EndIf

If lRet
	aRetCNPJ   := PamCNPJEmp("02", cFilAnt) //Função para obter CNPJ da contrante e filial  
	
	aFields := {}
	AAdd (aFields,{'viagem.contratante.documento.numero', aRetCNPJ[1]    } )
	AAdd (aFields,{'viagem.unidade.documento.tipo'      , aRetCNPJ[2]    } )
	AAdd (aFields,{'viagem.unidade.documento.numero'    , aRetCNPJ[3]    } )
	AAdd (aFields,{'viagem.antt.ciot.numero'            , AllTrim(cCiot) } )
	AAdd (aFields,{'viagem.frete.item.qtde'             , '0'            } )
	
	aParCTC := PamGetParc(aViagens[1][1], aViagens[1][2], aRetCNPJ, Posicione("DTQ",2,xFilial("DTQ")+aViagens[1][1]+aViagens[1][2],"DTQ_IDOPE"), 2)
	aEval(aParCTC,{|x| nValBru += x[2] })
	AAdd (aFields,{'viagem.frete.valor.bruto'           , StrTran( AllTrim(TransForm( nValBru, '@E 999999999.99')), ',','.' )})

	If (lRet := PamEncWs(aFields,aRetWs))
		DJL->(DbSetOrder(1)) //-- DJL_FILIAL+DJL_CIOT+DJL_CODVEI
		If DJL->(DbSeek(xFilial("DJL")+cCiot+cCodVei))
			RecLock("DJL",.F.)
			DJL->DJL_STATUS := "3" //--Encerrado
			MsUnLock()
		EndIf
	EndIf
Else
	Help("",1, "TMSPAM003",, STR0020,4,0)//-- "O CIOT não pode ser encerrado. Verifique se todas as viagens estão com contrato quitado"
EndIf	

RestArea(aAreaDTR)
RestArea(aArea)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamEncWs   ³Autor: ³ Daniel Carlos Leme     ³Data: ³17/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Altera Valores no CIOT por periodo no sistema Pamcard         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamAltVrWs() 		                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamEncWs(aFields, aRet)
Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet     := .T.
Local aMsgErr  := {}

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'CloseFreightContract'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue:= aFields[nCount][2]
			nCount2++
		EndIf
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			lRet := .T.
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			lRet := .F.
		EndIf
	Else
		Help("",1, "TMSPAM003",, STR0011,4,0)//"Verifique se as informacoes no cadastro da operadora estão corretas."
		lRet := .F.
	EndIf
EndIf

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³PamInsParc   ³Autor: ³ Paulo H C  Cardoso   ³Data: ³24/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Insere novas parcelas                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³PamInsParc(aFields)	                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMS			                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PamInsParc(aFields)
Local nCount   := 1
Local nCount2  := 1
Local oObjPam
Local cRetCert := '' //Certificado Digital
Local lRet

lRet := PamCertDig('02', @cRetCert)

If lRet
	oObjPam := WSWSPamcardDocumentService():New()
	oObjPam:oWSarg0:ccertificate := cRetCert
	oObjPam:oWSarg0:ccontext := 'InsertParcel'
	oObjPam:_URL := PamUrlWs()
	oObjPam:oWSarg0:oFieldTOs := WSPamcardDocumentService_ArrayOf_tns1_FieldTO():New()
	
	For nCount := 1 To Len(aFields)
		
		If !Empty(aFields[nCount][2])
			AAdd(oObjPam:oWSarg0:oFieldTOs:oFieldTo , WSPamcardDocumentService_FieldTO():New())
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:ckey := aFields[nCount][1]
			oObjPam:oWSarg0:oFieldTOs:oFieldTo[nCount2]:cvalue := aFields[nCount][2]
			nCount2++
		EndIf
		
	Next nCount
	
	WsdlDbgLevel(3)
	
	If oObjPam:execute()
		If oObjPam:oWSResponseTo:oReturn:oFieldTo[1]:cValue == "0"
			lRet := .T.
		Else
			Help("",1, "TMSPAM003",, oObjPam:oWSresponseTO:oReturn:oFieldTo[2]:cValue,4,0)
			lRet := .F.
		EndIf
	Else
		lRet := .F.
	EndIf
EndIf

Return lRet
