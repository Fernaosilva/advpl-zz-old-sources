#INCLUDE "MATA815.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ DATA   ณ BOPS ณPROGAMADณALTERACAO                            			   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ14/09/05ณ003044ณA.Veiga ณ(FNC) Criado um tipo 7 no SXB para concatenar a    ณฑฑ
ฑฑณ        ณ      ณ        ณstring de busca no SX5. Quando o get estava preen- ณฑฑ
ฑฑณ        ณ      ณ        ณchido nao estava trazendo os dados corretamente na ณฑฑ
ฑฑณ        ณ      ณ        ณconsulta padrao F3                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ MATA815  ณ Autor ณ Fernando Machima      ณ Data ณ 26/04/04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Programa de manutencao da numeracao corrente(Loc.Guatemala)ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Faturamento/SigaLoja                                       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function MATA815()

Local nTamDoc    := TamSX3("L1_DOC")[1]
Local oDlg
Local oFnt 
Local oSerieNF
Local oSerieNCC  
Local oSerieNDC  
Local oNumNF
Local oNumNCC    
Local oNumNDC    
Local cSXBNF    := "01"   
Local cSXBNCC   := "01"   
Local cSXBNDC   := "01"   
Local bValidDoc := {|cExpr| ExistCpo("SX5",cExpr) }

Private lSeqEspecie  := GetMV("MV_SEQESPE",,.F.)	
Private nTamSerie    := TamSX3("L1_SERIE")[1]
Private cSerieNF     := Space(nTamSerie)
Private cSerieNCC    := Space(nTamSerie)
Private cSerieNDC    := Space(nTamSerie)
Private cNumNF       := Space(nTamDoc)
Private cNumNCC      := Space(nTamDoc)
Private cNumNDC      := Space(nTamDoc)
Private aNumAnterior := {}  //Series e numeros antes da modificacao
Private aNumAtual    := {}  //Series e numeros apos a modificacao
Private aNumModif    := {}  //Apenas series e numeros modificados para so travar no SX5 os registros modificados

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ                 ****** Descrico dos Arrays aNumX *******              ณ
//รฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
//ณ Dimensoes  ณ Descrico						 					       ณ
//รฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
//ณ 	  1	   ณ Tipo do documento(NF, NCC, NDC)			               ณ
//ณ 	  2	   ณ Serie      					 						   ณ
//ณ 	  3	   ณ Numero do documento        	  						   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ		 --------- TABELA AB do SX5 ---------		ณ
//ณ X5_CHAVE           X5_DESCRI                    ณ
//ณ  NCC        <serie corrente da NCC>             ณ
//ณ  NDC        <serie corrente da NDC>             ณ
//ณ  NF         <serie corrente da NF >             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//A tabela AC permite o controle da numeracao dos documentos pela especie, ou seja, uma
//Nota Fiscal de serie "A" pode ser emitida sem que afete a sequencia da Nota de Credito 
//de serie "A". Este controle eh ativado pelo parametro MV_SEQESPE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ		 --------- TABELA AC do SX5 ---------		ณ
//ณ X5_CHAVE           X5_DESCRI                    ณ
//ณ  NCCX       <numero corrente da NCC serie X>    ณ
//ณ  NCCY       <numero corrente da NCC serie Y>    ณ
//ณ  NDCZ       <numero corrente da NDC serie Z>    ณ
//ณ  NF A       <numero corrente da NF  serie A>    ณ
//ณ  NF B       <numero corrente da NF  serie B>    ณ
//ณ  ...                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


//Solicitacao de senha para acesso a rotina
If !Mt815Senha()
   Return 
EndIf

AjustaSXB()

If lSeqEspecie
   cSXBNF    := "CHA"   
   cSXBNCC   := "CHB"      
   cSXBNDC   := "CHD"      
EndIf

DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0001) FROM 0,0 TO 230,360 OF oDlg PIXEL   //Configuracao da Numeracao dos Documentos

DEFINE FONT oFnt NAME "Arial" SIZE 08,12 

