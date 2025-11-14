// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 03     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "PROTHEUS.Ch"
#Include "OFIIA460.CH"

/*/
ANTIGO M_ACMODSC
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIIA460 ³ Autor ³Renata Ferrante Marteli| Data ³ 08/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz cadastro dos modelos vindos da Scania (n marcas)       ³±±
±±³          ³ Assunto ENVMOD - EBA                                       ³±±
±±³          ³ ID MODELO(6)MARCA(20)MODELO REDUZIDO(50)MODELO COMPLETO(50)³±±
±±³          ³ POTENCIA(20)TRACAO(10)CMT(9)PBT(9)DESTINO CHASSI(20)       ³±±
±±³          ³ CLASSIFICACAO MODELO(20)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rafael Gonc ³18/11/10³      ³ Passado para projeto                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Sugestoes 28/10/2010

Criar um programa que de a opcao de marcar qual registro sera gravado no VV2

Criar uma tavela VL? que nao pode ser apagada, onde sempre vai gravando os arquivos que chegam verificando a existencia. - oK Rafael

Apagar arquivo importado da Scania - Ok Rafael
OBS1 := Hoje e gravado no VV2_CODFAB, correto criar cpo no VC3,VC3_IDMOD, pois essa info e usada no envio do CDB na parte de frota
Seria necessario criar no VC3 cpo VC3_3EIXO (S/N) pelo mesmo motivo   - OK rafael

O caminho para pegar os arquivos deve ter mais uma pasta formada pela empresa e filial - ok Rafael

estes 2 campos vao ser utilizados no m_exccdb

o VL2 que sera transformado em vl? é usado numa consulta do campo vv2_codfab que a renata sugera usar no vc3 (cadastro de frota) - OK rafael

*/
Function OFIIA460()
Local aSM0 := FWArrFilAtu(cEmpAnt,cFilAnt) // Filial Origem (Filial logada)
Private cEmpFil := ALLTRIM(aSM0[1])+ALLTRIM(aSM0[2])

If !MsgYesNo(STR0001)
	Return
Endif

aFiles := {}
aSize := {}
aVetCampos:={}

