#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEA121.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma     ณGPEA121   บAutor  ณPaulo Eduardo       บ Data ณ  07/02/03 บฑฑ
ฑฑฬอออออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.        ณ Funcao para manutencao da Tabela de Impostos SFD.        บฑฑ
ฑฑบ             ณ                                                          บฑฑ
ฑฑฬอออออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso          ณ AP6                                                      บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLuiz Gustavo |05/12/06ณMelhorณ Inclusao da funcao MenuDef() para        ณฑฑ  
ฑฑณ      	    ณ--------ณ------ณ versao 9.12                              ณฑฑ 
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤ|ฤฤฤฤฤฤฤฤ|ฤฤฤฤฤฤ|ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ 
ฑฑณAlceu Pereira|31/07/08|Melhor| Inclusao da funcao GPEA121AVT        	   ณฑฑ
ฑฑณ             |--------|------| Ref. Botao de Atualiza Valores 		   ณฑฑ
ฑฑศอออออออออออออฯออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณProgramador  ณ Data     ณ FNC            ณ  Motivo da Alteracao                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤณฑฑ
ฑฑณRogerio R.   ณ29/07/2009ณ00000018278/2009ณCompatibilizacao dos fontes para aumento doณฑฑ
ฑฑณ             ณ          ณ                ณcampo filial e gestใo corporativa.         ณฑฑ
ฑฑณ      	    ณ----------|----------------ณversao 11.5 .                              ณฑฑ  
ฑฑณEmerson Camp.ณ23/12/2010ณ00000026693/2010ณAjuste para nova interface 11. Projeto     ณฑฑ
ฑฑณ			    ณ		   ณ                ณ versใo 11.5                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function GPEA121()
Local aFixe	:=	{{RetTitle('FD_MESREF'),'FD_MESREF'},{RetTitle('FD_NUM'),'FD_NUM'},{RetTitle('FD_ITEM'),'FD_ITEM'}}
Private cCadastro := STR0001 //"Tabla de Impuesto a las ganancias"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta um aRotina proprio                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

PRIVATE aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

Private cAlias := "SFD"

dbSelectArea(cAlias)
dbSetOrder(1)

mBrowse( 6,1,22,75,cAlias,aFixe)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPEA121MNTบAutor  ณPaulo Eduardo       บ Data ณ  07/02/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para manutencao de registros no SFD                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GPEA121Mnt(nOpcao)            
Local aButtons		:= {}
Local nX			:= 0
Local nI 			:= 1
Local aSizeAut		:= MsAdvSize(,.F.,400)
Local oDlg,nOpca	:=	0,oGetDados
Local lCopia	    := .F.
Local nOpcx			:=	0
Local aObjects,aInfo,aPosObj
Local oNumero
Local lContinua		:=	.T.   

PRIVATE VISUAL		:=	.F.
PRIVATE INCLUI		:=	.F.
PRIVATE ALTERA		:=	.F.
PRIVATE DELETA		:=	.F.   
PRIVATE oGet		:= oGetDados    



Do Case
Case nOpcao == 1
	VISUAL	:=	.T.
	nOpcx	:=	2
Case nOpcao == 2
	INCLUI	:=	.T.
	nOpcx	:=	3           
Case nOpcao == 4
	INCLUI	:=  .T.
	lCopia  :=  .T.
	nOpcx	:=	3           	
Case nOpcao == 3            
	ALTERA	:=	.T.
	nOpcx	:=	4
Case nOpcao == 5
	DELETA	:=	.T.
	nOpcx	:=	5
EndCase

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando aHeader                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SFD")
nUsado:=0
aHeader:={}
While !Eof() .And. (x3_arquivo == "SFD")
	If (SX3->X3_CAMPO <> "FD_MESREF").and.(SX3->X3_CAMPO <> "FD_NUM")
		IF X3USO(x3_usado) .AND. cNivel >= x3_nivel
			nUsado:=nUsado+1
			Aadd(aHeader,{Trim(X3TITULO()),SX3->X3_CAMPO,SX3->X3_PICTURE,			;
			SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,	;
			SX3->X3_F3,SX3->X3_CONTEXT})
		Endif
	EndIf
	dbSkip()
