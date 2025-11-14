// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 20     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "OFIOR600.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIOR600 ³ Autor ³ Emilton/Fabio         ³ Data ³ 21/11/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Agendamentos                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOR600

Local cDesc1		:=STR0001 //Impressao do agendamento
Local cDesc2 		:=""
Local cDesc3 		:=""
Local cAlias		:="VSO"                       
Local aRegistros	:= {}
Private nLin := 0
Private m_Pag:= 1
Private aPag := 1
Private nIte := 1
Private aReturn := { STR0002, 1,STR0003, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cTamanho:= "M"           		// P/M/G
Private Limite  := 132           		// 80/132/220
Private aOrdem  := {}           		// Ordem do Relatorio
Private cTitulo := STR0008    //Relacao de Agendamentos
Private cNomeRel:= "OFIOR600"
Private nLastKey:= 0
Private cPerg	 := "OFR600"      

DbSelectArea("VSO")

cNomeRel := SetPrint(cAlias,cNomeRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,,cTamanho)

If nLastKey == 27

   Return

Endif       

PERGUNTE("OFR600",.F.) 

SetDefault(aReturn,cAlias)



RptStatus( { |lEnd| ImpOR600(@lEnd,cNomeRel,cAlias) } , cTitulo )

If aReturn[5] == 1
     
   OurSpool( cNomeRel )

EndIf

Return                                              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_IMPR600ºAutor  ³Fabio               º Data ³  06/13/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ImpOR600(lEnd,cNomeRel,cAlias)

Local cObs := ""
Local nPos := 0
Local cFunAge  := ""
Local cGestor := ""
&& MV_PAR01 - Data inicial
&& MV_PAR02 - Hora inicial
&& MV_PAR03 - Data final
&& MV_PAR04 - Hora final
&& MV_PAR05 - Box
&& MV_PAR06 - Status
&& MV_PAR07 - Chv Veiculo
&& MV_PAR08 - Proprietario do veiculo
&& MV_PAR09 - Loja
&& MV_PAR10 - Nome do proprietario
&& MV_PAR11 - Funcionario do agendamento
&& MV_PAR12 - Numero de identificacao

@ FS_CABR600() , 00 psay  "" //Imprime o cabecalho - Rafael 13/02 - sexta feira!

DbSelectArea("VSO")
DbSetOrder(2)
DbSeek( xFilial("VSO") + Dtos(MV_PAR01) + MV_PAR02 , .T. )
      
SetRegua( VSO->(RecCount()) ) 

cQuebra := "INICIO"
Do While !Eof() .And. VSO->VSO_FILIAL == xFilial("VSO") ;
					.And. ( Empty(MV_PAR01) .Or. DTOS(VSO->VSO_DATAGE)+VSO->VSO_HORAGE >= Dtos(MV_PAR01) + MV_PAR02 ) ;
					.And. ( Empty(MV_PAR03) .Or. DTOS(VSO->VSO_DATAGE)+VSO->VSO_HORAGE <= Dtos(MV_PAR03) + MV_PAR04 )

	If ( ( Empty(MV_PAR05) .Or. VSO->VSO_NUMBOX == MV_PAR05 ) ;              
			.And. ( Empty(MV_PAR07) .Or. VSO->VSO_GETKEY == MV_PAR07 ) ;
			.And. ( Empty(MV_PAR08) .Or. VSO->VSO_PROVEI == MV_PAR08 ) ;
			.And. ( Empty(MV_PAR09) .Or. VSO->VSO_LOJPRO == MV_PAR09 ) ;
			.And. ( Empty(MV_PAR11) .Or. VSO->VSO_FUNAGE == MV_PAR11 ) ;
			.And. ( Empty(MV_PAR12) .Or. VSO->VSO_NUMIDE == MV_PAR12 ) )

		If !( Empty(MV_PAR06) .or. MV_PAR06 == 5 ) // Diferente de Todos
		    If Str(MV_PAR06,1) == "2" // Iniciado
	   			If VSO->VSO_STATUS $ "2/5" // 2=OS Aberta / 5=Orcamento Aberto
					DbSelectArea("VSO")
	   				DbSkip()
	   				Loop
	   			EndIf
		    Else
	   			If VSO->VSO_STATUS <> Str(MV_PAR06,1) // 1=Agendado / 3=Finalizado / 4=Cancelado
					DbSelectArea("VSO")
	   				DbSkip()
	   				Loop
	   			EndIf
		    EndIf
		EndIf

		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial("SA1")+VSO->VSO_PROVEI+VSO->VSO_LOJPRO)
		If ( Empty(MV_PAR10) .Or. SA1->A1_NOME == MV_PAR10 )
            
			if VSO->VSO_STATUS == "1"
				cStatus := STR0012
			Elseif VSO->VSO_STATUS == "2"
				cStatus := STR0013
			Elseif VSO->VSO_STATUS == "3"
				cStatus := STR0014
			Elseif VSO->VSO_STATUS == "4"
				cStatus := STR0015
			Else
				cStatus := STR0016
			Endif
			
			DbSelectArea("VON")
			DbSetOrder(1)
			DbSeek(xFilial("VON")+VSO->VSO_NUMBOX)
			DbSelectArea("VAI")
			DbSetOrder(1)
			DbSeek(xFilial("VAI")+VON->VON_CODPRO)
			
			if cQuebra <> dtos(VSO->VSO_DATAGE)
				@ FS_CABR600() , 00 psay STR0018+Transform(VSO->VSO_DATAGE,"@D")
				nLin++
			Endif
			
			@ FS_CABR600() , 00 psay space(5)+Transform(VSO->VSO_HORAGE,"@R 99:99")+" "+left(VSO->VSO_NUMBOX+space(3),3)+" "+left(VSO->VSO_STATUS+space(1),1)+" "+left(VSO->VSO_GETKEY+space(25),25)+" "+left(VSO->VSO_PROVEI+space(6),6)+" "+left(VSO->VSO_LOJPRO+space(2),2)+" "+left(SA1->A1_NOME+space(30),30)+"  "+Left(cStatus+space(16),16)+" "+VSO->VSO_PLAVEI+" "+Left(VAI->VAI_NOMTEC,18)
			DbSelectArea("VE1")
			DbSetOrder(1)
			DbSeek( xFilial("VE1") + VSO->VSO_CODMAR )
			DbSelectArea("VV2")
			DbSetOrder(1)
			DbSeek( xFilial("VV2") + VSO->VSO_CODMAR + VSO->VSO_MODVEI )
			@ FS_CABR600() , 00 psay  space(5)+left(SA1->A1_END+space(20),20)+" "+left(SA1->A1_MUN+space(19),19)+" "+left(SA1->A1_EST+space(2),2)+" "+left(SA1->A1_TEL+space(15),15)+" "+Substr(VE1->VE1_DESMAR,1,9)+" "+Substr(VV2->VV2_DESMOD,1,11)
			
			DbSelectArea("VAI")
			DbSetOrder(1)
			DbSeek(xFilial("VAI")+VSO->VSO_FUNAGE)
			
				cFunAge := VAI->VAI_NOMTEC
			
			If !Empty(VSO->VSO_GESTOR)
			
				DbSelectArea("VAI")
				DbSetOrder(1)
				DbSeek(xFilial("VAI")+VSO->VSO_GESTOR)
				
				cGestor := VAI->VAI_NOMTEC
				
			Else

				cGestor := space(TamSx3("VAI_NOMTEC")[1])  
			
			EndIf
			@ FS_CABR600() , 00 psay space(5)+STR0017+VSO->VSO_FUNAGE+Space(1)+cFunAge+space(10)+STR0019+cGestor
			
			DbSelectArea("VSP")
			DbSetOrder(1)
			If DbSeek( xFilial("VSP") + VSO->VSO_NUMIDE )
				Do While !Eof() .And. VSP->VSP_FILIAL+VSP->VSP_NUMIDE == xFilial("VSO") + VSO->VSO_NUMIDE
					@ FS_CABR600() , 00 psay  STR0004 //"Grupo  Descricao-------------- Cod Inc-------- Descricao------------------ Tempo"
					DbSelectArea("VSK")
					DbSetOrder(1)
					DbSeek( xFilial("VSK") + VSO->VSO_CODMAR + VSP->VSP_CODGRU )
					DbSelectArea("VSL")
					DbSetOrder(1)
					DbSeek( xFilial("VSL") + VSO->VSO_CODMAR + VSP->VSP_CODGRU + VSP->VSP_CODINC )
					@ FS_CABR600() , 00 psay  Transform(VSP->VSP_CODGRU,Repl("!",Len(VSP->VSP_CODGRU))) +" "+left(VSK->VSK_DESGRU+space(26),26)+" "+VSP->VSP_CODINC+" "+Substr(VSL->VSL_DESINC,1,27)+" "+Transform(VSP->VSP_TEMPAD,"@R 99:99")
					DbSelectArea("VSP")
					DbSkip()
				EndDo	
			EndIf
	
			DbSelectArea("SYP")
			DbSetOrder(1)
			If DbSeek( xFilial("SYP") + VSO->VSO_OBSMEM )
				cObs := ""
				While !eof() .and. xFilial("SYP")+VSO->VSO_OBSMEM == SYP->YP_FILIAL+SYP->YP_CHAVE
					nPos := AT("\13\10",SYP->YP_TEXTO)
					if nPos > 0
						nPos -= 1
					Else
						nPos := Len(SYP->YP_TEXTO)
					Endif
					cObs := alltrim(Substr(SYP->YP_TEXTO,1,nPos))
					If !Empty(cObs)
						@ FS_CABR600() , 05 psay "- " + cObs
					EndIf
					SYP->(DbSkip())
				Enddo
			EndIf
	
			@ FS_CABR600() , 00 psay  ""
	
	   EndIf   

	EndIf   
	
	IncRegua()
	
	cQuebra := dtos(VSO->VSO_DATAGE)
	
	DbSelectArea("VSO")
	DbSkip()
	