FM_Direct("\INT\IMP\MOD\"+cEmpFil+"\",.f.,.T.)

ADIR("\INT\IMP\MOD\"+cEmpFil+"\*.*",aFiles,aSize)

cNomArq := "\INT\IMP\MOD\"+cEmpFil+"\*.*"

if Len(aSize)== 0
	// nao tem arquivos para importar
	MsgStop(STR0002,STR0003)
	return
endif

///////////////////////////////////////////////////////////////////////////
//          C r i a     A r q u i v o    d e    T r a b a l h o          //
///////////////////////////////////////////////////////////////////////////
aadd(aVetCampos,{ "TRB_LINHA" , "C" , 260 , 0 })     //  Linha Texto  //
///////////////////////////////////////////////////////////////////////////

cArqTra := CriaTrab(aVetCampos, .T.)
DbUseArea( .T.,, cArqTra, "TRB", .F. , .F. )    // 5o.PARAM .F. -> exclusivo


// Vamos chamar uma nova funcao para utilizar a regua
Processa ({ || FS_GRAVAMD()})

return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M_GRAVAMD³ Autor ³ Renata                ³ Data ³ 26/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava os codigos de modelo fabrica                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Static Function FS_GRAVAMD()
//variaveis controle de janela
Local aObjects := {} , aPosObj := {} , aPosObjApon := {} , aInfo := {}
Local aSizeAut := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nCntTam := 0
//Local nTam := 0
////////////////////////////////////////////////////////////////////////////////////////////
Local i := 1
Local oOk        := LoadBitmap( GetResources(), "LBOK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO" )
Private cDesMar := space(20)
Private cCodMar := space(3)
Private aDesMar := {}
Private aImpMod := {}
Private lCliFor := .f.

DbSelectArea("TRB")
ZAP
IncProc(STR0004)
for i := 1 to len(aFiles)
	cFile :="\INT\IMP\MOD\"+cEmpFil+"\"+aFiles[i]
	Append From &cFile sdf
	dele file(cFile)
next

nTotIte := 0


DBSelectArea("TRB")

IncProc(STR0005)
Count to nTotIte for !EOF()

//VERIFICAR SE EXISTE DESCRICAO DE MODELO SEM CADASTRO RELACIONADO NA TABELA VL3
ProcRegua(NTotIte)
nCont := 0
cTotIte := Alltrim(Transform(nTotIte,"@E 999999999"))
DBSelectArea("TRB")
DBGoTop()
while !eof()
	nCont ++
	if nCont % 100 == 0
		IncProc(STR0006+Alltrim(Transform(nCont,"@E 999999999"))+"/"+cTotIte)
	Endif
	if Left(TRB->TRB_LINHA,3)== "EBA"
		If aScan(aDesMar,{|x| x[1] == SUBS(TRB->TRB_LINHA,16,20) }) <= 0
			DbSelectArea("VL3")
			DbSetOrder(1)
			If !DbSeek(xFilial("VL3")+SUBS(TRB->TRB_LINHA,16,20))
				AAdd( aDesMar, { SUBS(TRB->TRB_LINHA,16,20) } ) //Descricao da marca
			EndIF
		EndIF
	EndIF
	DBSelectArea("TRB")
	DBSkip()
Enddo

If Len(aDesMar)>0 //existe descricao de marcar sem marca relacionada para importacao
	If MsgYesNo(STR0007,STR0008)
		//criar janela para cadastro
		
		// Configura os tamanhos dos objetos
		aObjects := {}
		AAdd( aObjects, { 000, 030 , .T. , .F. } )//cabecalho
		AAdd( aObjects, { 000, 000 , .T. , .T. } )//listbox
		//AAdd( aObjects, { 000, 022 , .T. , .F. } )//rodape
		//AAdd( aObjects, { 1, 10, .T. , .T. } )
		//AAdd( aObjects, { 10, 10, .T. , .F. } )
		//tamanho para resolucao 1024*768
		/*aSizeAut[1]:= 0
		aSizeAut[2]:= 12  //se usa toolbar = 12 se nao 0
		aSizeAut[3]:= 508
		aSizeAut[4]:= 279
		aSizeAut[5]:= 1016
		aSizeAut[6]:= 572
		aSizeAut[7]:= 17*/
		
		// Fator de reducao de 80%
		for nCntTam := 1 to Len(aSizeAut)
			aSizeAut[nCntTam] := INT(aSizeAut[nCntTam] * 0.8)
		next
		
		aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
		aPos  := MsObjSize (aInfo, aObjects,.F.)
		
		
		DEFINE MSDIALOG oDlg1 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE STR0009 OF oMainWnd PIXEL
		
		@ aPos[1,1]+006,aPos[1,2]+005 SAY STR0010 SIZE 60,20 OF oDlg1 PIXEL COLOR CLR_BLUE
		@ aPos[1,1]+012,aPos[1,2]+005 MSGET oDesMar VAR cDesMar  PICTURE "@!" SIZE 60,08 OF oDlg1 PIXEL COLOR CLR_HBLUE when .f.
		
		@ aPos[1,1]+006,aPos[1,2]+069 SAY STR0011 SIZE 50,20 OF oDlg1 PIXEL COLOR CLR_BLUE
		@ aPos[1,1]+012,aPos[1,2]+069 MSGET oCodMar VAR cCodMar  PICTURE "@!" VALID (VAZIO() .OR. FG_Seek("VE1","cCodMar",1,.f.)) F3 'VE1' SIZE 20,08 OF oDlg1 PIXEL COLOR CLR_HBLUE
		
		@ aPos[1,1]+012,aPos[1,2]+100 BUTTON STR0012 SIZE 35,11 ACTION FS_GRAMOD( ) OF oDlg1 PIXEL //Gravar
		@ aPos[1,1]+012,aPos[1,2]+150 BUTTON STR0013 SIZE 35,11 ACTION FS_LIMPT( )  OF oDlg1 PIXEL //Limpar
		
		@ aPos[2,1]+002,aPos[2,2]+001 LISTBOX oLbx1 FIELDS HEADER OemToAnsi(STR0014) COLSIZES 50 SIZE aPos[2,4]-aPos[2,2], aPos[2,3]-aPos[2,1]-14 OF oDlg1 PIXEL ON DBLCLICK FS_SELDES(olbx1:nAt)
		oLbx1:SetArray(aDesMar)
		oLbx1:bLine := { || {  aDesMar[oLbx1:nAt,1]}}
		
		ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1, {|| oDlg1:End() } , {|| oDlg1:End() }) CENTER
		
	EndIf
Endif


ProcRegua(NTotIte)
nCont := 0
cTotIte := Alltrim(Transform(nTotIte,"@E 999999999"))
DBSelectArea("TRB")
DBGoTop()
while !eof()
	nCont ++
	if nCont % 100 == 0
		IncProc(STR0015+Alltrim(Transform(nCont,"@E 999999999"))+"/"+cTotIte)
	endif
	if Left(TRB->TRB_LINHA,3)== "EBA"
		DbSelectArea("VL3")
		DbSetOrder(1)
		DbSeek(xFilial("VL3")+ SUBS(TRB->TRB_LINHA,16,20))
		
		DBSelectArea("VL2")//Passar a gravar numa VL?
		DbSetORder(1)
		if !dbseek(xfilial("VL2") + left(VL3->VL3_CODMAR+space(len(VL2->VL2_MARCA)),len(VL2->VL2_MARCA)) + SUBS(TRB->TRB_LINHA,39,50))
			reclock("VL2",.t.)
			VL2_FILIAL  := xFILIAL("VL2")
			VL2_CODMOD	:= SUBS(TRB->TRB_LINHA,7,6)  	   		//OBS1 NO INICIO DO PRW
			
			VL2_MARCA 	:= Iif(!Empty(VL3->VL3_CODMAR),VL3->VL3_CODMAR,"")                 //CODIGO DA MARCA.
			//VL2_MARCA 	:=  SUBS(TRB->TRB_LINHA,16,20)
			VL2_MODELO	:= SUBS(TRB->TRB_LINHA,39,50) 	   		//VV2 CAMPO C/ 30
			VL2_DESMOD  := SUBS(TRB->TRB_LINHA,92,50)	   		//VV2 CAMPO C/ 30
			VL2_POTENC  := VAL(SUBS(TRB->TRB_LINHA,145,18))	//VERIFICAR SE SERAO GRAVADOS NO VV2
			VL2_TRACAO  := SUBS(TRB->TRB_LINHA,168,10)	   		//VERIFICAR SE SERAO GRAVADOS NO VV2
			VL2_CMT     := VAL(SUBS(TRB->TRB_LINHA,181,9))		//VERIFICAR SE SERAO GRAVADOS NO VV2
			VL2_PBT     := VAL(SUBS(TRB->TRB_LINHA,193,9))		//VERIFICAR SE SERAO GRAVADOS NO VV2
			VL2_DESTCH  := SUBS(TRB->TRB_LINHA,205,20)	   		//VERIFICAR SE SERAO GRAVADOS NO VV2 - CRIAR UM PE
			VL2_CLFMOD  := SUBS(TRB->TRB_LINHA,228,20)	   		//DESCR VVB - CRIAR UM PE
			msunlock()
		endif
	endif
	DBSelectArea("TRB")
	DBSkip()
	
enddo

DbSelectArea("TRB")
TRB->(DbCloseArea())
&& Apaga Arquivo de Trabalho
#IFNDEF TOP
	If File(cArqTra+".dbf")
		fErase(cArqTra+".dbf")
	Endif
#ENDIF

dele file(cFile)

DbSelectArea("VL2")
//criar rotina para importar modelo. VV2
If MsgYesNo(STR0016,STR0008)
	
	DbSelectArea("VL2")
	DBGoTop()
	while !eof()
		DbSelectArea("VV2")
		DbSetOrder(1)
		If !DbSeek(xFilial("VV2")+left(VL2->VL2_MARCA+space(99),len(VV2->VV2_CODMAR))+Left(VL2->VL2_MODELO+space(99),len(VV2->VV2_MODVEI)))//nao existe o modelo cadastrado.
			
			DbSelectArea("VL3")
			DbSetOrder(2)
			DbSeek(xFilial("VL3")+ Left(VL2->VL2_MARCA,3) )
			
			AAdd( aImpMod, { .f. , Alltrim(VL2->VL2_MARCA) +" - "+ Alltrim(VL3->VL3_DESMAR) , VL2->VL2_CODMOD , VL2->VL2_MODELO , VL2->VL2_DESMOD  } ) //Descricao da marca
			
		EndIF
		
		DBSelectArea("VL2")
		DBSkip()
		
	enddo
	If len(aImpMod)>0
		
		// Configura os tamanhos dos objetos
		aObjects := {}
		AAdd( aObjects, { 000, 000 , .T. , .T. } )//cabecalho
		//AAdd( aObjects, { 000, 000 , .T. , .T. } )//listbox
		//AAdd( aObjects, { 000, 022 , .T. , .F. } )//rodape
		//AAdd( aObjects, { 1, 10, .T. , .T. } )
		//AAdd( aObjects, { 10, 10, .T. , .F. } )
		//tamanho para resolucao 1024*768
		/*aSizeAut[1]:= 0
		aSizeAut[2]:= 12  //se usa toolbar = 12 se nao 0
		aSizeAut[3]:= 508
		aSizeAut[4]:= 279
		aSizeAut[5]:= 1016
		aSizeAut[6]:= 572
		aSizeAut[7]:= 17*/
		// Fator de reducao de 80%
		for nCntTam := 1 to Len(aSizeAut)
			aSizeAut[nCntTam] := INT(aSizeAut[nCntTam] * 0.8)
		next
		aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
		aPos  := MsObjSize (aInfo, aObjects,.F.)
		DEFINE MSDIALOG oDlg1 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE STR0017 OF oMainWnd PIXEL
		
		@ aPos[1,1]+002,aPos[1,2]+001 LISTBOX oLbx1 FIELDS HEADER OemToAnsi(" "),OemToAnsi(STR0011),OemToAnsi(STR0018),;
		OemToAnsi(STR0019),OemToAnsi(STR0020), COLSIZES 10,90,50,50,50 SIZE aPos[1,4]-aPos[1,2], aPos[1,3]-aPos[1,1]-14 OF oDlg1 PIXEL ON DBLCLICK FS_TIK("1",olbx1:nAt)
		oLbx1:SetArray(aImpMod)
		oLbx1:bLine := { || {  Iif(aImpMod[oLbx1:nAt,1],oOk,oNOk),;
		aImpMod[oLbx1:nAt,2],;
		aImpMod[oLbx1:nAt,3],;
		aImpMod[oLbx1:nAt,4],;
		aImpMod[oLbx1:nAt,5] }}
		@ aPos[1,1]+002,aPos[1,2]+002 CHECKBOX oCliente VAR lCliFor PROMPT "" SIZE 10,010 ON CLICK FS_TIK("2",olbx1:nAt) OF oDlg1 PIXEL
		
		ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1, {|| Iif(FS_IMPMOD(),oDlg1:End(),.f.) } , {|| oDlg1:End() }) CENTER
	Else
		MsgInfo(STR0021,STR0008)//
	EndIF