@05,005  TO 100,170 PIXEL                                   
@15,015  SAY STR0002 PIXEL        //"Tipo de documento"                                        
@15,090  SAY STR0003 PIXEL        //"Serie"                                        
@15,120  SAY STR0004 PIXEL        //"Numero"                                        
@18,015  SAY Replicate("-",23) PIXEL        
@18,090  SAY Replicate("-",07) PIXEL        
@18,120  SAY Replicate("-",10) PIXEL        

@ 26,13 SAY STR0023 SIZE 50,15 OF oDlg PIXEL;  //"Nota Fiscal"
  CENTER COLOR CLR_HBLUE FONT oFnt
@ 27,88  MSGET oSerieNF VAR cSerieNF PICTURE "@!" F3 cSXBNF VALID Eval(bValidDoc,IIf(lSeqEspecie,"AC"+"NF "+cSerieNF,"01"+cSerieNF)) .And.;
  Mt815RetNum(@cSerieNF,@cNumNF,@oNumNF,"NF") PIXEL SIZE 10,7 OF oDlg          
@ 27,120 MSGET oNumNF   VAR cNumNF   PICTURE "@!" PIXEL WHEN .F. SIZE 20,7 OF oDlg

@ 42,13 SAY STR0007 SIZE 50,15 OF oDlg PIXEL;  //"Nota de Credito"
  CENTER COLOR CLR_HBLUE FONT oFnt
@ 43,88  MSGET oSerieNCC VAR cSerieNCC PICTURE "@!" F3 cSXBNCC VALID Eval(bValidDoc,IIf(lSeqEspecie,"AC"+"NCC"+cSerieNCC,"01"+cSerieNCC)) .And.;
  Mt815RetNum(@cSerieNCC,@cNumNCC,@oNumNCC,"NCC") PIXEL SIZE 10,7 OF oDlg
@ 43,120 MSGET oNumNCC   VAR cNumNCC   PICTURE "@!" PIXEL WHEN .F. SIZE 20,7 OF oDlg

@ 58,13 SAY STR0008 SIZE 48,15 OF oDlg PIXEL;  //"Nota de Debito"
  CENTER COLOR CLR_HBLUE FONT oFnt
@ 59,88  MSGET oSerieNDC VAR cSerieNDC PICTURE "@!" F3 cSXBNDC VALID Eval(bValidDoc,IIf(lSeqEspecie,"AC"+"NDC"+cSerieNDC,"01"+cSerieNDC)) .And.;
  Mt815RetNum(@cSerieNDC,@cNumNDC,@oNumNDC,"NDC") PIXEL SIZE 10,7 OF oDlg
@ 59,120 MSGET oNumNDC   VAR cNumNDC   PICTURE "@!" PIXEL WHEN .F. SIZE 20,7 OF oDlg

DEFINE SBUTTON oBtnOK FROM	100,110 TYPE 1 ENABLE OF oDlg ACTION (If(Mt815VldRes(),(Mt815AtuSX5(),oDlg:End()),NIL))
DEFINE SBUTTON FROM 100,142 TYPE 2 ENABLE OF oDlg ACTION oDlg:End()

ACTIVATE DIALOG oDlg ON INIT (Mt815Ini(@oSerieNCC,@oSerieNDC,@oNumNCC,@oNumNDC,@oSerieNF,@oNumNF));
CENTERED

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณMt815AtuSXณ Autor ณ Fernando Machima      ณ Data ณ27/04/2004ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualizar o SX5 de acordo com a numeracao selecionada      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Faturamento/SigaLoja - Loc. Guatemala                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function Mt815AtuSX5()

Local lLockTudo  := .T.
Local lAtualiza  := .F.
Local nContErr   := 0
Local nI       
Local nPosNum    := 0
Local aRecnoSer  := {}  //Contem os recnos dos registros da tabela AB do SX5
Local aRecnoNum  := {}  //Contem os recnos dos registros da tabela 01 do SX5
Local cExpressao := ""

If Len(aNumModif) == 0
    //"Atencao!"###"Como nao foi modificada nenhuma informacao com relacao as series e "            
    //"numeros atuais, nao foi atualizado nenhum registro no arquivo de "###"controle de numeracao de documentos."###"Ok"      
    Aviso(STR0009,STR0025+chr(13)+STR0018+chr(13)+STR0027,{STR0011})  
    Return .T.
