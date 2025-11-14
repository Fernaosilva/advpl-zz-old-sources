#INCLUDE "PROTHEUS.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "GPEA170.CH"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GpeA170  ³ Autor ³ Mauro                 ³ Data ³ 27.10.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Semanas                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Emerson    ³21/11/01³xxxxxx³ Ajustes no botao de exclusao da semana.  ³±±
±±³ Mauro      ³23/05/03³xxxxxx³ Possibilidade de Cadastrar semana 00 para³±±
±±³            ³        ³xxxxxx³ mensalistas onde para verif. dias Uteis e³±±
±±³            ³        ³xxxxxx³ dias de Dsr                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador  ³ Data     ³ FNC            ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Rogerio R.   ³29/07/2009³00000018278/2009³Compatibilizacao dos fontes para aumento do³±±
±±³             ³          ³                ³campo filial e gestão corporativa.         ³±±
±±³Alex         ³17/03/2010³00000004209/2010³Alterado o cCodigo passado como parametro  ³±±
±±³             ³          ³                ³no FPHist82, considerando o RhTamFilial()  ³±± 
±±³Emerson Campo³22/11/2010³00000025023/2010|Ajuste para nova interface 11. Projeto     ³±± 
±±³             ³          ³                ³versão 11.5                                ³±± 
±±³Tiago Malta  ³13/06/2011³00000012777/2011³Alteração de telas para a versão p11.5.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEA170()

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Define variaveis LOCAIS                                               ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local aHeadAux:={}, aColsAux:={}
Local aDias1   := {}
Local nOpc1 := 0
Local bSet15
Local bSet24

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aAdv2Size		:= {}
Local aAdv3Size		:= {}
Local aInfoAdvSize	:= {}
Local aInfo2AdvSize	:= {}
Local aInfo3AdvSize	:= {}
Local aObjSize		:= {}
Local aObj2Size		:= {}
Local aObj3Size		:= {}
Local aObjCoords	:= {}
Local aObj2Coords   := {}
Local aObj3Coords   := {}