End

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando aCols                                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If VISUAL.Or.ALTERA.Or.DELETA.OR.lCopia
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta aCols com conteudo da base de acordo ณ
	//|com o periodo desejado                     |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	DbSelectArea("SFD")
	DbSetOrder(1)
	
	cMesRef	:= SFD->FD_MESREF
	cNumero := SFD->FD_NUM 
	
	SFD->(DbGoTop())
	
	DbSeek(xFilial() + cNumero + cMesRef)
	
	aCols := {}
	
	While !(EOF()) .and. (SFD->FD_MESREF == cMesRef) .And. lContinua
		aAdd(aCols,Array(Len(aHeader)+1))
		//Trava os registros
		If ALTERA .Or. DELETA
			If !SoftLock('SFD')
				lContinua := .F.
			EndIf
    	Endif
		For nX:=1 To Len(aHeader)
			If aHeader[nX][10] <> "V"
				aCols[Len(aCols)][nX]	:=	FieldGet(FieldPos(aHeader[nX][2]))
			Else
				aCols[Len(aCols)][nX]	:=	CriaVar(aHeader[nX][2],.T.)
			Endif
		Next
		aCols[Len(aCols)][Len(aCols[Len(aCols)])]	:=	.F.
		dbSkip()
	EndDo
	
Else
	aCols:=Array(1,nUsado+1)
	dbSelectArea("SX3")
	DbSetOrder(1)
	dbSeek("SFD")
	nUsado:=0
	While !Eof() .And. (x3_arquivo == "SFD")
		If (SX3->X3_CAMPO <> "FD_MESREF").and.(SX3->X3_CAMPO <> "FD_NUM")
			IF X3USO(x3_usado) .AND. cNivel >= x3_nivel
				nUsado:=nUsado+1
				IF x3_tipo == "C"
			    	If Alltrim(x3_campo) == "FD_ITEM"	
						aCOLS[1][nUsado] := STRZERO(1,x3_tamanho)				
			    	Else	
						aCOLS[1][nUsado] := SPACE(x3_tamanho)
			    	Endif
				Elseif x3_tipo == "N"
					aCOLS[1][nUsado] := 0
				Elseif x3_tipo == "D"
					aCOLS[1][nUsado] := dDataBase
				Elseif x3_tipo == "M"
					aCOLS[1][nUsado] := ""
				Else
					aCOLS[1][nUsado] := .F.
				Endif
			Endif
		EndIf
		dbSkip()
	End
	
	aCOLS[1][nUsado+1] := .F.

Endif

If !lContinua
	Return .F.
Endif
	
If INCLUI
	cMesRef	:=	CriaVar('FD_MESREF')
	cNumero	:=	CriaVar('FD_NUM')
Endif
aObjects := {}
AAdd( aObjects, { 0,    25, .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T. } )
aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )
aGdCoord	:= { (aPosObj[1,1]+3), (aPosObj[1,2]+2), (((aPosObj[1,3])/100)*95), (((aPosObj[1,4])/100)*95) }	//1,3 Vertical /1,4 Horizontal


DEFINE MSDIALOG oDlg FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE cCadastro OF oMainWnd PIXEL
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine o cabecalho da rotina                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@ aPosObj[1][1],aPosObj[1][2] TO aPosObj[1][3],aPosObj[1][4] LABEL '' OF oDlg PIXEL
@ aGdCoord[1]+5,aGdCoord[2]+5 SAY OemToAnsi(STR0008) OF oDlg PIXEL SIZE 90,08  //'Mes de referencia'
@ aGdCoord[1]+4,aGdCoord[2]+75 MSGET cMesRef  PICTURE "@R 99/99"   OF oDlg PIXEL SIZE   15,08 Valid MesRelVal(cMesRef,@cNumero,@oNumero) WHEN INCLUI