EndIf

While .T.
   dbSelectArea("SX5")
   dbSeek( cFilial+"AB" )
   lLockTudo := .T.
   While cFilial+"AB" == X5_FILIAL+X5_TABELA
      //Verifica se o registro foi modificado
      nPosNum  := Ascan(aNumModif,{|x| x[1] == AllTrim(SX5->X5_CHAVE)})
      If nPosNum == 0
         DbSkip()
         Loop
      EndIf
      
      If !MSRLock() 
		 lLockTudo := .F.
		 Exit
      Endif
				
	  Aadd(aRecnoSer,{Recno(),aNumModif[nPosNum][1]})
	  DbSkip()
   EndDo				
   
   //Verifica se foi possivel travar todos os registros do SX5
   If !lLockTudo
      nContErr++
	  If nContErr > 10
	     dbSeek( cFilial+"AB" )
		 While cFilial+"AB" == X5_FILIAL+X5_TABELA
			MsRUnlock()
			dbSkip()
		 EndDo
		 //"Atencao!"###"A tabela 'AB' do arquivo de controle de numeracao esta travado por outro usuario do sistema."
		 //"Nao foi possivel efetuar a operacao!"###"Ok"      
		 Aviso(STR0009,STR0012+chr(13)+STR0013,{STR0011})  
		 nContErr := 0
      EndIf
	  Inkey(1)
	  Loop
   EndIf
   Exit
EndDo

If lLockTudo
    cExpressao := IIf(lSeqEspecie,cFilial+"AC",cFilial+"01")
	While .T.
		dbSelectArea("SX5")
		dbSeek( cExpressao )
		lLockTudo := .T.
		While cExpressao == X5_FILIAL+X5_TABELA
		    
		    If lSeqEspecie
		       nPosNum  := Ascan(aNumModif,{|x| Padr(x[4],3)+Padr(x[2],nTamSerie) == Padr(SX5->X5_CHAVE,6)})
		    Else  
		       nPosNum  := Ascan(aNumModif,{|x| Padr(x[2],nTamSerie) == Padr(SX5->X5_CHAVE,nTamSerie)})		    
		    EndIf   
            //Verifica se o registro foi modificado
            If nPosNum == 0
               DbSkip()
               Loop
            EndIf
				
			If !MSRLock()
				lLockTudo := .F.
				Exit
			Endif

			Aadd(aRecnoNum,{Recno(),aNumModif[nPosNum][1]})
			DbSkip()
		EndDo
		
		//Verifica se foi possivel travar todos os registros do SX5
		If !lLockTudo
			nContErr++
			If nContErr > 10
				dbSeek( cExpressao )
				While cExpressao == X5_FILIAL+X5_TABELA
					MsRUnlock()
					dbSkip()
				EndDo
				//"Atencao!"###"A tabela de controle de numeracao esta travada por outro usuario do sistema."      
				//"Nao foi possivel efetuar a operacao!"###"Ok"
				Aviso(STR0009,STR0017+chr(13)+STR0013,{STR0011})
				nContErr := 0
			EndIf
			Inkey(1)
			Loop
		EndIf
		Exit
	EndDo
	//Atualiza o SX5, tabelas AB e 01
	If lLockTudo
	   For nI := 1 to Len(aRecnoSer)
	   	  nPosNum  := Ascan(aNumModif,{|x| x[1] == aRecnoSer[nI][2]})
	   	  DbGoto(aRecnoSer[nI][1])
	   	  If nPosNum > 0
	         RecLock("SX5",.F.)
	         SX5->X5_DESCRI   := aNumModif[nPosNum][2]
	         SX5->X5_DESCSPA  := aNumModif[nPosNum][2]	         
	         SX5->X5_DESCENG  := aNumModif[nPosNum][2]	         
	         MsUnlock()
	         lAtualiza        := .T.
	      EndIf   
	   Next nI      
	   For nI := 1 to Len(aRecnoNum)
	   	  nPosNum  := Ascan(aNumModif,{|x| x[1] == aRecnoNum[nI][2]})
	   	  DbGoto(aRecnoNum[nI][1])
	   	  If nPosNum > 0
	         RecLock("SX5",.F.)
	         SX5->X5_DESCRI   := aNumModif[nPosNum][3]
	         SX5->X5_DESCSPA  := aNumModif[nPosNum][3]	         
	         SX5->X5_DESCENG  := aNumModif[nPosNum][3]	         
	         MsUnlock()
	         lAtualiza        := .T.	         
	      EndIf   
	   Next nI      	   
	EndIf