EndIf


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_IMPMOD ³ Autor ³ Rafael Goncalves     ³ Data ³ 17/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ funcao para Importar o modelo do veiculo.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_IMPMOD()
Local _ni := 1
Local lRet := .t.
For _ni:=1 to Len(aImpMod)
	If aImpMod[_ni,1]//tiver selecionado.
		DbSelectArea("VV2")
		DbSetOrder(1)
		If !DbSeek(xFilial("VV2")+left(aImpMod[_ni,2]+space(99),len(VV2->VV2_CODMAR))+Left(aImpMod[_ni,4]+space(99),len(VV2->VV2_MODVEI)))//nao existe o modelo cadastrado.
			DbSelectArea("VV2")
			reclock("VV2",.t.)
			VV2->VV2_FILIAL := xFILIAL("VV2")
			VV2->VV2_CODMOD	:= val(left(aImpMod[_ni,3],6))
			VV2->VV2_CODMAR	:= left(aImpMod[_ni,2],3)
			VV2->VV2_MODVEI	:= left(aImpMod[_ni,4],	30)
			VV2->VV2_DESMOD := left(aImpMod[_ni,5],30)
			//VL2_POTENC  := VAL(SUBS(TRB->TRB_LINHA,145,18))		//VERIFICAR SE SERAO GRAVADOS NO VV2
			//VL2_TRACAO  := SUBS(TRB->TRB_LINHA,168,10)	   		//VERIFICAR SE SERAO GRAVADOS NO VV2
			//VL2_CMT     := VAL(SUBS(TRB->TRB_LINHA,181,9))		//VERIFICAR SE SERAO GRAVADOS NO VV2
			//VL2_PBT     := VAL(SUBS(TRB->TRB_LINHA,193,9))		//VERIFICAR SE SERAO GRAVADOS NO VV2
			//VL2_DESTCH  := SUBS(TRB->TRB_LINHA,205,20)	   		//VERIFICAR SE SERAO GRAVADOS NO VV2 - CRIAR UM PE
			//VL2_CLFMOD  := SUBS(TRB->TRB_LINHA,228,20)	   		//DESCR VVB - CRIAR UM PE
			msunlock()
		EndIF
	EndIf