@ aGdCoord[1]+5,aGdCoord[2]+115 SAY OemToAnsi(STR0009)  OF oDlg PIXEL SIZE 90,08  //'Numero da tabela'
@ aGdCoord[1]+4,aGdCoord[2]+205 MSGET oNumero VAR cNumero  PICTURE '999999'    OF oDlg PIXEL SIZE 30,08 When .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine a area da getdados da rotina                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If DELETA
	oGetDados := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,'GPEA121Lok','GPEA121Tok','+FD_ITEM',.F.,,,,8)
Else
	oGetDados := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,'GPEA121Lok','GPEA121Tok','+FD_ITEM',.T.,,,,8)
EndIf
      
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona botao para atualizar valores na tabela SFD   ณ
//ณeste botao so sera habilitado se for alteracao		 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If nOpcao == 3  
	
		aAdd(aButtons, { "Simulacao" , {||GPEA121AVT()}  , OemToAnsi(STR0016) } ) // "Aplicacใo de Finiquitos"
		aAdd(aButtons, { "SALVAR", {||GPEA121Grv(cMesRef,cNumero)}, OemToAnsi( STR0035 ) } ) // "Reversao de Aplica็ใo de Finiquitos"
Else
	aButtons := { }
Endif	
 
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {||If(oGetDados:TudoOk(),(nOpcA:=1,oDlg:End()),nOpcA:=0)} , {|| oDlg:End()}, NIL, aButtons )
  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFaz a gravacao dos dados na base                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpca == 1
	If INCLUI .Or. ALTERA
		GPEA121Grv(cMesRef,cNumero)
	ElseIf DELETA      
		DbSelectArea("SFD")
		DbSetOrder(1)
		DbSeek(xFilial() + cNumero + cMesRef)
		If	"20"+Right(cMesRef,2)+Left(cMesRef,2) < GetMV("MV_FOLMES")
			Alert(STR0010) //"Nao e permitido deletar um periodo ja encerrado!"
		Else
			GPEA121Del(cMesRef,cNumero)
		EndIf	
	EndIf	
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Destrava os registros na aletaracao e exclusao            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
MsUnLockAll()

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณGPEA121AVT บAutor  ณAlceu Pereira       บ Data ณ  31/07/08  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza Valores na Tabela , a chamada sera feita pelo      บฑฑ
ฑฑบ          ณbotao ATUALIZA VALORES                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Function GPEA121AVT()

Local aArea		 := GetArea()
Local aAreaSFD	 := SFD->( GetArea() )

Local nX
Local oDlg              
Local oFont1
Local oRadio
Local bBlock := { || NIL }
Local nRegVis
Local nReg	:= len(aCols)
Local nCont	:= 1
Local nCont2:= 1
Local cFilOrig		:= aCols[n][1]
Local cMesAnoOrig	:= CriaVar("FD_ITEM")
Local bSet15
Local bSet24

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declara็ใo de arrays para dimensionar tela                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aGDCoord		:= {}

Private lChkPerc := .F.
Private lChkSomar:= .F.
Private nPerc := 0   
Private nSomar:= 0
Private oPerc, oSomar
Private nItem := 1
Private oLbx,cLbx
Private aLbx	 := {}
Private cFilial1 := aCols[n][1]
Private cChave1	 := aCols[n][2]
Private oOk := LoadBitmap( GetResources(), "LBOK" )
Private oNo := LoadBitmap( GetResources(), "LBNO" )
Private nCampos := 0
Private nRadio	:= 0   

Private aVisual := {} 
Private aAntes := {}                  
     
cMesAnoOrig	:= aCols[n][2]