EndIf

//Liberando registros locados da tabela AB
For nI := 1 to Len(aRecnoSer)
   dbGoto(aRecnoSer[nI][1])
   MsRUnlock()
Next nI

//Liberando registros locados da tabela 01
For nI := 1 to Len(aRecnoNum)
   dbGoto(aRecnoNum[nI][1])
   MsRUnlock()
Next nI

If lAtualiza        
   Aviso(STR0009,STR0019,{STR0011})  //"Atencao!"###"Atualizacao efetuada com sucesso!"###"Ok"      
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณMt815Ini  ณ Autor ณ Fernando Machima      ณ Data ณ27/04/2004ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณInicializa os Gets com as series e numeros utilizados atual-ณฑฑ
ฑฑณ          ณmente                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Faturamento/SigaLoja - Loc. Guatemala                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function Mt815Ini(oSerieNCC,oSerieNDC,oNumNCC,oNumNDC,oSerieNF,oNumNF)

Local cTipoDoc  := ""
Local cNumero   := ""
Local aDocs     := {}
Local nPosTipoDoc := 0
Local nTamSerie := TamSX3("L1_SERIE")[1]
Local nX

//Busca as series utilizadas atualmente na tabela AB
DbSelectArea("SX5")
If DbSeek(xFilial("SX5")+"AB")
   While !Eof() .And. xFilial() == SX5->X5_FILIAL .And. SX5->X5_TABELA == "AB"
      cTipoDoc  := AllTrim(SX5->X5_CHAVE)
      If cTipoDoc == "NF"
         cSerieNF  := Padr(X5Descri(),nTamSerie)
         Aadd(aNumAnterior,{"NF",cSerieNF,"",cTipoDoc})
         Aadd(aDocs,{Padr(cSerieNF,6),cTipoDoc})
      ElseIf cTipoDoc == "NCC"
         cSerieNCC  := Padr(X5Descri(),nTamSerie)
         Aadd(aNumAnterior,{"NCC",cSerieNCC,"",cTipoDoc})                        
         Aadd(aDocs,{Padr(cSerieNCC,6),cTipoDoc})         
      ElseIf cTipoDoc == "NDC"                           
         cSerieNDC  := Padr(X5Descri(),nTamSerie)      
         Aadd(aNumAnterior,{"NDC",cSerieNDC,"",cTipoDoc})                        
         Aadd(aDocs,{Padr(cSerieNDC,6),cTipoDoc})                  
      EndIf
      DbSkip()
   End   
EndIf

//Busca os numeros atuais dos documentos na tabela '01' ou 'AC' considerando as series armazenadas acima 
For nX := 1 to Len(aDocs)
   If !lSeqEspecie
      If DbSeek(xFilial("SX5")+"01"+aDocs[nX][1])
         cNumero     := AllTrim(X5Descri())
         nPosTipoDoc := Ascan(aNumAnterior,{|x| Alltrim(x[1]) == AllTrim(aDocs[nX][2])})
	     If nPosTipoDoc > 0
	        aNumAnterior[nPosTipoDoc][3]  := cNumero
	     EndIf   	     
	     If aDocs[nX][2] == "NF"  
	        cNumNF   := cNumero
	     ElseIf aDocs[nX][2] == "NCC"
	        cNumNCC  := cNumero
	     ElseIf aDocs[nX][2] == "NDC"
	        cNumNDC  := cNumero
	     EndIf
      EndIf
   Else
      If DbSeek(xFilial("SX5")+"AC"+Padr(aDocs[nX][2],nTamSerie)+aDocs[nX][1])
         cNumero     := AllTrim(X5Descri())
         nPosTipoDoc := Ascan(aNumAnterior,{|x| Padr(x[1],nTamSerie) == Padr(aDocs[nX][2],nTamSerie)})
	     If nPosTipoDoc > 0
	        aNumAnterior[nPosTipoDoc][3]  := cNumero
	     EndIf   	     
	     If aDocs[nX][2] == "NF"  
	        cNumNF   := cNumero
	     ElseIf aDocs[nX][2] == "NCC"
	        cNumNCC  := cNumero
	     ElseIf aDocs[nX][2] == "NDC"
	        cNumNDC  := cNumero
	     EndIf
      EndIf      
   EndIf      