EndDo	
                

Eject

Set Printer to
Set Device  to Screen

MS_Flush()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_CABR600ºAutor  ³Fabio               º Data ³  06/13/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cabecalho                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_CABR600()

//Private cTitulo , cabec1 , cabec2 , nomeprog , tamanho , nCaracter
Private cbTxt,cbCont,cString,Li,wnRel,cTitulo,cabec1,cabec2,nomeprog,tamanho,nCaracter

cbTxt    := Space(10)
cbCont   := 0
cString  := "TRA"
Li       := 80
wnRel    := "OFIOR600"

cTitulo:= STR0005 //Relatorio de agendamento
cabec1 := STR0006 //Data      Hora Box S Chv Veiculo               Propr. Lj Nome                   
cabec2 := STR0007 //Endereco             Cidade              UF Telefone        Marca     Modelo
    

nomeprog	:="OFIOR600"
tamanho	:="M"
nCaracter:=15
                                     
If nLin == 0 .Or. nLin >= 63
	nLin := cabec(ctitulo,cabec1,cabec2,nomeprog,tamanho,nCaracter) + 2   
Else
	nLin++
EndIf   

Return( nLin )

Function Ofr600vhor(nPar)
Local lRet := .t.
if nPar == 1
	IF val(Substr(MV_PAR02,1,2))>23 .OR. val(Substr(MV_PAR02,3,2))>60 .OR. val(Substr(MV_PAR02,1,2))<0 .OR. val(Substr(MV_PAR02,3,2))<0
		MsgAlert(STR0009,STR0010)   //Hora Inicial InvalidA ### Atencao
		lRet := .f.
	endif  
else
	IF val(Substr(MV_PAR04,1,2))>23 .OR. val(Substr(MV_PAR04,3,2))>60 .OR. val(Substr(MV_PAR04,1,2))<0 .OR. val(Substr(MV_PAR04,3,2))<0
		MsgAlert(STR0011,STR0010)    //Hora Final Invalida ### Atencao
		lRet := .f.
	Endif
endif  
Return(lRet)