Next
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_TIK    ³ Autor ³ Rafael Goncalves     ³ Data ³ 17/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ funcao para selecionar modelos a sertem impot.             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_TIK(cTip,nLinha)
Local _ni := 1
default cTip:="1"
default nLinha := 1

If cTip=="1"
	aImpMod[nLinha,1] := !aImpMod[nLinha,1]
Else
	For _ni:=1 to Len(aImpMod)
		aImpMod[_ni,1] := lCliFor
	Next
Endif

oLbx1:Refresh()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_SELDES ³ Autor ³ Rafael Goncalves     ³ Data ³ 17/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ funcao para selecionar a descricao da marca.               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_SELDES(nLinha)
Default nLinha := 0
If nLinha > 0
	If !Empty(aDesMar[nLinha,1])//descricao da marca.
		cDesMar := aDesMar[nLinha,1]
		oDesMar:Refresh()
	EndIF
EndIF

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_GRAMOD ³ Autor ³ Rafael Goncalves     ³ Data ³ 16/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ funcao para gravar no VL3 a marca e descricao.             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_GRAMOD()
Local nPos := 0
DbSelectArea("VL3")
DbSetOrder(1)
If !DbSeek(xFilial("VL3")+cDesMar)
	If !Empty(cCodMar) .and. !Empty(cDesMar)
		
		DBSelectArea("VL3")
		reclock("VL3",.t.)
		VL3->VL3_FILIAL := xFilial("VL3")
		VL3->VL3_CODMAR := cCodMar
		VL3->VL3_DESMAR := cDesMar
		msunlock()
		//deleta linha do array
		nPos := 0
		nPos := aScan(aDesMar,{|x| x[1] == cDesMar })
		aDel(aDesMar,nPos)//deleta linha do array
		aSize(aDesMar,Len(aDesMar)-1)//arruma tamanho do array.
		If Len(aDesMar) <= 0
			AAdd( aDesMar, { "  " } ) //Descricao da marca
		EndIF
		
		oLbx1:SetArray(aDesMar)
		oLbx1:bLine := { || {  aDesMar[oLbx1:nAt,1]}}
		
		//LIMPA TELA
		FS_LIMPT()
		
	Else
		
		MsgInfo(STR0022,STR0008)//Necessario preencher descricao da marca e marca antes de gravar!","Atencao
		oCodMar:SetFocus()
		
	EndiF
EndIF

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_LIMPT  ³ Autor ³ Rafael Goncalves     ³ Data ³ 16/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ funcao para limpar dados da tela.                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_LIMPT()
cDesMar := space(20)
cCodMar := space(3)
oDesMar:Refresh()
oCodMar:Refresh()

Return