Next nX   

oSerieNCC:Refresh()
oSerieNDC:Refresh()
oNumNCC:Refresh()
oNumNDC:Refresh()
oSerieNF:Refresh()
oNumNF:Refresh()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณMt815RetNuณ Autor ณ Fernando Machima      ณ Data ณ29/04/2004ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณRetorna o numero do documento utilizado atualmente, gravado ณฑฑ
ฑฑณ          ณna tabela 01 do SX5                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Faturamento/SigaLoja - Loc. Guatemala                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Mt815RetNum(cSerie,cNumero,oNumero,cTipoDoc)

Local lRetNum  := .F.

DbSelectArea("SX5")
If !lSeqEspecie
   lRetNum  := DbSeek(xFilial("SX5")+"01"+cSerie)
ElseIf cTipoDoc == "NF" 
   lRetNum  := DbSeek(xFilial("SX5")+"AC"+"NF "+cSerie)   
ElseIf cTipoDoc == "NCC" 
   lRetNum  := DbSeek(xFilial("SX5")+"AC"+"NCC"+cSerie)
ElseIf cTipoDoc == "NDC" 
   lRetNum  := DbSeek(xFilial("SX5")+"AC"+"NDC"+cSerie)   
EndIf   
If lRetNum
   cNumero  := AllTrim(X5Descri())
EndIf
oNumero:Refresh()

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMt815SenhaบAutor  ณFernando Machima    บ Data ณ  19/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณPermite fazer a operacao somente com senha de usuario auto- บฑฑ
ฑฑบ          ณrizado                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA815                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Mt815Senha()

Local oDlg1
Local oUser
Local oPass
Local lRet 		:= .T.
Local cUser		:= Space(15)
Local cSenha	:= Space(06)

DEFINE MSDIALOG oDlg1 FROM 200,250 TO 300,450 TITLE STR0014 PIXEL //"Senha"
@ 0.5,01 SAY OemToAnsi(STR0015) SIZE 78,17 OF oDlg1 //"Usuario"
@ 1.2,01 MSGET oUser VAR cUser OF oDlg1 SIZE 55,08
@ 2.0,01 SAY OemToAnsi(STR0014) OF oDlg1 //"Senha"
@ 2.7,01 MSGET oPass VAR cSenha PASSWORD OF oDlg1  SIZE 55,08
DEFINE SBUTTON FROM 15,65 TYPE 1 ACTION {||(If(Mt815VldSenha(cUser,cSenha),(lRet:=.T.,oDlg1:End()),lRet:=.F.))} ENABLE OF oDlg1
DEFINE SBUTTON FROM 30,65 TYPE 2 ACTION {||(lRet:=.F.,oDlg1:End())} ENABLE OF oDlg1
ACTIVATE MSDIALOG oDlg1

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMt815VldSeบAutor  ณFernando Machima    บ Data ณ  19/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณValida a senha digitada para a operacao                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA815                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Mt815VldSenha(cUser,cSenha)

Local lRet	:= .T.

// Verifica se o usuario digitado, tem permissao de realizar a operacao
If !(AllTrim(cUser)$AllTrim(GetMv("MV_NDOCUSR",,"Administrador")))
	Aviso(STR0009,STR0016,{STR0011})  //"Atencao"###"Este usuario nao tem permissao para realizar a operacao!"###"Ok"      
	lRet:=.F.
EndIf