FiltraDados(cFilOrig,cMesAnoOrig)     

			dbSelectArea( "SX3" )
			dbSetOrder(1)
       		dbSeek( "SFD" )
       		nX := 1
	        While !EOF() .And. X3_ARQUIVO == "SFD"
	   	        If X3USO(X3_USADO) .AND. Alltrim(SX3->X3_TIPO) = "N" 
	   	        	aAdd(aLbx, {.F., X3Titulo(), nX}) 
	   	        Endif 
				nX++
				nCampos++
				dbSkip()
			EndDo

// Se nao existir campo numerico nem apresenta a tela de reajuste
If len(aLbx) == 0      
	MsgInfo( OEMTOANSI(STR0018), OEMTOANSI(STR0017)) //Mensagem # Nao ha campos a serem reajustados.	
Else 
    
	/*
	ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณ Monta as Dimensoes dos Objetos         					   ณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5]	:=	(aAdvSize[5]/100) * 60	//horizontal
	aAdvSize[6]	:=  (aAdvSize[6]/100) * 80	//Vertical
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }					 
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )
	aGdCoord	:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*75), (((aObjSize[1,4])/100)*55) }	//1,3 Vertical /1,4 Horizontal
	
	DEFINE FONT oFont1  NAME "Arial" SIZE 0,-13
	DEFINE FONT oFont2  NAME "Arial" SIZE 0,-13 BOLD
	DEFINE FONT oFont3  NAME "Arial" SIZE 0,-11

	DEFINE MSDIALOG oDlg FROM  aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE OemToAnsi(STR0019) OF GetWndDefault() STYLE DS_MODALFRAME PIXEL  //"Manutencao de Tabelas"

		@aGdCoord[1],aGdCoord[2] TO (((aObjSize[1,3])/100)*15),aGdCoord[4] LABEL "" OF oDlg PIXEL

		@aGdCoord[1]+5,aGdCoord[2]+15 SAY OemToAnsi(STR0020)	SIZE 030,007 OF oDlg PIXEL FONT oFont1 COLOR CLR_BLUE //"Filial:"
		@aGdCoord[1]+5,aGdCoord[2]+45 SAY cFilial1			SIZE 015,007 OF oDlg PIXEL FONT oFont2 COLOR CLR_BLUE	
		
		@aGdCoord[1]+5,aGdCoord[2]+75 SAY OemToAnsi(STR0021)	SIZE 033,007 OF oDlg PIXEL FONT oFont1 COLOR CLR_BLUE	//"Mes/Ano:"
        @aGdCoord[1]+5,aGdCoord[2]+112 SAY SubStr(cMesRef,1,2) + " / " + SubStr(cMesRef,3,4) SIZE 030,007 OF oDlg PIXEL FONT oFont2 COLOR CLR_BLUE
        
		@(((aObjSize[1,3])/100)*16), aGdCoord[2] TO (((aObjSize[1,3])/100)*53),aGdCoord[4] LABEL "" OF oDlg PIXEL

		@(((aObjSize[1,3])/100)*18),aGdCoord[2]+10 TO (((aObjSize[1,3])/100)*33),(aGdCoord[4]/2)-5 PIXEL OF oDlg
		@(((aObjSize[1,3])/100)*18)-2,aGdCoord[2]+15 CHECKBOX oChkPerc VAR lChkPerc PROMPT "" PIXEL SIZE 7,7 OF oDlg;  
		ON CHANGE ( fChkPerc() ) 
        @(((aObjSize[1,3])/100)*25),aGdCoord[2]+15 SAY OemToAnsi(STR0022) PIXEL SIZE 030,009 OF oDlg FONT oFont1 //"Aplicar %"
		@(((aObjSize[1,3])/100)*25),aGdCoord[2]+45 MSGET oPerc VAR nPerc	PIXEL SIZE 030,007 OF oDlg PICTURE "@E 999.99" FONT oFont3

		@(((aObjSize[1,3])/100)*34),aGdCoord[2]+10 TO (((aObjSize[1,3])/100)*50),(aGdCoord[4]/2)-5 LABEL "" OF oDlg PIXEL
		@(((aObjSize[1,3])/100)*34)-2,aGdCoord[2]+15 CHECKBOX oChkSomar VAR lChkSomar PROMPT "" PIXEL SIZE 7,7 OF oDlg;  //"Somar:"
		ON CHANGE ( fChkSomar() )
        @(((aObjSize[1,3])/100)*41),aGdCoord[2]+15 SAY OemToAnsi(STR0023) SIZE 030,007 OF oDlg PIXEL FONT oFont1
		@(((aObjSize[1,3])/100)*41),aGdCoord[2]+45 MSGET oSomar VAR nSomar SIZE 030,007 OF oDlg PIXEL	PICTURE "@E 9,999.99" FONT oFont3

		If lChkPerc
			oPerc:Enable()
		Else
			oPerc:Disable()
		Endif	

		If lChkSomar
			oSomar:Enable()
		Else
			oSomar:Disable()
		Endif	

		@(((aObjSize[1,3])/100)*18),(aGdCoord[4]/2) LISTBOX oLbx VAR cLbx FIELDS HEADER  "", OemtoAnsi(STR0024); //"Colunas"
		         SIZE (aGdCoord[4]/2)-5, (((aObjSize[1,3])/100)*32) ON DBLCLICK (aLbx:=fSelLbx(oLbx:nAt,aLbx),oLbx:Refresh()) PIXEL
		oLbx:SetArray(aLbx)
		oLbx:LHSCROLL := .F.
		oLbx:LVSCROLL := .T.
		oLbx:nFreeze  := 1
		oLbx:bLine    := { || {If(aLbx[oLbx:nAt,1],oOk,oNo),aLbx[oLbx:nAt,2]}}
	   	oLbx:nAt      := Max(nItem,1)
		oLbx:nRowPos  := 1   
		
		@ (((aObjSize[1,3])/100)*54),aGdCoord[2] GROUP oGroup TO (((aObjSize[1,3])/100)*75),aGdCoord[4] PROMPT OemtoAnsi(STR0025) OF oDlg; //"Arredondamento"
						       PIXEL COLOR CLR_BLUE
		oGroup:SetFont(oFont1)                     
		
		bBlock	:= { |x| If(ValType(x)=='U', nRadio , nRadio := x ) }
		oRadio	:= TRadMenu():New( (((aObjSize[1,3])/100)*60), aGdCoord[2]+15, {oEmToAnsi(STR0026), oEmToAnsi(STR0027), oEmToAnsi(STR0028)},bBlock,oDlg,,,,,,,,80,10,,.T.)	//"Nenhum"###"Padrao"###"Acima"
		nRadio	:= oRadio:nOption

		bSet15 := {|| nOpcA := 1 , If(gfValido(nReg), oDlg:End() , )}
		bSet24 := {|| nOpcA := 2 , gAplicar(aVisual) , gReorder() , oDlg:End()}
		oDlg:lEscClose := .F. //Nao permite sair ao se pressionar a tecla ESC.
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bSet15, bSet24, Nil, Nil ) CENTERED
	
Endif

Return    


/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ fValido        ณ Autor ณ Alceu Pereira         ณ Data ณ 01/08/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Valida as opcoes e os campos e faz o reajuste                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GPEA121AVT                                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
                                                                 
Function gfValido(nLinhas)

Local lOk := .T.
Local nP, nX, nY                     
//Local nReg		:= len(aCols)
Local nCols		:= len(aHeader)
Local nRSoma, nRPerc
Local nAux 
Local nQtdLin   := nLinhas 

// Verifica se alguma opcao foi marcada e se o valor ou o % foi informado
If !lChkPerc .and. !lChkSomar
	lOk := .F.
	AVISO(OemToAnsi(STR0029),OemToAnsi(STR0030),{'OK'},,STR0031)  //"Atencao" ### "Selecione pelo menos uma opcao de reajuste"
Elseif (lChkPerc .and. nPerc == 0)
	lOk := .F.
	AVISO(OemToAnsi(STR0029),OemToAnsi(STR0032),{'OK'},,STR0031)  //"Atencao" ### "Informe o percentual de reajuste"
Elseif (lChkSomar .and. nSomar == 0)
	lOk := .F.
	AVISO(OemToAnsi(STR0029),OemToAnsi(STR0033),{'OK'},,STR0031)  //"Atencao" ### "Informe o valor do reajuste"
Endif

nP := Ascan( aLbx, { |x| x[1] == .T. } )
If (nP = 0) .and. (lOk)
	lOk := .F.
	AVISO(OemToAnsi(STR0029),OemToAnsi(STR0034),{'OK'},,STR0031)  //"Atencao" ### "Selecione pelo menos uma coluna a ser reajustada"
Endif

// Estando tudo ok, aplica o reajuste
If lOk   
                                       
 	DbSelectArea("SFD")
	DbSetOrder(1)       
	
	SFD->(DbGoTop()) 
   
   	dbSeek(xFilial() + cNumero + cMesRef) 
      
   	aCols := {}

	While !(EOF()) .and. (SFD->FD_MESREF == cMesRef) 
			aAdd(aCols,Array(Len(aHeader)+1))
			For nX:=1 To Len(aHeader)
				If aHeader[nX][10] <> "V"
					aCols[Len(aCols)][nX]	:=	FieldGet(FieldPos(aHeader[nX][2]))
				Else
					aCols[Len(aCols)][nX]	:=	CriaVar(aHeader[nX][2],.T.)
				Endif
			Next
			aCols[Len(aCols)][Len(aCols[Len(aCols)])]	:=	.F.			
			dbSkip()
 	EndDo              
   
	For nY := 1 to nCols  	  
		If aScan(aLbx,{ |x| (Upper(AllTrim(x[2])) == Upper(AllTrim(aHeader[nY][1])) .and. (x[1] == .T.)) } ) > 0
			For nX :=1 to nQtdLin
				nRSoma := aCols[nX][nY] + nSomar
				If nRadio == 1		
					nRPerc := NoRound(aCols[nX][nY] * (nPerc/100))
				Elseif nRadio == 2
					nRPerc := Round(aCols[nX][nY] * (nPerc/100),MsDecimais(1))
				Else
					nAux := aCols[nX][nY] * (nPerc/100)
					If nAux - Round(nAux,MsDecimais(1)) > 0.00
						nAux := NoRound((nAux + .01),MsDecimais(1))
					Else
						nAux := Round(nAux,MsDecimais(1))
					Endif				
					nRPerc := nAux
				Endif
				aCols[nX][nY] := nRSoma + nRPerc
			Next nX		
		Endif
	Next nY	
Endif

Return lOk     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ fChkPerc ณ Autor ณ Alceu                 ณ Data ณ 01/08/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Habilita/Desabilita os campos de "Aplicar Percentual"      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GPEA121AVT                                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function fChkPerc()

If lChkPerc
	oPerc:Enable()
	oPerc:Setfocus()
Else
	oPerc:Disable()
EndIf
oPerc:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ fChkSomarณ Autor ณ Alceu                 ณ Data ณ 01/08/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Habilita/Desabilita os campos de "Somar"                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GPEA121AVT                                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function fChkSomar()

If lChkSomar
	oSomar:Enable()
	oSomar:Setfocus()
Else
	oSomar:Disable()
EndIf
oSomar:Refresh()

Return .T.

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ fSelLbx  ณ Autor ณ Alceu Pereira         ณ Data ณ01/08/2008ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Marca e desmarca itens da ListBox						  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GPEA121AVT                                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function fSelLbx(nAt,aArray)

aArray[nAt,1]   := If(aArray[nAt,1], .F., .T.)

Return aArray               


/*   
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณAplicar   ณAutor  | Alceu Pereira      บ Data ณ  01/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAplicar as alteracoes efetuadas, atualizando o aCols        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GPEA121AVT                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function gAplicar(aArray)

Local nRegAntes	:= len(aAntes)
Local nRegACols := len(aArray)
Local nCont
Local nX, nY  
                                             

Private nCols := len(aHeader)  	  

nCont := nRegAntes + 1
                      
// Adiciona os novos registros na matriz dos dados mantidos
FOR nX := 1 to nRegACols
	aAdd(aAntes,Array(nCols+1))
	FOR nY := 1 to nCols+1	
		aAntes[nCont][nY] := aArray[nX][nY]
	NEXT nY	
	nCont++
	nRegAntes++
NEXT nX	

// Limpa o aCols
aCols := {}
aCols := Array (0,0)
                
// Atualiza o aCols de acordo com a matriz anterior
FOR nX := 1 To nRegAntes
	aAdd(aCols,Array(nCols+1))
	FOR nY := 1 to nCols+1
		aCols[nX][nY] := aAntes[nX][nY]
	NEXT nY
NEXT nX

	gReorder()   
	
	
Return  

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณgReorder  | Autor ณAlceu Pereira          ณ Data ณ01/08/2008ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณReordenar os Registros da Tabela                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GPEA121AVT                                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
Function gReorder()

Local nPosCha 	:= GdFieldPos("RCC_CHAVE") //-- Posicao Campo chave no Acols
Local nPosFil	:= GdFieldPos("RCC_FIL")   //-- Posicao Campo Filial da tabela no Acols
Local nPosSeq	:= GdFieldPos("RCC_SEQUEN")//-- Posicao Campo Sequencia no aCols 

IF nPosCha != 0 .AND. nPosFil !=0 .AND. nPosSeq !=0
	aSort( aCols,,,{ |x,y,z| x[nPosFil] + Right(x[nPosCha],4) + Left(x[nPosCha],2) +x[nPosSeq] < y[nPosFil] + Right(y[nPosCha],4) + Left(y[nPosCha],2) +y[nPosSeq]} )		//-- Ordena para acertar a sequencia
ENDIF	

Return (nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPEA121LOKบAutor  ณPaulo Eduardo       บ Data ณ  02/18/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a digitacao da linha                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function GPEA121LOK()

Local nX      := Len(aCols)
Local lRet    := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFaz as validacoes para os valores DE e ATE ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If !(aCols[nX][4] > aCols[nX][3])
	Alert(STR0011) //"Valor final invalido!"
	lRet := .F.
ElseIf Len(aCols) > 1
	If !(aCols[nX-1][4] == aCols[nX][3])
		Alert(STR0012) //"Valor inicial invalido!"
		lRet := .F.
	EndIf
EndIf

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPEA121TOKบAutor  ณPaulo Eduardo       บ Data ณ  02/18/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a confirmacao da rotina                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GPEA121TOK()
Local lRet	:=	.T.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica a existencia do periodo na inclusao|
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If INCLUI
	DbSelectArea("SFD")   
	DbSetOrder(1)
	If	DbSeek(xFilial() + cNumero + cMesRef)
		Alert(STR0013) //"Periodo ja existe! Inclusao permitida somente para um novo periodo. Para adicionar um novo item a esse periodo utilize a opcao Modificar"
		lRet := .F.
	EndIf
EndIf
         
If ALTERA
	DbSelectArea("SFD")
	DbSetOrder(1)

	DbSeek(xFilial() + cNumero + cMesRef)
	
	If	"20"+Right(cMesRef,2)+Left(cMesRef,2) < GetMV("MV_FOLMES")
		Alert(STR0014) //"Nao e permitido alterar um periodo ja encerrado!"
		lRet := .F.
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMesRelVal บAutor  ณPaulo Eduardo       บ Data ณ  02/18/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a digitacao do ems de referencia e atualiza o numero บฑฑ
ฑฑบ          ณde tabela                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MesRelVal(cMesRef,cNumero,oNumero)

Local	nMes	:= Val(Left(cMesRef,2))
Local 	lRet	:=	.T.

If nMes > 12 .Or. nMes < 1
	lRet	:=	 .F.
EndIf

If lRet
	DbSelectArea("SFD")
	DbSetOrder(1)
	If	DbSeek(xFilial() + StrZero(nMes,6) + cMesRef)
		Alert(STR0015) //"Periodo ja existe! Inclusao permitida somente para um novo periodo. Para adicionar um novo item a esse periodo utilize a op็ใo Modificar"
		lRet := .F.
	EndIf
Endif
If lRet
	cNumero := StrZero(nMes,6)
	oNumero:Refresh()
Endif
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPEA121GrvบAutor  ณPaulo Eduardo       บ Data ณ  02/18/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava a tabela SFD, tanto na inclusao como na alteracao     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function GPEA121Grv(cMesRef,cNumero)   
Local nPosItem	:=	Ascan(aHeader,{|x| Alltrim(x[2])=="FD_ITEM"})
Local nJ 		:= 0
Local nI 		:= 0
Local nX		:= 0
DbSelectArea("SFD")
DbSetOrder(1)                     

Begin Transaction
	If ALTERA
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEliminar linhas deletadas no aColsณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nJ:=1 To Len(aCols)
			If aCols[nJ][Len(aCols[nJ])]
				If MsSeek(xFilial() + cNumero + cMesRef + aCols[nJ][nPosItem])
					RecLock("SFD",.F.)
					Dbdelete()
					MsUnLock()
				Endif	
			Endif			
		Next
	Endif			

	                                                  
	For nI:=1 To Len(aCols)
		If !aCols[nI][Len(aCols[nI])]
			If MsSeek(xFilial() + cNumero + cMesRef + aCols[nI][nPosItem])
				RecLock("SFD",.F.)
			Else 
				RecLock("SFD",.T.)
			Endif
			For nX:=1 To Len(aHeader)
				If aHeader[nX][10] <> "V"
					FieldPut(FieldPos(aHeader[nX][2]),aCols[nI][nX])
				Endif
			Next
			SFD->FD_FILIAL 	:= xFilial()
			SFD->FD_MESREF 	:= cMesRef
			SFD->FD_NUM    	:= cNumero
			
			MsUnlock()
		Endif
	Next
End Transaction
                           
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPEA121DelบAutor  ณPaulo Eduardo       บ Data ณ  02/18/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApaga a tabela do SFD                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GPEA121Del(cMesRef,cNumero)

DbSelectArea("SFD")
DbSetOrder(1) 
Begin Transaction
	DbSeek(xFilial() + cNumero + cMesRef)
	While !EOF() .And. FD_FILIAL==xFilial() .And. FD_NUM == cNumero .And. FD_MESREF == cMesRef 
		RecLock("SFD",.F.)
		DbDelete()
		MsUnlock()
		DbSkip()
	Enddo

End Transaction

Return

/*                                	
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFuno    ณ MenuDef		ณAutorณ  Luiz Gustavo     ณ Data ณ05/12/2006ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescrio ณIsola opcoes de menu para que as opcoes da rotina possam    ณ
ณ          ณser lidas pelas bibliotecas Framework da Versao 9.12 .      ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ< Vide Parametros Formais >									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณ Uso      ณGPEA121                                                     ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณ Retorno  ณaRotina														ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ< Vide Parametros Formais >									ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/   

Static Function MenuDef()    
 Local aRotina := 	{{STR0002	,"AxPesqui",0,1,,.F.} ,; //"Pesquisar"
					{STR0003	,"GPEA121MNT(1)",0,2} ,; //"Visualizar"
					{STR0004	,"GPEA121MNT(2)",0,3} ,; //"Incluir"
					{STR0005	,"GPEA121MNT(3)",0,4} ,; //"Modificar"
					{STR0006	,"GPEA121MNT(4)",0,4} ,; //"Copiar"
					{STR0007	,"GPEA121MNT(5)",0,5} } //"Excluir"					 
Return aRotina    