Private oDlg,nOpca:= 0,cCadastroadia
Private   oGet
Private   oOk := LoadBitmap( GetResources(), "Enable" )
Private   oNo := LoadBitmap( GetResources(), "LBNO" )
Private aDelSem := {}
Private aDiaSem  := { STR0003 , STR0004 , STR0005 , STR0006 , STR0007 , STR0008 , STR0009 }
Set Century On
While .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a entrada de dados do Arquivo                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aCols:={}
	
    A170Monta(@aColsAux)         // Monta o aCols das Datas e o aDias
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra o corpo dos valores variaveis                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    nOpca := 0
    nOpcx := 4

    aDias1 := aClone(aCols[1,6])
    cTitulo := OemToAnsi(STR0010)
    
    /*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
   	aAdvSize[5]  	:=	700
	aAdvSize[6]	    :=  337
	aAdvSize[4]  	:=	160
	aAdvSize[3]	    :=  350
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 5 }					 
	
	aAdd( aObjCoords , { 000 , 005 , .T. , .F. } ) // inicio altura label 1 e 2
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } ) // listbox
	aAdd( aObjCoords , { 000 , 030 , .T. , .F. } ) // botoes
	aAdd( aObjCoords , { 000 , 005 , .T. , .F. } )	 // final altura label 1 e 2
	aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords)
	
	aAdv2Size := aClone(aObjSize[2])
	aInfo2AdvSize := { aAdv2Size[2] , aAdv2Size[1] , aAdv2Size[4] , aAdv2Size[3] , 5 , 5 }
	aAdd( aObj2Coords , { 005 , 000 , .F. , .T. } )         // Inicio larg label 1	
	aAdd( aObj2Coords , { 050 , 000 , .T. , .T. , .T. } )  // objeto listbox1	
	aAdd( aObj2Coords , { 005 , 000 , .F. , .T. } )         // final larg label 1		
	aAdd( aObj2Coords , { 005 , 000 , .F. , .T. } )	        // Inicio larg label 2
	aAdd( aObj2Coords , { 050 , 000 , .T. , .T. , .T. } )  // objeto listbox1
	aAdd( aObj2Coords , { 005 , 000 , .F. , .T. } )         // final larg label 2		
	aObj2Size	:= MsObjSize( aInfo2AdvSize , aObj2Coords , ,.T.)
	
	aAdv3Size := aClone(aObjSize[3])
	aInfo3AdvSize := { aAdv3Size[2] , aAdv3Size[1] , aAdv3Size[4] , aAdv3Size[3] , 5 , 5 }
	aAdd( aObj3Coords , { 50 , 000 , .T. , .T.  } )	
	aAdd( aObj3Coords , { 50 , 000 , .T. , .T.  } )
	aObj3Size	:= MsObjSize( aInfo3AdvSize , aObj3Coords , ,.T.)
	
    DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE cTitulo PIXEL  
    
	bSet15 := {|| nOpc1 := 1,lRet := .T.,oDlg:End()}
	bSet24 := {|| nOpc1 := 0,lRet := .F.,oDlg:End()}

   	@ aObjSize[1][1], aObj2Size[1][2] TO aObjSize[4][3], aObj2Size[3][4] LABEL "" OF oDlg  PIXEL  
	@ aObjSize[1][1], aObj2Size[4][2] TO aObjSize[4][3], aObj2Size[6][4] LABEL "" OF oDlg  PIXEL 
	
    @ aObj3Size[2][1],aObj3Size[2][2]+10 SAY STR0011 SIZE 70, 7  OF oDlg PIXEL 

    @ aObj2Size[2][1], aObj2Size[2][2] LISTBOX oDta FIELDS HEADER STR0012,STR0013,STR0014,STR0015,STR0016 SIZE aObj2Size[2][3], aObj2Size[2][4] OF oDlg PIXEL ; //"Mes/Ano","Turno","Semana","Dt.Inicio","Dt.Fim"
            ON CHANGE (nPos := oDta:nAt,oUso:nAt:= 1,fAtuDias(nPos,oUso,@aDias1) )
    oDta:SetArray(aCols)
    oDta:bLine := { ||  { aCols[oDta:nAt,1],aCols[oDta:nAt,2],aCols[oDta:nAt,3],aCols[oDta:nAt,4],aCols[oDta:nAt,5] }}
    
    @ aObj2Size[5][1], aObj2Size[5][2] LISTBOX oUso FIELDS HEADER STR0017,STR0018,STR0019 SIZE aObj2Size[5][3], aObj2Size[5][4] ;//" T "," D ","Dias" 
        ON DBLCLICK (aDias1[oUso:nAt,1] := ! aDias1[oUso:nAt,1], aDias1[oUso:nAt,2] := ! aDias1[oUso:nAt,2], oUso:Refresh(.f.) , aCols[oDta:nAt,6] := aDias1) OF oDlg PIXEL
    oUso:SetArray(aDias1)

    oUso:bLine := { || { if(aDias1[oUso:nAt,1],oOk,oNo),if(aDias1[oUso:nAt,2],oOk,oNo),aDias1[oUso:nAt,3] }}
    
    DEFINE SBUTTON oBtn1 FROM aObj3Size[1][1],aObj3Size[1][2]+10  TYPE 4 ENABLE OF oDlg Action (EditSem(oDta:nAt,1),fAtuAcols(oDta:nAt,oDta),fAtuDias(oDta:nAt,oUso,@aDias1))
    DEFINE SBUTTON oBtn2 FROM aObj3Size[1][1],aObj3Size[1][2]+40  TYPE 11 ENABLE OF oDlg Action (EditSem(oDta:nAt,2),fAtuAcols(oDta:nAt,oDta),fAtuDias(oDta:nAt,oUso,@aDias1))
    DEFINE SBUTTON oBtn3 FROM aObj3Size[1][1],aObj3Size[1][2]+70  TYPE 3 ENABLE OF oDlg Action (EditSem(oDta:nAt,3),fAtuAcols(oDta:nAt,oDta),fAtuDias(oDta:nAt,oUso,@aDias1))
    
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , Nil , Nil ) CENTERED

    If nOpc1 == 1
        GravaSem()
    Endif
    EXIT
Enddo

If nTData == 8
	Set Century OFF
Else
	Set Century On
Endif

DeleteObject(oOk)
DeleteObject(oNo)
Return( Nil )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAtuDias ³ Autor ³ Mauro                 ³ Data ³ 03.03.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao Para atualizar o lixBox dos dias da semana          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fAtuDias(nPos,oUso,aDias1)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nPos    = Poscisao No ListBox                              ³±±
±±³          ³ oUso    = Objeto LixBox                                    ³±±
±±³          ³ aDias1  = Array dos Dias da Semana                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAtuDias(nPos,oUso,aDias1)

aDias1 := aClone(aCols[nPos,6])
oUso:SetArray(aDias1)
oUso:bLine := { || { if(aDias1[oUso:nAt,1],oOk,oNo),if(aDias1[oUso:nAt,2],oOk,oNo),aDias1[oUso:nAt,3] }}
oUso:Refresh()
Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAtuaCols³ Autor ³ Mauro                 ³ Data ³ 03.03.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao Para atualizar o lixBox das Semanas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fAtuAcols(nPos,oDta)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nPos    = Poscisao No ListBox                              ³±±
±±³          ³ oUso    = Objeto LixBox                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAtuaCols(nPos,oDta)

oDta:SetArray(aCols)
oDta:bLine := { ||  { aCols[oDta:nAt,1],aCols[oDta:nAt,2],aCols[oDta:nAt,3],aCols[oDta:nAt,4],aCols[oDta:nAt,5] }}
If nPos > (Len(aCols))
    oDta:nAt := Len(aCols)
Endif
eVal(oDta:bChange)
oDta:Refresh()
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ A170Monta  ³ Autor ³ Mauro               ³ Data ³28.11.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Monta o aCols para o listbox das semanas                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function a170Monta(aColsAux)

Local aColsSem:={}
Local nCount
Local aAux := { }
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Lˆ arquivo de parƒmetros para criar array com todas as sema- ³
	//³ nas cadastradas                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SRX" )
	dbSeek( RhTamFilial(cFilial) + "01" , .T.)

	While RX_TIP == "01" .And. ! Eof()
      aAux := {}
		If Len(AllTrim(RX_COD)) == 9
      	dData := CtoD(SubStr( RX_TXT, 1,8))
      	If Year(dDatabase) = Year(dData)
         	For nCount := 20 To 50
            	If SubStr( RX_TXT,nCount,1 ) == Space(1)
               	Exit
               ElseIf SubStr( RX_TXT,nCount,1 ) == "S"
               	Aadd( aAux, { .T., .F. ,aDiaSem[ Dow( dData ) ] + Space( 1 ) + StrZero(Day(dData),2) })
               Else
               	Aadd( aAux, { .F., .T. ,aDiaSem[ Dow( dData ) ] + Space( 1 ) + StrZero(Day(dData),2) })
               Endif
               ++dData
            Next nCount


            Aadd( aColsSem , { SubStr( RX_COD, 3,2 )+'/'+ "19" + Left( RX_COD,2) ,;
                               SubStr( RX_COD, 5,3 )  ,;
                               SubStr( RX_COD, 8,2)  ,;
                               DtoC(CtoD(SubStr( RX_TXT, 1,8 ))) ,;
                               DtoC(CtoD(SubStr( RX_TXT, 10,8 ))) ,;
			                      aAux   } )
			EndIf
		Else
      	dData := If("/" $ RX_TXT , CtoD(SubStr( RX_TXT, 1,10)) , StoD(SubStr( RX_TXT, 1,8 )))
      	If Year(dDatabase) = Year(dData)
         	For nCount := 24 To 54
            	If SubStr( RX_TXT,nCount,1 ) == Space(1)
               	Exit
               ElseIf SubStr( RX_TXT,nCount,1 ) == "S"
               	Aadd( aAux, { .T., .F. ,aDiaSem[ Dow( dData ) ] + Space( 1 ) + StrZero(Day(dData),2) })
               Else
               	Aadd( aAux, { .F., .T. ,aDiaSem[ Dow( dData ) ] + Space( 1 ) + StrZero(Day(dData),2) })
               Endif
               ++dData
            Next nCount


            Aadd( aColsSem , { SubStr( RX_COD, 5,2 )+'/'+Left( RX_COD,4) ,;
                               SubStr( RX_COD, 7,3 )  ,;
                               SubStr( RX_COD, 10,2)  ,;
                               If("/" $ RX_TXT , SubStr( RX_TXT, 1,10) , DtoC(StoD(SubStr( RX_TXT, 1,8 )))) ,;
                               If("/" $ RX_TXT , SubStr( RX_TXT, 12,10), DtoC(StoD(SubStr( RX_TXT,12,8 )))) ,;
                               aAux   } )
			EndIf
		EndIf
		dbSkip()
	EndDo
   If Len(aColsSem) = 0
         dData := CtoD("01/01/"+StrZero(Year(dDatabase),4))
         aAux := {}
         Aadd( aAux, { .T., .F. ,aDiaSem[ Dow( dData ) ] + Space( 1 ) + StrZero(Day(dData),2) })
         AADD(aColsSem,{"01/"+StrZero(Year(dDatabase),4),"999","01" ,DtoC(dData),Dtoc(dData),aAux } )
	Endif
   
	aCols       := {}
   aCols       := Aclone(aColsSem)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ ChkMesAno  ³ Autor ³ Mauro               ³ Data ³28.11.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Validar o Mes/Ano Digitado no ListBox                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ChkMesAno( cMesAno )

Local cMes, cAno
cMes := Left ( cMesAno,2 )
cAno := Right( cMesAno,4 )
If cMes < "01" .Or. cMes > "12"  .Or. " " $ cMes .Or. Val(cAno) <=0 .Or. " " $ cAno
    Return( .F. )
Endif
Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ ChkTurno   ³ Autor ³ Mauro               ³ Data ³28.11.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Validar o Turno   Digitado no ListBox                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ChkTurno( cTurno )

Local lRetorno := .T.
If cTurno # "999"
    lRetorno := ExistCpo( "SR6",cTurno )
Endif
Return lRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ ChkSemana  ³ Autor ³ Mauro               ³ Data ³28.11.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Validar a Semana  Digitado no ListBox                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ChkSemana( cMesAno,cTurno,cSemana )

Local nPos
Local cMesAno1 := Left( cMesAno,2 )+"/"+Right( cMesAno,4 )
Local lAchou   := .F.

cMesAno := Right( cMesAno,4 ) + Left( cMesAno,2 )
//cSemana := StrZero( Val( cSemana ),2 )
If cSemana = Space(2) .Or. Val( cSemana ) < 0 .Or. Val( cSemana ) > 52 
    HELP( " " , 1 , "SEMANAINV" )
    Return( .F. )
Endif

lAchou := .F.
If SRX->( dbSeek( RhTamFilial(cFilial) + "01" + cMesAno + cTurno + cSemana ) )
	lAchou := .T.
ElseIf SRX->( dbSeek( RhTamFilial(cFilial) + "01" + Subs(cMesAno,3,4) + cTurno + cSemana ) )
	lAchou := .T.
EndIf

If lAchou
    HELP( " " , 1 , "SEMANACAD" )
    Return( .F. )
Else
    nPos := Ascan (aCols ,{ |X|  X[1] = cMesAno1  .And. X[2] = cTurno .And. X[3] = cSemana } )
    If nPos > 0
        HELP( " " , 1 , "SEMANACAD" )
        Return( .F. )
    Endif
Endif
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ ChkDtFim   ³ Autor ³ Mauro               ³ Data ³28.11.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Validar Data Fim da Semana                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ChkDtFim( dDataIni,dDataFim )

If dDataIni > dDataFim .Or. ( dDataFim - dDataIni > 30 )
    Return( .F. )
Endif
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ Gravasem   ³ Autor ³ Mauro               ³ Data ³28.11.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Grava Todo o ListBox no arquivo Srx Parametro 01           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpea170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GravaSem()

Local j
Local nCount
Local cAno
Local cMes
Local cTurno
Local cSemana
Local cTxt
Local aDias
Local lAchou

dbSelectArea( "SRX" )
For nCount  := 1 To Len( aCols )
	cAno    := SubStr( aCols[nCount,1],4,4)
	cMes    := SubStr( aCols[nCount,1],1,2)
	cTurno  := aCols[nCount,2]
	cSemana := aCols[nCount,3]
	cTxt    := DtoS(CtoD(aCols[nCount,4])) + Space( 3 ) + DtoS(CtoD(aCols[nCount,5])) + Space( 4 )
	aDias   := aCols[nCount,6]
	For j := 1 To Len(aDias)
   	cTxt += If (aDias[j,1] ,"S","N")
	Next j

	If cAno # Space(2) .And. cMes # Space(2)
	 	lAchou := .F.
		If dbSeek( RhTamFilial(cFilial) + "01" + cAno + cMes + cTurno + cSemana )
			lAchou := .T.
		ElseIf dbSeek( RhTamFilial(cFilial) + "01" + Right(cAno,2) + cMes + cTurno + cSemana )
			lAchou := .T.
		EndIf

		If lAchou
			//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Altera‡„o ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÙ
         RecLock( "SRX" )
			If Len(AllTrim(RX_COD)) == 9
		      SRX->RX_COD     := cAno + cMes + cTurno + cSemana
			EndIf			
         SRX->RX_TXT := cTxt
         MsUnlock()
      Else
      	//ÚÄÄÄÄÄÄÄÄÄÄ¿
         //³ Inclus„o ³
         //ÀÄÄÄÄÄÄÄÄÄÄÙ
         RecLock( "SRX",.T. )
         SRX->RX_FILIAL  := cFilial
         SRX->RX_TIP     := "01"
         SRX->RX_COD     := cAno + cMes + cTurno + cSemana
         SRX->RX_TXT     := cTxt
         MsUnlock()
     Endif
	Endif
Next nCount

For nCount  := 1 To Len( aDelSem )
    cAno    := SubStr( aDelSem[nCount,1],4,4)
    cMes    := SubStr( aDelSem[nCount,1],1,2)
    cTurno  := aDelSem[nCount,2]
    cSemana := aDelSem[nCount,3]
	 lAchou := .F.
    If dbSeek( RhTamFilial(cFilial) + "01" + cAno + cMes + cTurno + cSemana )
	    lAchou := .T.
	 ElseIf dbSeek( RhTamFilial(cFilial) + "01" + Right(cAno,2) + cMes + cTurno + cSemana )
	    lAchou := .T.
    EndIf	 
	 
    If lAchou
       //ÚÄÄÄÄÄÄÄÄÄÄ¿
       //³ Exclus„o ³
       //ÀÄÄÄÄÄÄÄÄÄÄÙ
       RecLock( "SRX",.F.,.T. )
       dbDelete()
       MsUnlock()
    Endif
Next nCount

Return( Nil )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ EditSem  ³ Autor ³ Mauro                 ³ Data ³ 03.03.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela Para Editar Inclusao,Alteracao Ou Exclusao de Semanas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ EditSem(s(nPos,Opca)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nPos    = Poscisao No ListBox                              ³±±
±±³          ³ Opca    = Opcao escolhida atraves dos botoes               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION EditSem(nPos,Opca)

Local oDlg
Local nOpc1 := 0
Local aAux  := {}
Local nDias := 0
Local nCount
Local bSet15
Local bSet24

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

If Opca = 2 .Or. Opca = 3
    cMesAno := Left(aCols[nPos,1],2)+Right(aCols[nPos,1],4)
    cTurno  := aCols[nPos,2]
    cSemana := aCols[nPos,3]
    dDtIni  := dDtIant := CTOD(aCols[nPos,4])
    dDtFim  := dDtFant := CTOD(aCols[nPos,5])
    cDescTit := If (Opca = 2, oEmToAnsi(STR0023), oEmToAnsi(STR0024) ) //"Alteracao" ## "Exclusao"
Else
    cMesAno := Space(6)
    cTurno  := Space(3)
    cSemana := Space(2)
    dDtIni  := CTOD("  /  /    ")
    dDtFim  := CTOD("  /  /    ")
    cDescTit := oEmToAnsi(STR0025)//"Inclusao"
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize	:= MsAdvSize()
aAdvSize[5]	:=	394
aAdvSize[6]	:=  280
aAdvSize[3]	:=	200
aAdvSize[4]	:=  130
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 , 5 ,5 }					 
aAdd( aObjCoords , { 000 , 15 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 15 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 15 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 15 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 100 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

DEFINE MSDIALOG oDlg FROM  aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE cDescTit+STR0014 PIXEL //"Semana"   
    bSet15 := {|| nOpc1 := 1,oDlg:End()}
    bSet24 := {|| nOpc1 := 0,oDlg:End()}
    
	@ aObjSize[1][1], aObjSize[1][2] TO aObjSize[5][3], aObjSize[5][4] OF oDlg  PIXEL  

    @ aObjSize[1][1]+5, aObjSize[1][2]+5 SAY STR0012 SIZE 32, 7 OF oDlg PIXEL //"Mes/Ano"
    @ aObjSize[2][1]+5, aObjSize[2][2]+5 SAY STR0013 SIZE 35, 7 OF oDlg PIXEL //"Turno"
    @ aObjSize[3][1]+5, aObjSize[3][2]+5 SAY STR0014 SIZE 35, 7 OF oDlg PIXEL //"Semana"
    @ aObjSize[4][1]+5, aObjSize[4][2]+5 SAY STR0026 SIZE 35, 7 OF oDlg PIXEL //"Data Inicio"
	@ aObjSize[5][1]+5, aObjSize[5][2]+5 SAY STR0027 SIZE 35, 7 OF oDlg PIXEL //"Data Fim"

	@ aObjSize[1][1]+5, aObjSize[1][2]+50 MSGET cMesAno Picture "@R 99/9999" WHEN Opca = 1 Valid ChkMesAno( cMesAno )  SIZE 44, 10 OF oDlg PIXEL
 	@ aObjSize[2][1]+5, aObjSize[2][2]+50 MSGET cTurno  Picture '999' When Opca = 1 F3 "SR6" VALID ChkTurno( cTurno ) SIZE 44, 10 OF oDlg PIXEL
	@ aObjSize[3][1]+5, aObjSize[3][2]+50 MSGET cSemana Picture '99'  When Opca = 1 Valid ChkSemana( cMesAno,cTurno,cSemana ) SIZE 44, 10 OF oDlg PIXEL
    @ aObjSize[4][1]+5, aObjSize[4][2]+50 MSGET dDtIni  Valid  ! Empty( dDtIni )        SIZE 44, 10 OF oDlg PIXEL
    @ aObjSize[5][1]+5, aObjSize[5][2]+50 MSGET dDtFim  Valid ChkDtFim( dDtIni,dDtFim ) SIZE 44, 10 OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , Nil , Nil ) CENTERED

If nOpc1 = 1

   If Opca = 1    // Inclusao no Array
       aAux := {}
       dData := dDtIni
       nDias := (dDtFim - dDtIni) + 1
       For nCount := 1 To nDias
           Aadd( aAux, { .T., .F. ,aDiaSem[ Dow( dData ) ] + Space( 1 ) + StrZero(Day(dData),2) })
          ++dData
       Next nCount
       Aadd( aCols , { SubStr( cMesAno,1,2 )+'/'+Subs(cMesAno,3,4) ,;
		                 cTurno  , cSemana ,Dtoc(dDtIni) ,Dtoc(dDtFim) ,aAux } )
       aCols := aSort(aCols,,,{ |x,y| Right(x[1],2)+Left(x[1],2)+x[2]+x[3] < Right(y[1],2)+Left(y[1],2)+y[2]+y[3] })
   Elseif Opca = 2   // Alteracao no Array
        If dDtIni # dDtIant .Or. dDtFim # dDtFant
            aAux := {}
            dData := dDtIni
            nDias := (dDtFim - dDtIni) + 1
            For nCount := 1 To nDias
                Aadd( aAux, { .T., .F. ,aDiaSem[ Dow( dData ) ] + Space( 1 ) + StrZero(Day(dData),2) })
               ++dData
            Next nCount
            aCols[nPos,4] := Dtoc(dDtIni)
            aCols[nPos,5] := Dtoc(dDtFim)
            aCols[nPos,6] := aAux
        Endif
   Elseif Opca = 3  //--Exclusao no Array
       // -- Guarda os Deletados no Array aDelSem
       Aadd(aDelSem,{ aCols[nPos,1],aCols[nPos,2],aCols[nPos,3] })

       ADEL(aCols,nPos)
       ASIZE(aCols,Len(aCols)-1)

       //--Caso Todos tenham sido excluidos cria um com a primeira semana do ano
       If Len(aCols) = 0
          dData := Ctod("01/01/"+StrZero(Year(dDatabase),4))
          aAux := {}
          Aadd( aAux, { .T., .F. ,aDiaSem[ Dow( dData ) ] + Space( 1 ) + StrZero(Day(dData),2) })
          AADD(aCols,{"01/"+StrZero(Year(dDatabase),4),"999","01" ,Dtoc(dData),Dtoc(dData),aAux } )
       Endif
   Endif
Endif

Return nil