// Pesquisa no arquivo de senhas o usuario e valida a senha digitada
If lRet
	PswOrder(2)
	PswSeek(cUser,.T.)
	If !PswName(cSenha)
		HELP("",1,"INVSENHA")
		lRet := .F.
	EndIf
EndIf

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMt815VldReบAutor  ณFernando Machima    บ Data ณ  29/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณValida se ha resolucao para todas as series e numeros       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA815                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Mt815VldRes()

Local lRet  := .T.
Local lModificado:= .F.
Local lFoundDoc  := .F.
Local nX
Local nPosNumAnt := 0
Local cTipoDoc   := ""
Local cLabelDoc  := ""

If Empty(cNumNF) .Or. Empty(cNumNCC) .Or. Empty(cNumNDC)
   Aviso(STR0009,STR0010,{STR0011})   //"Atencao!"###"Preencher o novo numero de todos os documentos listados."###"Ok"      
   Return .F.
EndIf   

aNumAtual  := {}
aNumModif  := {}

Aadd(aNumAtual,{"NF",cSerieNF,cNumNF,"NF"})
Aadd(aNumAtual,{"NCC",cSerieNCC,cNumNCC,"NCC"})
Aadd(aNumAtual,{"NDC",cSerieNDC,cNumNDC,"NDC"})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Preenche o array aNumModif apenas com os dados modificados   ณ
//ณ para agilizar a atualizacao do SX5                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:= 1 to Len(aNumAtual)
   nPosNumAnt  := Ascan(aNumAnterior,{|x| x[4] == aNumAtual[nX][1]})   
   If nPosNumAnt > 0
      lModificado  := aNumAnterior[nPosNumAnt][2] != aNumAtual[nX][2] .Or. ;
                      aNumAnterior[nPosNumAnt][3] != aNumAtual[nX][3]
      If lModificado
         Aadd(aNumModif,{aNumAtual[nX][1],aNumAtual[nX][2],aNumAtual[nX][3],aNumAtual[nX][4]})         
      EndIf                    
   EndIf   
Next nX

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verificar se as numeracoes estao autorizadas pela SAT        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len(aNumModif)                                
   If aNumModif[nX][1] == "NCC"
      cTipoDoc  := "2"                             
      cLabelDoc := STR0007  //"Nota de Credito"         
   ElseIf aNumModif[nX][1] == "NDC"                  
      cTipoDoc  := "3"      
      cLabelDoc := STR0008  //"Nota de Debito" 
   Else
      cTipoDoc  := "1"               
      cLabelDoc := STR0023  //"Nota Fiscal"            
   EndIf
   //Verifica se ha resolucao para os numeros
   If !(lRet  := ValNumSAT(aNumModif[nX][2],aNumModif[nX][3],cTipoDoc))    
      //"Atencao!"###"O documento "###" de numeracao "###"nao esta autorizado por resolucao. Entre em contato com a SAT."###"Ok"                        
      Aviso(STR0009,STR0020+cLabelDoc+STR0021+aNumModif[nX][2]+"/"+aNumModif[nX][3]+;
            STR0022,{STR0011})  
      Exit      
   EndIf
Next nX

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verificar se jah nao existem documentos com as numeracoes se-ณ
//ณ lecionadas                                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lRet
	For nX := 1 to Len(aNumModif)
		If aNumModif[nX][1] == "NCC"
			cTipoDoc  := "04"
            cLabelDoc := STR0007  //"Nota de Credito"         			
		ElseIf aNumModif[nX][1] == "NDC"
			cTipoDoc  := "02"
            cLabelDoc := STR0008  //"Nota de Debito" 			
		Else
			cTipoDoc  := "01"
            cLabelDoc := STR0023  //"Nota Fiscal"      						
		EndIf
		//NF ou NDC
		If cTipoDoc $ "01|02"
		   lFoundDoc  := .F.		
		   DbSelectArea("SF2")
		   DbSetOrder(1)
		   If DbSeek(xFilial("SF2")+aNumModif[nX][3]+aNumModif[nX][2])
			  While !Eof() .And. SF2->F2_FILIAL == xFilial("SF2") .And. ;
			     SF2->F2_DOC+SF2->F2_SERIE == aNumModif[nX][3]+aNumModif[nX][2] .And. ; 
			     !lFoundDoc

			     If SF2->F2_FORMUL == "N"
			        DbSkip()
			        Loop
			     End
			     
			     If SF2->F2_TIPODOC != cTipoDoc
			        DbSkip()
			        Loop
			     End
			     
			     lFoundDoc  := .T.
			  EndDo
		   EndIf	  
		//NCC   
		ElseIf cTipoDoc == "04"   
		   lFoundDoc  := .F.
		   DbSelectArea("SF1")
		   DbSetOrder(1)
		   If DbSeek(xFilial("SF1")+aNumModif[nX][3]+aNumModif[nX][2])
			  While !Eof() .And. SF1->F1_FILIAL == xFilial("SF1") .And. ;
			     SF1->F1_DOC+SF1->F1_SERIE == aNumModif[nX][3]+aNumModif[nX][2] .And. ; 
			     !lFoundDoc

			     If SF1->F1_FORMUL == "N"
			        DbSkip()
			        Loop
			     End
			     
			     If SF1->F1_TIPODOC != cTipoDoc
			        DbSkip()
			        Loop
			     End
			     
			     lFoundDoc  := .T.
			  EndDo
		   EndIf	  		
		EndIf
		If lFoundDoc
			//"Atencao!"###"O documento "###" de numeracao "###" ja existe na base de dados."###"Ok"
			Aviso(STR0009,STR0020+cLabelDoc+STR0021+aNumModif[nX][2]+"/"+aNumModif[nX][3]+;
			STR0024,{STR0011})		
			lRet  := .F.
			Exit
		EndIf
	Next nX
EndIf

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSXB บAutor  ณAndre Veiga         บ Data ณ  14/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณFaz o ajuste no SXB da base do KRMS                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณApaga o registro tipo 6 da consulta SXB dos aliases CHA, CHBบฑฑ
ฑฑบ          ณe CHD. Este filtro foi retirado do Atusx a partir da versao บฑฑ
ฑฑบ          ณ8.11 Release 3                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMATA815                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSXB
Local aArea 	:= GetArea()					// Salva ambiente atual
Local aSXBArea	:= SXB->( GetArea() )			// Salva o ambiente do SXB
Local aAliases	:= { "CHA", "CHB", "CHD" }		// Array com os alias para serem alterados
Local nAliases	:= Len( aAliases )				// Tamanho do array aAliases
Local nX		:= 0							// Variavel auxiliar para looping

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Retira o filtro (XB_TIPO = 6) das consultas CHA, CHB e CHD           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea( "SXB" )
For nX := 1 to nAliases
	If !dbSeek( aAliases[nX]+"7" )
		RecLock( "SXB", .T. )
		SXB->XB_ALIAS 	:= aAliases[nX]
		SXB->XB_TIPO	:= "7"
		SXB->XB_SEQ		:= "04"
		SXB->XB_CONTEM	:= "Mt815SXB7(" + Alltrim( Str( nX ) ) + ")"
		MsUnlock()	
	Endif
Next nX

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Restaura ambiente                                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SXB->( RestArea( aSXBArea ) )
RestArea( aArea )
*/
Return Nil
                     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMt815SXB7 บAutor  ณAndre Veiga         บ Data ณ  14/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณRetorno para a consulta SXB do tipo 7                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNa consulta SXB no SX5 com SubString o protheus so' mostra  บฑฑ
ฑฑบ          ณo registro corretamente se for dada a consulta toda e nao   บฑฑ
ฑฑบ          ณapenas a parte final dela, por isto, esta funcao foi criada บฑฑ
ฑฑบ          ณpara concatenar o inicio da busca da chave do X5_CHAVE      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณConsultas tipo 7 dos CHA, CHB e CHD do SX5                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Mt815SXB7( nTipo )
Local cRet 	:= ""

Do Case 
	Case nTipo == 1
		cRet := "NF "
	Case nTipo == 2
		cRet := "NCC"
	Case nTipo == 3
		cRet := "NDC"
EndCase

Return cRet
