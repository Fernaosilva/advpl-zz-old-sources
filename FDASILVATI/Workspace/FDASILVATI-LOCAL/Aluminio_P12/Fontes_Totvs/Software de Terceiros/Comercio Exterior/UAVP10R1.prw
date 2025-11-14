#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"   
#include "EEC.CH"
#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)

/*
Funcao      : UAVP10R1
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizar os dicionários de dados do Protheus 10 Release 1
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 27/04/07
Revisao     :
Obs.        :
*/

User Function UAVP10R1(lAmbiente)
Private aArqUpd	 := {}
Default lAmbiente := .F.

Begin Sequence
   
   If SetMdiChild()
      MsgInfo("A rotina de update não pode ser executada em modo MDI." + ENTER + "Favor executar o sistema em modo SDI para efetuar a atualização." + ENTER + "Exemplo: Executar 'SigaEEC' a partir do SmartClient.", "Atenção")
      Final("Favor atualizar o ambiente.")
      Break
   EndIf

   lHistorico := MsgYesNo("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo."+;
                            "Faça um backup dos dicionários e da Base de Dados antes da atualização.",;
                            "Atenção")

   If !lAmbiente
     lEmpenho	  := .F.
     lAtuMnu	  := .F.
     Set Dele On
     cArqEmp := "SigaMat.Emp"
     __cInterNet := Nil                                        
                                                             
    Private cMessage
    Private aREOPEN	 := {}
    Private oMainWnd

      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do Dicionário"

      Activate Window oMainWnd ;
          On Init If(lHistorico,(Processa({|lEnd| UPDProc(@lEnd)},;
                                            "Processando",;
                                            "Aguarde , Processando Preparação dos Arquivos",;
                                            .F.) , Final("Atualização efetuada.")),;    
                                            oMainWnd:End())
   Else
      If lHistorico
         Processa({|lEnd| UPDProc(@lEnd)}, "Processando", "Aguarde , Processando Preparação dos Arquivos", .F.)
      EndIf
   EndIf
   
End Sequence

Return lHistorico


/*
Funcao      : X3Atu()
Parametros  : aSX3
Retorno     : Nenhum
Objetivos   : Atualizar SX3
Autor       : Alessandro Alves Ferreira - AAF
Data/Hora   : 27/05/2008
Revisao     : Saimon Vinicius Gava - Compatibilizando para a P10 07/08/2008
Obs.        : 
*/
***************************
Static Function X3Atu(aSX3)
***************************
Local lSX3 := .F.
Local i, j
Local aEstrut:={}
Local cAlias := ""
Local cTexto := ""

   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
               "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
               "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
               "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

ProcRegua(Len(aSX3))

SX3->( DbSetOrder(2) )

For i:= 1 To Len(aSX3)
   If !Empty(aSX3[i][1])
	  If !SX3->( DbSeek(aSX3[i,3]) )
	     lSX3 := .T.
		 If aScan(aArqUpd,{|x| x == AllTrim(aSX3[i][1])}) == 0 //!(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,AllTrim(aSX3[i,1]))
		 EndIf
         
         RecLock("SX3",.T.)
		 For j:=1 To Len(aSX3[i])
			 If FieldPos(aEstrut[j]) > 0 .AND. aSX3[i,j] != nil
				SX3->(FieldPut(FieldPos(aEstrut[j]),aSX3[i,j]))
			 EndIf
		 Next j
		 SX3->(dbCommit())
		 SX3->(MsUnLock())
		 
	  ElseIf aScan(aArqUpd,{|x| x == AllTrim(aSX3[i][1])}) == 0 .AND. ChkFile(aSX3[i,1]) .AND. (aSX3[i,1])->(FieldPos(aSX3[i,3])) == 0
	     lSX3 := .T.
	     cAlias += aSX3[i,1]+"/"
		 aAdd(aArqUpd,AllTrim(aSX3[i,1]))
	  EndIf
   EndIf
   IncProc("Atualizando Dicionario de Dados...")
Next i

If lSX3
   cTexto += 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + NL
EndIf        

Return cTexto
/*
Funcao      : UPDProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Rodrigo Mendes Diaz                                                                      
Data/Hora   : 27/04/07
Revisao     :
Obs.        :
*/
Static Function UPDProc(lEnd, lAmbiente)  

Local cTexto := '' , cFile :="", cMask := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno := 0  , nI    := 0, nX    := 0, aRecnoSM0 := {}
Local lOpen  := .F., i     := 0
    
Local aChamados := {{29, {|| UAVGERAL() }},;
                    {29, {|| UAVPGONL() }},;
                    {29, {|| U050221()  }},;
                    {29, {|| U046692()  }},;
                    {17, {|| UI038866() }},;
                    {29, {|| U049824()  }},;
                    {29, {|| U049848()  }},;
                    {31, {|| U051121()  }},;
                    {17, {|| UI070531() }},;
                    {17, {|| U122195()  }},;
                    {17, {|| U050548()  }},;
                    {17, {|| U050540()  }},;
                    {17, {|| U049325()  }},;
                    {29, {|| U052091()  }},;
                    {30, {|| U052007()  }},;
                    {29, {|| U052646()  }},;
                    {29, {|| U052807()  }},;
                    {17, {|| U053451()  }},;
                    {29, {|| UE054356() }},;
                    {29, {|| U057403()  }},;
                    {29, {|| U044729()  }},;
                    {50, {|| UD050658() }},;
                    {29, {|| UE062467() }},;
                    {29, {|| U061332()  }},;
                    {17, {|| UI062537() }},; 
                    {29, {|| UE063063() }},;
                    {17, {|| UI062480() }},;
                    {17, {|| UI058879() }},;
                    {17, {|| UI063071() }},;
                    {17, {|| UI061402() }},; 
                    {29, {|| UE064558() }},;
                    {29, {|| UE060061() }},;
                    {30, {|| U061427()  }},;
                    {30, {|| U061429()  }},;
                    {31, {|| U061454()  }},;
                    {17, {|| UI065896() }},;
                    {17, {|| UI063355() }},; // By JPP - 05/11/2007 - 15:00
                    {50, {|| UD062232() }},; // By JPP - 06/11/2007 - 16:00
                    {29, {|| UE055834() }},; // By JPP - 06/11/2007 - 16:00 
                    {17, {|| UI052754() }},;  
                    {17, {|| UI065514() }},;
                    {29, {|| UE066166() }},;
                    {17, {|| UI062591() }},;
                    {30, {|| UE042723() }},;
                    {29, {|| U068950A() }},;   // Inclui os campos da tabela ED0 usados
                    {29, {|| U068950B() }},;   // Inclui os campos da tabela ED0 não-usados
                    {29, {|| U068950C() }},;   
                    {17, {|| UI070753() }},;
                    {29, {|| UE069670() }},; 
                    {50, {|| UD056820() }},;   
                    {29, {|| UE045495() }},;  
                    {29, {|| UE054732() }},;   
                    {29, {|| UE055436() }},;   
                    {29, {|| UE057933() }},;   
                    {30, {|| UF041530() }},; 
                    {30, {|| UF052184() }},; 
                    {17, {|| UI048925() }},;
                    {17, {|| UI053578() }},;  
                    {17, {|| UI054617() }},;   
                    {17, {|| UI057695() }},;
                    {17, {|| UI058814() }},;
                    {17, {|| UI064392() }},;
                    {17, {|| UI064675() }},;
                    {17, {|| UI066049() }},;  
                    {50, {|| UpDateIA() }},;
                    {31, {|| UC043030() }},;
                    {50, {|| UD039989() }},;
                    {50, {|| UD040029() }},;    
                    {29, {|| UE036993() }},;
                    {29, {|| UE038941() }},;
                    {29, {|| UE039199() }},;
                    {29, {|| UE039422() }},;
                    ;//{29, {|| UE042250() }},;
                    {29, {|| UE042696() }},;
                    {29, {|| UE047983() }},;
                    {30, {|| UF039486() }},;
                    {30, {|| UF043028() }},;  
                    {30, {|| UF043034() }},;
                    {30, {|| UF043036() }},;
                    {30, {|| UF043986() }},;
                    {30, {|| UF044513() }},;                   
                    {17, {|| UI038813() }},;
                    {17, {|| UI038656() }},;
                    {17, {|| UI039452() }},;
                    {17, {|| UI043774() }},;                         
                    {17, {|| UI043921() }},;                         
                    {17, {|| UI044496() }},;                         
                    {17, {|| UI045320() }},;
                    {17, {|| UI050693() }},;
                    {17, {|| UI045969() }},;                                      
                    {29, {|| UE071974() }},;
                    {29, {|| UE072647() }},;
                    {17, {|| UI061022() }},;
                    {17, {|| UI065929() }},;
                    {30, {|| UF068784() }},;
                    {29, {|| UE059159() }},;
                    {29, {|| UE068482() }},;
                    {29, {|| UE074628() }},;
                    {17, {|| UI700033() }},;
                    {17, {|| UI073783() }},;
                    {31, {|| UC074398() }},;   
                    {30, {|| UF071111() }},;
                    {17, {|| UI700152() }},;
                    {30, {|| UF700819() }},; 
                    {17, {|| UI700931() }},;
                    {29, {|| UE701607() }},;
                    {29, {|| UE701163() }},;
                    {17, {|| UI701683() }},; 
                    {30, {|| UF701725() }},;  
				    {30, {|| UF701709() }},;     
   					{30, {|| UF701265() }},;
  					{30, {|| UF701786() }},;  
   					{30, {|| UF701269() }},;
   					{17, {|| UI703871() }},;       
   					{17, {|| UI703918() }},;
   					{29, {|| UE703935() }},;
   					{17, {|| UI704109() }},; 
   					{17, {|| UI704079() }},;
   					{29, {|| UE703799() }},;
   					{29, {|| UE704294() }},;
   					{29, {|| UE703797() }},;  
   					{29, {|| UE066878() }},;
   					{17, {|| UI704112() }},; //By JPP - 28/06/2008 - 10:34
   					{29, {|| UB149110() }},; //By JPP - 28/06/2008 - 16:05 - Bops para modulo Exportação                                           
   					{29, {|| UB147728() }},; //RMD - Tabelas do Inttra/Estufagem
   					{29, {|| If(FindFunction("UAVPRECNT")   , UAVPRECNT()   , "") }},;
                    {29, {|| If(FindFunction("UAVIMONITOR") , UAVIMONITOR() , "") }},;
                    {29, {|| If(FindFunction("UAVINTTRA")   , UAVINTTRA()   , "") }},;
                    {29, {|| If(FindFunction("UAVESTUFAGEM"), UAVESTUFAGEM(), "") }},;
                    {29, {|| If(FindFunction("UAVESTEYG")   , UAVESTEYG()   , "") }},;
                    {29, {|| If(FindFunction("UAVESTEX9")   , UAVESTEX9()   , "") }},;
                    {29, {|| If(FindFunction("UAVESTEEK")   , UAVESTEEK()   , "") }},;
                    {29, {|| If(FindFunction("UAVESTEXA")   , UAVESTEXA()   , "") }},;
                    {17, {|| UB149206() }},;
                    {50, {|| UB149284() }},;
                    {17, {|| UI704246() }},; 
                    {29, {|| UE704311() }},;
                    {29, {|| UE703191() }},;
                    {17, {|| UI705117() }},;
                    {29, {|| UE705413A()}},;
                    {29, {|| UE705413B()}},;
                    {29, {|| UE705420() }},; 
                    {17, {|| UI705183() }},;
                    {17, {|| UI704996() }},;
                    {29, {|| UE705487() }},;                                             
                    {17, {|| UI706161() }},;
                    {17, {|| UI076127() }},;
                    {29, {|| UE070771() }},;
                    {29, {|| UE706753() }},;
                    {29, {|| UE706816() }},;
                    {17, {|| UI707412() }},;
                    {17, {|| UI707734() }},;
                    {29, {|| UE706463() }},;  
                    {17, {|| UI076100() }},;
                    {17, {|| UI707139() }},;
                    {17, {|| UI047187() }},;
                    {17, {|| UI707857() }},;
                    {17, {|| UI707758() }},;
                    {30, {|| UF706735() }},;
                    {29, {|| UE076219() }},;
                    {29, {|| UE705849() }},;
                    {29, {|| UE076088() }},;
                    {17, {|| UI711684() }},;                    
                    {17, {|| UI711885() }},;
                    {29, {|| UE076529() }},;
                    {17, {|| UI711919() }},;
                    {17, {|| UI711450() }},;
                    {29, {|| UE707326() }},;
                    {17, {|| UI712026() }},; 
                    {17, {|| UI711583() }},;            
                    {17, {|| UI076617() }},;
                    {17, {|| UI711284() }},;
                    {17, {|| UI710025() }},;
                    {29, {|| UE714141() }},;
                    {29, {|| UE714342() }},;                                       
                    {17, {|| UILAYDESP()}},;
                    {17, {|| UFISPROF() }},;
                    {31, {|| UC036575() }},;
                    {17, {|| UI710557() }},;
                    {17, {|| UI714773() }},;
                    {29, {|| UE715551() }},;
                    {50, {|| UDRAWSC()  }},;
                    {17, {|| UI718671() }},;
                    {29, {|| UE077605() }},;
                    {29, {|| UE076275() }},;
                    {29, {|| UE077613() }},;
                    {29, {|| UE077456() }},;
                    {29, {|| UE_NFD()   }},;
                    {17, {|| UI068407() }},;
                    {17, {|| UI714937() }},;
                    {29, {|| UE077797() }},;
                    {29, {|| UE078700() }},;
                    {29, {|| UE079523() }},;                    
                    {29, {|| UE080265() }},;
                    {29, {||UE_CERT_ORI()}},;                 
                    {17, {|| UI080674()}}}

Private NL := CHR(13) + CHR(10)

Begin Sequence

   ProcRegua(1)
   
   IncProc("Verificando integridade dos dicionários...")
   
   If ( lOpen := MyOpenSm0Ex() )

      DbSelectArea("SM0")
	  DbGoTop()
	  While !Eof() 
  	     If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 
			aAdd(aRecnoSM0,{Recno(),M0_CODIGO})
		 EndIf			
		 DbSkip()
	  EndDo	
		
	  If lOpen
	     For nI := 1 To Len(aRecnoSM0)
		     SM0->(DbGoto(aRecnoSM0[nI,1]))
			 RpcSetType(2) 
			 RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)  //Abre ambiente em rotinas automáticas
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+NL
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+NL
	  		 
	  		 /* Neste ponto o sistema disparará as funções
	  		    contidas no array aChamados para cada 
	  		    módulo. */
	  		 
	  		 For i := 1 To Len(aChamados)
  	  		    nModulo := aChamados[i,1]
  	  		    ProcRegua(1)
			    IncProc("Analisando Dicionario de Dados...")
			    cTexto += EVAL( aChamados[i,2] )
			 Next

			 __SetX31Mode(.F.)
			 For nX := 1 To Len(aArqUpd)
			     IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				 If Select(aArqUpd[nx])>0
					DbSelectArea(aArqUpd[nx])
					dbCloseArea()
				 EndIf
				 X31UpdTable(aArqUpd[nx])
				 If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+;
					      aArqUpd[nx] +;
					      ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2) 
					      
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] + NL
				 EndIf
			 Next nX

             //RMD - 13/06/08
             uInipadEF3()
             UAVEasyLink()
             //SVG  - 07/08/08              
             uInipadSWT() //Executa Inicializador Padrão
             
             //If !GetMV("MV_AVG9999",.T.) .Or. ValType(GetMV("MV_AVG9999",,"")) <> "C"
             If  !(lMv9999 := SX6->(DbSeek(xFilial("SX6")+"MV_AVG9999"))) .Or. SX6->X6_TIPO <> "C"
                SX6->(RecLock("SX6", !lMv9999))
                SX6->X6_FIL     := xFilial("SX6")
                SX6->X6_VAR     := "MV_AVG9999"
                SX6->X6_TIPO    := "C"
                SX6->X6_DESCRIC := "Controle do sistema"
                SX6->X6_CONTEUD := ""
                SX6->(MsUnLock())
             
             EndIf
           
             If GetMV("MV_AVG9999",,"") <> "P10R12"
                SetMv("MV_AVG9999","P10R12")
             EndIf
             
			 RpcClearEnv()
			 
			 If !( lOpen := MyOpenSm0Ex() )
				Exit 
			 EndIf 
		 Next nI 
		   
		 If lOpen
			
			cTexto := "Log da atualizacao "+NL+cTexto
			__cFileLog := MemoWrite(Criatrab(,.F.)+".LOG",cTexto)
			
			Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
			Define MsDialog oDlg Title "Atualizacao concluida." From 3,0 to 340,417 Pixel

			@ 5,5 Get oMemo  Var cTexto MEMO Size 200,145 Of oDlg Pixel
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont

			Define SButton  From 153,175 Type 1 Action oDlg:End() Enable Of oDlg Pixel //Apaga
			Define SButton  From 153,145 Type 13 Action (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,cTexto))) Enable Of oDlg Pixel //Salva e Apaga //"Salvar Como..."
			Activate MsDialog oDlg Center	
		 EndIf
	  
	  EndIf		
   EndIf 	
End Sequence

Return(.T.)

/*
Funcao      : MyOpenSM0Ex
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Efetua a abertura do SM0 exclusivo
Autor       : Johann Wilfried Josefy
Data/Hora   : 09/01/2007 - 17:20
Revisao     :
Obs.        :
*/
Static Function MyOpenSM0Ex()
Local nInc
Local lOpen := .F. 
Local NLoop := 0 

Begin Sequence
   
   If Select("SM0") > 0
      For nInc := 1 To 255
         DbSelectArea(nInc)
         If !Used()
            Exit
         EndIf
         DbCloseArea()
      Next
   EndIf

   For NLoop := 1 To 20
       dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	   If !Empty( Select( "SM0" ) ) 
	      lOpen := .T. 
		  DbSetIndex("SIGAMAT.IND") 
		  Exit	                 
	   EndIf     
	   Sleep( 500 ) 
   Next NLoop
 
   If !lOpen
      Aviso( "Atencao", "Nao foi possível a abertura da tabela de empresas de Forma exclusiva.", { "Ok" }, 2 )
   EndIf 
                
End Sequence

Return(lOpen) 

*----------------------------------------*
Static Function LerLinha(hFile,cVar,nSize)
*----------------------------------------*
Local cBuffer := ""
Local cAux    := ""

Local nBytes  := BLOCK_READ
Local nEndLine:= 0
Local nPos    := 0

Begin Sequence
   
   While (nEndLine := At(CRLF,cAux)) == 0 .And. (nPos:=fSeek(hFile,0,1))<nSize
      If nBytes > (nSize-nPos)
         nBytes := (nSize-nPos)
      EndIf
      cBuffer := Space(nBytes)
      fRead(hFile,@cBuffer,nBytes)
      cAux += cBuffer
   EndDo
   
   If nPos < nSize
      nVolta := (Len(cAux)+1) - nEndLine
      nVolta -= 2
      fSeek(hFile,-nVolta,1)
      cVar := Substr(cAux,1,nEndLine-1)
   Else
      cVar := cAux
   EndIf
   
End Sequence

Return Len(cVar)+2 // +2 por causa do CRLF

*----------------------------------------------------------------------------------------------------*
Static Function Reservado(uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso)
*----------------------------------------------------------------------------------------------------*

 Local cReserv    := ""  ,;
       cReservAx1 := ""  ,;
       cReservAx2 := ""  ,;
       cChar      := ""
 
 Default lAtiva    := .T.
 Default lAltNome  := .F.
 Default lAltTipo  := .F.
 Default lAltTam   := .F.
 Default lAltDec   := .F.
 Default lAltOrdem := .F.
 Default lObrigat  := .F.
 Default lAltUso   := .F.
    
   cReservAx1 := Left(Bin2Str(uReserv),16)

   If lAtiva
      cChar := "x"
   Else
      cChar := " "
   EndIf

   cReservAx2 += SubStr(cReservAx1,1,1)
   cReservAx2 += IIf(lAltNome,  cChar, SubStr(cReservAx1,2,1))
   cReservAx2 += IIf(lAltTipo,  cChar, SubStr(cReservAx1,3,1))
   cReservAx2 += IIf(lAltTam,   cChar, SubStr(cReservAx1,4,1))
   cReservAx2 += IIf(lAltDec,   cChar, SubStr(cReservAx1,5,1))
   cReservAx2 += SubStr(cReservAx1,6,1)
   cReservAx2 += IIf(lAltOrdem, cChar, SubStr(cReservAx1,7,1))
   cReservAx2 += IIf(lObrigat,  cChar, SubStr(cReservAx1,8,1))
   cReservAx2 += SubStr(cReservAx1,9,1)
   cReservAx2 += IIf(lAltUso,   cChar, SubStr(cReservAx1,10,1))
   cReservAx2 += SubStr(cReservAx1,11,6)
   
   cReservAx2 := Left(FirstBitOff(cReservAx2),8)
   cReserv := X3Reserv(cReservAx2)

Return cReserv
/*
*----------------------------------------*
Static Function LerLinha(hFile,cVar,nSize)
*----------------------------------------*
Local cBuffer := ""
Local cAux    := ""

Local nBytes  := BLOCK_READ
Local nEndLine:= 0
Local nPos    := 0

Begin Sequence
   
   While (nEndLine := At(CRLF,cAux)) == 0 .And. (nPos:=fSeek(hFile,0,1))<nSize
      IF nBytes > (nSize-nPos)
         nBytes := (nSize-nPos)
      EndIf
      cBuffer := Space(nBytes)
      fRead(hFile,@cBuffer,nBytes)
      cAux += cBuffer
   EndDo
   
   IF nPos < nSize
      nVolta := (Len(cAux)+1) - nEndLine
      nVolta -= 2
      fSeek(hFile,-nVolta,1)
      cVar := Substr(cAux,1,nEndLine-1)
   Else
      cVar := cAux
   EndIf
   
End Sequence
*/
*------------------------*
Static Function UAVGERAL()
*------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := '' 
Local cCpoErro       := ''
Local cFilUsado, nI

Begin Sequence
   SX3->(DbSetOrder(2))
   //Filial
   If SX3->(DbSeek("EEC_FILIAL"))
      For nI := 1 To SX3->(FCount())
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cFilUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf


   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}


   //Alteração de campos
   aSX3 :=    {{"Y0_USUARIO", {{"X3_TAMANHO", 25      }}},;
               {"WO_USUARIO", {{"X3_TAMANHO", 25      }}},;
               {"ECD_USER"  , {{"X3_TAMANHO", 25      }}},;
               {"EDF_USUARI", {{"X3_TAMANHO", 25      }}},;
               {"EDE_USUARI", {{"X3_TAMANHO", 25      }}},;
               {"EEU_LIBERA", {{"X3_TAMANHO", 25      }}},;
               {"EX5_USU"   , {{"X3_TAMANHO", 25      }}},;
               {"EF4_USUARI", {{"X3_TAMANHO", 25      }}},;
               {"EF6_USUARI", {{"X3_TAMANHO", 25      }}},;
               {"EIR_USUARI", {{"X3_TAMANHO", 25      }}},;
               {"EY8_USERBX", {{"X3_TAMANHO", 25      }}},;
               {"EYF_USER"  , {{"X3_TAMANHO", 25      }}},;
               {"EXB_USER"  , {{"X3_TAMANHO", 25      }}},;
               {"EEB_TIPOAG", {{"X3_F3"     , Space(6)}}}}

   aAdd(aSx3, {"EXW_FILIAL", { {"X3_USADO", cFilUsado} }})
   aAdd(aSx3, {"EXW_QUADES", { {"X3_USADO", cFilUsado} }})
   aAdd(aSx3, {"EXX_FILIAL", { {"X3_USADO", cFilUsado} }})
   aAdd(aSx3, {"EXY_FILIAL", { {"X3_USADO", cFilUsado} }})
   aAdd(aSx3, {"EXV_FILIAL", { {"X3_USADO", cFilUsado} }})
   aAdd(aSx3, {"EXU_FILIAL", { {"X3_USADO", cFilUsado} }})
   aAdd(aSx3, {"EXU_STATUS", { {"X3_USADO", cFilUsado} }})
   aAdd(aSx3, {"EXU_QUADES", { {"X3_USADO", cFilUsado} }})
   aAdd(aSx3, {"EY3_FILIAL", { {"X3_USADO", cFilUsado} }})
   aAdd(aSx3, {"EY3_DSCBEB", { {"X3_PICTURE",   "" } }}) 

   aAdd(aSx3, {"EXZ_OIC",  { {"X3_PICTURE",   "@R 999/99999/9999"} }})
   aAdd(aSx3, {"EXZ_QTDE", { {"X3_PICTURE",   "@E 999,999,999,999.999"} }})
   aAdd(aSx3, {"EY2_OIC",  { {"X3_PICTURE",   "@R 999/99999/9999"} }})
   aAdd(aSx3, {"EY2_QTDE", { {"X3_PICTURE",   "@E 999,999,999,999.999"} }})

   aAdd(aSx3, {"EY1_FILIAL", { {"X3_USADO", cFilUsado} }})
   aAdd(aSx3, {"EY0_FILIAL", { {"X3_USADO", cFilUsado} }})
   aAdd(aSx3, {"EY4_FILIAL", { {"X3_USADO", cFilUsado} }})
   aAdd(aSx3, {"EY9_FILIAL", { {"X3_USADO", cFilUsado} }})

   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If SX3->(DbSeek(IncSpace(aSX3[i][1], 10, .F.)))
			 If !(SX3->X3_ARQUIVO $ cAlias)
				cAlias += SX3->X3_ARQUIVO + "/"
				aAdd(aArqUpd, SX3->X3_ARQUIVO)
			 EndIf
			 RecLock("SX3",.F.)
             For j := 1 To Len(aSX3[i][2])
                cCpoSX3 := aSX3[i][2][j][1]
                cCont   := aSX3[i][2][j][2]
                If FieldPos(cCpoSX3) > 0 .And. cCont <> Nil
                   FieldPut(FieldPos(cCpoSX3), cCont)
                EndIf
             Next
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...")
		  Else
		     cCpoErro += aSX3[i][1] + "/"
		  EndIf
	   EndIf
   Next i

   If !Empty(cAlias)
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf
   If !Empty(cCpoErro)
      cTexto += "Os seguintes campos não Foram encontrados: " + cCpoErro
   EndIf
End Sequence

Return cTexto

*------------------------*
Static Function UAVPGONL()
*------------------------*
Local nInc1, nInc2 := 0
Local cTexto       := '' 
Local lFind        := .F.

Local aHeader := {"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_GSC","X1_VALID","X1_VAR01","X1_PYME","X1_PICTURE"}

Local aSX1 := {{"	EECPGOL1	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EECPGOL1	","	02	","	Mes/Ano Final	","					","	 				","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL')		","	mv_par02	","	N	","	99/99	"},;
               {"	EICPGOL1	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EICPGOL1	","	02	","	Mes/Ano Final	","					","	 				","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL')		","	mv_par02	","	N	","	99/99	"},;
               {"	EICPGOL2	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EICPGOL2	","	02	","	Mes/Ano Final	","					","	 				","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL')		","	mv_par02	","	N	","	99/99	"},;
               {"	EICPGOL3	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EICPGOL3	","	02	","	Mes/Ano Final	","					","					","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL')		","	mv_par02	","	N	","	99/99	"},;
               {"	EICPGOL4	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EICPGOL4	","	02	","	Mes/Ano Final	","					","					","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL')		","	mv_par02	","	N	","	99/99	"},;
               {"	EICPGOL5	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EICPGOL5	","	02	","	Mes/Ano Final	","					","					","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL') 		","	mv_par02	","	N	","	99/99	"},;
               {"	EECPGOL3	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EECPGOL3	","	02	","	Mes/Ano Final	","					","					","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL') 		","	mv_par02	","	N	","	99/99	"},;
               {"	EECPGOL4	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EECPGOL4	","	02	","	Mes/Ano Final	","					","					","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL') 		","	mv_par02	","	N	","	99/99	"},;
               {"	EECPGOL5	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EECPGOL5	","	02	","	Mes/Ano Final	","					","	  				","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL') 		","	mv_par02	","	N	","	99/99	"},;
               {"	EECPGOL6	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EECPGOL6	","	02	","	Mes/Ano Final	","					","	   				","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL') 		","	mv_par02	","	N	","	99/99	"},;
               {"	EFFPGOL2	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EFFPGOL2	","	02	","	Mes/Ano Final	","					","	  				","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL') 		","	mv_par02	","	N	","	99/99	"},;
               {"	EFFPGOL3	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EFFPGOL3	","	02	","	Mes/Ano Final	","	 				","	  				","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL')		","	mv_par02	","	N	","	99/99	"},;
               {"	EDCPGOL2	","	01	","	Mes/Ano Inicial	","	Fecha Inicial ?	","	Initial Date ?	","	mv_ch1	","	C	",	5	,"	G	","	EECPgOnLVal('DTINICIAL')	","	mv_par01	","	N	","	99/99	"},;
               {"	EDCPGOL2	","	02	","	Mes/Ano Final	","					","					","	mv_ch2	","	C	",	5	,"	G	","	EECPgOnLVal('DTFINAL') 		","	mv_par02	","	N	","	99/99	"}}

SX1->(DbSetOrder(1))                   

For nInc1 := 1 To Len(aSX1)
   For nInc2 := 1 To Len(aSX1[nInc1])
      If ValType(aSX1[nInc1][nInc2]) == "C"
         aSX1[nInc1][nInc2] := AllTrim(aSX1[nInc1][nInc2])
         While At("	", aSX1[nInc1][nInc2]) > 0
            aSX1[nInc1][nInc2] := StrTran(aSX1[nInc1][nInc2], "	", "")
         EndDo
      EndIf
   Next
   
   lFind := SX1->(DbSeek(IncSpace(aSX1[nInc1][aScan(aHeader, "X1_GRUPO")],10,.F.)+aSX1[nInc1][aScan(aHeader, "X1_ORDEM")]))
     
   SX1->(RecLock("SX1", !lFind))
   For nInc2 := 1 To Len(aHeader)
      If SX1->(FieldPos(aHeader[nInc2])) > 0 .And. aSX1[nInc1][nInc2] <> Nil
         SX1->(FieldPut(FieldPos(aHeader[nInc2]), aSX1[nInc1][nInc2]))
      EndIf
   Next
   SX1->(MsUnlock())
   cTexto += "Pergunte " + aSX1[nInc1][aScan(aHeader, "X1_GRUPO")] + " atualizado com sucesso." + NL
     
Next


Return cTexto

*------------------------*
Static Function U050221()
*------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI

Begin Sequence                  

   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo Usado
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EE7_PRECOA"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   //Criação do campo EE7_TIPSEG na tabela EE7
   aAdd(aSX3,{"EE7",;	            				//Arquivo
              "70",;								//Ordem
			  "EE7_TIPSEG",;						//Campo
			  "C",;			        				//Tipo
		       1,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Tipo Vl.Seg.",;    				    //Titulo
			  "Tipo Vl.Seg.",;  				    //Titulo SPA
			  "Tipo Vl.Seg.",;	    				//Titulo ENG
			  "Tipo do Valor do Seguro ",;          //Descrição
			  "Tipo do Valor do Seguro ",;          //Descrição SPA
			  "Tipo do Valor do Seguro ",;		    //Descrição ENG
  			  "",;								    //Picture
  		      'PERTENCE("12")',;  		            //Valid
			  cUsado,;				             	//Usado
			  '"1"',;					            //Relação
			  "",;						            //F3
			  1,;						            //Nível
			  cReserv,;				             	//Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "N",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  "",;						            //Obrigat
			  "",;						            //VldUser
			  "1=Percentual;2=Valor Fixo",; 		//cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "2",;						            //Folder
			  "N"})						            //Pyme
                    

   ProcRegua(Len(aSX3))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !DbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + NL
   EndIf
End Sequence


SXB->(DbSetOrder(1))
IF SXB->(DbSeek("AVE00840102"))
   RecLock("SXB", .F.)
   SXB->XB_CONTEM := "EE3_CARGO"
   SXB->(MsUnlock())
   cTexto += "Consulta padrao AVE008 foi atualizada." + NL
Else
   cTexto += "Consulta padrao AVE008 não encontrada" + NL
EndIf
                           
SX3->(DbSetOrder(2))

IF SX3->(DbSeek("EE7_SEGPRE"))
   RecLock("SX3", .F.)
   SX3->X3_WHEN := 'lALTERA .And. AP100W("EE7_SEGPRE")'
   SX3->(MsUnlock())
   cTexto += "O campo EE7_SEGPRE foi atualizado." + NL
Else
   cTexto += "O campo EE7_SEGPRE não encontrado" + NL
EndIf

IF SX3->(DbSeek("EE7_SEGURO"))
   RecLock("SX3", .F.)
   SX3->X3_WHEN := 'lALTERA .And. AP100W("EE7_SEGURO")'
   SX3->(MsUnlock())
   cTexto += "O campo EE7_SEGURO foi atualizado." + NL
Else
   cTexto += "O campo EE7_SEGURO não encontrado" + NL
EndIf

Return cTexto

*------------------------*
Static Function U046692()
*------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local cTexto         := ''
Local cReserv        := ''
Local cUsado         := '' 
Local nI

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("YE_FILIAL"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   //Criação de novo campo na tabela 
   aAdd(aSX3,{"SYE",;	            				//Arquivo
              "02",;								//Ordem
			  "YE_MOE_FIN",;						//Campo
			  "C",;			        				//Tipo
		      2,;	                				//Tamanho
			  0,;				  					//Decimal
			  "Moeda Siga",;    				    //Titulo
			  "Moeda Siga",;  				        //Titulo SPA
			  "Moeda Siga",;	    				//Titulo ENG
			  "Moeda equivalente no sistema ",;		//Descrição
			  "Moeda equivalente no sistema ",;   	//Descrição SPA
			  "Moeda equivalente no sistema ",;		//Descrição ENG
			  "@99",;								//Picture
			  "At140ValInt()",;						//Valid
			  cUsado,;				  				//Usado
			  "",;									//Relação
			  "",;									//F3
			  1,;									//Nível
			  cReserv,;						   		//Reserv
			  "",;									//Check 	
			  "",;									//Trigger
			  "S",;									//Proprietário
			  "N",;									//Browse
			  "A",;									//Visual
			  "R",;									//Context
			  "",;									//Obrigat
			  "",;									//VldUser
			  "",;									//cBox
			  "",;									//cBox SPA
			  "",;									//cBox ENG
			  "",;									//PictVar
			  "",;									//When
			  "",;									//IniBrw
			  "",;									//Sxg
			  "",;									//Folder
			  "N"})					   				//Pyme
 /*
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !DbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + NL
   EndIf
*/   
 cTexto += X3Atu(aSX3) //SVG 09/09/08 cria o campo no sx3 e na base 
End Sequence

Return cTexto

*------------------------*
Static Function UI038866()
*------------------------*
Local cTexto := ''

If ChkFile("SYB") .Or. Select("SYB") > 0 //DFS - Chamado: 081709 - Tratamento para que não ocorra error.log caso não tenha a tabela SYB no SX2.
SYB->(DbSetOrder(1))
SX6->(DbSetOrder(1))

   If !SYB->(DbSeek( xFilial() + "204" ))
      RecLock("SYB", .T.)
      SYB->YB_FILIAL  := "  "
      SYB->YB_DESP    := "204"
      SYB->YB_DESCR   := "PIS"
      SYB->YB_IDVL    := "2"
      SYB->YB_PERCAPL := 1.65
      SYB->YB_DESPBAS := "104201203"
      SYB->YB_MOEDA   := "R$"
      SYB->YB_OCORREN := "1"
      SYB->(MsUnlock())
      cTexto += "Despesa 204 adicionada." +NL  
   Else
      cTexto += "Despesa 204 já existe na base." +NL
   EndIf

   If !SYB->(DbSeek( xFilial() + "205" ))
      RecLock("SYB", .T.)
      SYB->YB_FILIAL  := "  "
      SYB->YB_DESP    := "205"
      SYB->YB_DESCR   := "COFINS"
      SYB->YB_IDVL    := "2"
      SYB->YB_PERCAPL := 7.6
      SYB->YB_DESPBAS := "104201203"
      SYB->YB_MOEDA   := "R$"
      SYB->YB_OCORREN := "1"
      SYB->(MsUnlock())
      cTexto += "Despesa 205 adicionada." +NL
   Else
      cTexto += "Despesa 205 já existe na base." +NL   
   EndIf

   If !SX6->(DbSeek(xFilial()+"MV_D_PIS"))
      RecLock("SX6",.T.)
      SX6->X6_FIL     := "  "
      SX6->X6_VAR     := "MV_D_PIS"
      SX6->X6_TIPO    := "C"
      SX6->X6_DESCRIC := "Codigo p/ despesa de PIS no SWD"
      SX6->X6_DSCSPA  := "Codigo p/ despesa de PIS no SWD"
      SX6->X6_DSCENG  := "Codigo p/ despesa de PIS no SWD"
      SX6->X6_CONTEUD := "204"
      SX6->X6_CONTSPA := "204"
      SX6->X6_CONTENG := "204"
      SX6->X6_PROPRI  := "S"
      SX6->X6_PYME    := "N"
      cTexto += "MV_D_PIS adicionado." +NL
   Else
      cTexto += "Parâmetro MV_D_PIS já existe na base" + NL      
   EndIf

   If !SX6->(DbSeek(xFilial()+"MV_D_COFIN"))
      RecLock("SX6",.T.)
      SX6->X6_FIL     := "  "
      SX6->X6_VAR     := "MV_D_COFIN"
      SX6->X6_TIPO    := "C"
      SX6->X6_DESCRIC := "Codigo p/ despesa de COFINS no SWD"
      SX6->X6_DSCSPA  := "Codigo p/ despesa de COFINS no SWD"
      SX6->X6_DSCENG  := "Codigo p/ despesa de COFINS no SWD"
      SX6->X6_CONTEUD := "205"
      SX6->X6_CONTSPA := "205"
      SX6->X6_CONTENG := "205"
      SX6->X6_PROPRI  := "S"
      SX6->X6_PYME    := "N"
      cTexto += "MV_D_COFIN adicionado." +NL     
   Else
      cTexto += "Parâmetro MV_D_COFIN já existe na base" + NL   
   EndIf
EndIf

Return cTexto

*-------------------------*
Static Function UI070531()  
*-------------------------*   

Local i
Local aCampos  :=  {  {"WD_PREFIXO","E2_PREFIXO"},;
                      {"WD_PARCELA","E2_PARCELA"},;
                      {"WD_TIPO"   ,"E2_TIPO"   },;
                      {"WD_CTRFIN1","E2_NUM"    },;
                      {"WD_FORN"   ,"E2_FORNECE"},;
                      {"W6_PREFIXF","E2_PREFIXO"},;
                      {"W6_NUMDUPF","E2_NUM"    },;
                      {"W6_PARCELF","E2_PARCELA"},;
                      {"W6_TIPOF"  ,"E2_TIPO"   },;
                      {"W6_FORNECF","E2_FORNECE"},;
                      {"W6_LOJAF"  ,"E2_LOJA"   },;
                      {"W6_PREFIXS","E2_PREFIXO"},;
                      {"W6_NUMDUPS","E2_NUM"    },;
                      {"W6_PARCELS","E2_PARCELA"},;
                      {"W6_TIPOS"  ,"E2_TIPO"   },;
                      {"W6_FORNECS","E2_FORNECE"},;
                      {"W6_LOJAS"  ,"E2_LOJA"   },;
                      {"WB_PREFIXO","E2_PREFIXO"},;
                      {"WB_NUMDUP" ,"E2_NUM"    },;
                      {"WB_PARCELA","E2_PARCELA"},;
                      {"WB_TIPOTIT","E2_TIPO"   },;
                      {"WB_FORN"   ,"E2_FORNECE"},;
                      {"WB_LOJA"   ,"E2_LOJA"   },;
                      {"WD_DOCTO"  ,"F1_DOC"    },;
                      {"WD_NF_COMP","F1_DOC"    },;
                      {"WW_NF_COMP","F1_DOC"    },;
                      {"EI1_DOC"   ,"F1_DOC"    },;
                      {"EI2_DOC"   ,"F1_DOC"    },;
                      {"WN_DOC"    ,"F1_DOC"    },;
                      {"ED8_NF"    ,"F1_DOC"    },;
                      {"ED9_NF"    ,"F1_DOC"    },;
                      {"EE9_NF"    ,"F1_DOC"    },;
                      {"EEZ_NF"    ,"F1_DOC"    },;
                      {"EEZ_A_NF"  ,"F1_DOC"    },;
                      {"EC2_NF_COM","F1_DOC"    },;
                      {"EI3_NF_COM","F1_DOC"    },;
                      {"W6_NF_COMP","F1_DOC"    },;
                      {"W6_NUMDUP" ,"E2_NUM"    }}


Private cTexto := ""               

SX3->(DbSetOrder(2))      
For i:= 1 to Len(aCampos)
   If TamanhoDif(aCampos[i][1], aCampos[i][2])
      cTexto += "O campo " + aCampos[i][1] + " foi atualizado com sucesso." + CHR(10) + CHR(13)
   Else
      cTexto += "O campo " + aCampos[i][1] + " não foi alterado." + CHR(10) + CHR(13)
   EndIf   
Next

Return cTexto                               

Static Function TamanhoDif(cCampo1,cCampo2)
Local nTamEIC   := 0
Local nTamFIN   := 0   
Local aSX3      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lSX3      := .F.
     

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME" ,"X3_CONDSQL","X3_CHKSQL" }


SX3->(DbSetOrder(2))             
If SX3->(DbSeek(cCampo1))
   nTamEIC := SX3->X3_TAMANHO
EndIf

If SX3->(DbSeek(cCampo2))
   nTamFIN := SX3->X3_TAMANHO
EndIf   

If nTamEIC > 0 .And. nTamFIN > 0 .And. (nTamEIC <> nTamFIN)
   If SX3->(MsSeek(cCampo1))         
      Aadd(aSX3,{ SX3->X3_ARQUIVO ,;
                  SX3->X3_ORDEM,;
                  SX3->X3_CAMPO,;
                  SX3->X3_TIPO,;
                  nTamFIN,;
                  SX3->X3_DECIMAL,;
                  SX3->X3_TITULO,;
                  SX3->X3_TITSPA,;
                  SX3->X3_TITENG,;
                  SX3->X3_DESCRIC,;
                  SX3->X3_DESCSPA,;
                  SX3->X3_DESCENG,;
                  SX3->X3_PICTURE,;
                  SX3->X3_VALID,;
                  SX3->X3_USADO,;
                  SX3->X3_RELACAO,;
                  SX3->X3_F3,; 
                  SX3->X3_NIVEL,;
                  SX3->X3_RESERV,;
                  SX3->X3_CHECK,;
                  SX3->X3_TRIGGER,;
                  SX3->X3_PROPRI,;
                  SX3->X3_BROWSE,;
                  SX3->X3_VISUAL,;
                  SX3->X3_CONTEXT,;
                  SX3->X3_OBRIGAT,;
                  SX3->X3_VLDUSER,;
                  SX3->X3_CBOX,;
                  SX3->X3_CBOXSPA,;
                  SX3->X3_CBOXENG,;
                  SX3->X3_PICTVAR,;
                  SX3->X3_WHEN,;
                  SX3->X3_INIBRW,;
                  SX3->X3_GRPSXG,;
                  SX3->X3_FOLDER,;
                  SX3->X3_PYME,;
                  SX3->X3_CONDSQL,;
                  SX3->X3_CHKSQL  })
   Else
      cTexto += "ATENÇÃO: O campo " + cCampo1 + " não está cadastrado no sistema!"      
   EndIf
EndIf
   
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If SX3->(dbSeek(aSX3[i,3]))
		     lSX3	:= .T.
			 If SX3->(RecLock("SX3",.F.))
   			    For j:=1 To Len(aSX3[i])
				    If SX3->(FieldPos(aEstrut[j]))>0 .And. aSX3[i,j] != NIL
				      	SX3->(FieldPut(SX3->(FieldPos(aEstrut[j])),aSX3[i,j]))
   				    EndIf
			    Next j
			    SX3->(dbCommit())
			    SX3->(MsUnLock())
   			    If !(aSX3[i,1]$cAlias)
				   cAlias += aSX3[i,1]+"/"
				   aAdd(aArqUpd,aSX3[i,1])
			    EndIf
			 EndIf
		 	 IncProc("Atualizando Dicionario de Dados...") 
		  Endif
	   EndIf
   Next i
   

Return lSX3

*------------------------*
Static Function U122195() 
*------------------------*
Local cTexto := "A Tabela SJK foi atualizada" + NL
Local nInc   := 0
Local aChr   := {{Chr(128)+Chr(199), "ÇÃ"},;
                 {"ÃÃ", "ÇÃ"},;
                 {"ÃA", "ÇA"},;
                 {Chr(128), "Ç"},;
                 {Chr(199), "Ã"},;
                 {Chr(210), "Ê"},;
                 {Chr(181), "Á"},;
                 {Chr(144), "É"},;
                 {Chr(182), "Â"},;
                 {Chr(214), "Í"},;
                 {Chr(224), "Ó"},;
                 {Chr(233), "Ú"},;
                 {Chr(154), "Ü"}}

ChkFile("SJK")
SJK->(DbGoTop())
While SJK->(!Eof())
   M->JK_DES_ATR := SJK->JK_DES_ATR
   For nInc := 1 To Len(aChr)
      While (nAt := At(aChr[nInc][1], M->JK_DES_ATR)) > 0 .And. !(SubStr(M->JK_DES_ATR, nAt, 2) $ "ÇÃ/ÇA")
         M->JK_DES_ATR := StrTran(M->JK_DES_ATR, aChr[nInc][1], aChr[nInc][2])
      EndDo
   Next
   If M->JK_DES_ATR <> SJK->JK_DES_ATR
      SJK->(RecLock("SJK", .F.))
      SJK->JK_DES_ATR := M->JK_DES_ATR
      SJK->(MsUnlock())
   EndIf
   SJK->(DbSkip())
EndDo

Return cTexto             

*------------------------*
Static Function U050548()
*------------------------*
Local lFound
Local cTexto := "O relacionamento entre as tabelas EEQ e ECA foi atualizado." + NL
SX9->(DbSetOrder(2))
lFound := SX9->(DbSeek("ECAEEQ"))

SX9->(RecLock("SX9", !lFound))

SX9->X9_DOM     := "EEQ"
SX9->X9_IDENT   := "004"
SX9->X9_CDOM    := "ECA"
SX9->X9_EXPDOM  := "EEQ_PREEMB+EEQ_NRINVO+EEQ_PARC"
SX9->X9_EXPCDOM := "ECA_PREEMB+ECA_INVEXP+ECA_SEQ"
SX9->X9_PROPRI  := "S"
SX9->X9_LIGDOM  := "1"
SX9->X9_LIGCDOM := "N"
SX9->X9_CONDSQL := "#ECA_TPMODU='EXPORT'"
SX9->X9_USEFIL  := "S"
SX9->X9_ENABLE  := "S"

SX9->(MsUnlock())

Return cTexto             

*------------------------*
Static Function U050540()
*------------------------*
Local lFound
Local cTexto := "O relacionamento entre as tabelas EFA e EF8 foi atualizado." + NL
SX9->(DbSetOrder(2))
lFound := SX9->(DbSeek("EF8EFA"))

SX9->(RecLock("SX9", !lFound))

SX9->X9_DOM     := "EFA"
SX9->X9_IDENT   := "002"
SX9->X9_CDOM    := "EF8"
SX9->X9_EXPDOM  := "EFA_LINCRE"
SX9->X9_EXPCDOM := "EF8_CHAVE"
SX9->X9_PROPRI  := "S"
SX9->X9_LIGDOM  := "1"
SX9->X9_LIGCDOM := "N"
SX9->X9_CONDSQL := "#EF8_TP_REL = 'L'"
SX9->X9_USEFIL  := "S"
SX9->X9_ENABLE  := "S"

SX9->(MsUnlock())

Return cTexto             

*------------------------*
Static Function U049325()
*------------------------*
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := '' 
Local cCpoErro       := ''

Local nE2_NUM     := 9
Local nE2_PARCELA := 1
Local nE2_PREFIXO := 3
Local nE2_TIPO    := 3
Local nE2_ForNECE := 6

Begin Sequence

SX3->(DbSetOrder(2))

If SX3->(DbSeek("E2_NUM    "))
   nE2_NUM := SX3->X3_TAMANHO
EndIf

If SX3->(DbSeek("E2_PARCELA"))
   nE2_PARCELA := SX3->X3_TAMANHO
EndIf

If SX3->(DbSeek("E2_PREFIXO"))
   nE2_PREFIXO := SX3->X3_TAMANHO
EndIf

If SX3->(DbSeek("E2_TIPO   "))
   nE2_TIPO    := SX3->X3_TAMANHO
EndIf

If SX3->(DbSeek("E2_ForNECE"))
   nE2_ForNECE := SX3->X3_TAMANHO
EndIf

   //Alteração de campos
   aSX3 :=    {{"WD_PREFIXO", {{"X3_TAMANHO", nE2_PREFIXO }}},;  
               {"WD_PARCELA", {{"X3_TAMANHO", nE2_PARCELA }}},;  
               {"WD_CTRFIN1", {{"X3_TAMANHO", nE2_NUM     }}},;  
               {"WD_CTRFIN2", {{"X3_TAMANHO", nE2_NUM     }}},;  
               {"WD_CTRFIN3", {{"X3_TAMANHO", nE2_NUM     }}},;  
               {"WD_ForN"   , {{"X3_TAMANHO", nE2_ForNECE }}},;  
               {"WD_TIPO"   , {{"X3_TAMANHO", nE2_TIPO    }}}}   

   ProcRegua(Len(aSX3))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If SX3->(DbSeek(IncSpace(aSX3[i][1], 10, .F.)))
			 If !(SX3->X3_ARQUIVO $ cAlias)
				cAlias += SX3->X3_ARQUIVO + "/"
				aAdd(aArqUpd, SX3->X3_ARQUIVO)
			 EndIf
			 RecLock("SX3",.F.)
             For j := 1 To Len(aSX3[i][2])
                cCpoSX3 := aSX3[i][2][j][1]
                cCont   := aSX3[i][2][j][2]
                If FieldPos(cCpoSX3) > 0 .And. cCont <> Nil
                   FieldPut(FieldPos(cCpoSX3), cCont)
                EndIf
             Next
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...")
		  Else
		     cCpoErro += aSX3[i][1] + "/"
		  EndIf
	   EndIf
   Next i

   If !Empty(cAlias)
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf
   If !Empty(cCpoErro)
      cTexto += "Os seguintes campos não Foram encontrados: " + cCpoErro
   EndIf
End Sequence

Return cTexto             

*------------------------*
Static Function U049824()
*------------------------*
Local cTexto         := ''

SX3->(DbSetOrder(2))

IF SX3->(DbSeek("Y6_MDPGEXP"))
   RecLock("SX3", .F.)
   SX3->X3_VALID := 'EXISTCPO("EEF",M->Y6_MDPGEXP)'
   SX3->(MsUnlock())
   cTexto += "O campo Y6_MDPGEXP foi atualizado." + NL
Else
   cTexto += "O campo Y6_MDPGEXP não encontrado" + NL
EndIf  

Return cTexto

*------------------------*
Static Function U049848()
*------------------------*
Local cTexto         := ''

SX3->(DbSetOrder(2))

IF SX3->(DbSeek("EX7_NYI10"))
   RecLock("SX3", .F.)
   SX3->X3_TITULO := "Sigla Mês10"
   SX3->(MsUnlock())
   cTexto += "O campo EX7_NYI10 foi atualizado." + NL
Else
   cTexto += "O campo EX7_NYI10 não encontrado" + NL
EndIf  

Return cTexto             


*------------------------*
Static Function U051121()
*------------------------*
Local cTexto         := ''

EC6->(DbSetOrder(1))

IF !EC6->(DbSeek(xFilial("EC6")+"EXPORT"+"603"))
   RecLock("EC6", .T.)
   EC6->EC6_FILIAL := xFilial("EC6") 
   EC6->EC6_TPMODU := "EXPORT"
   EC6->EC6_ID_CAM := "603"
   EC6->EC6_DESC   := "AD. POS EMBARQUE"
   EC6->EC6_FINANC := "2"
   EC6->EC6_CA_EVE := "1"
   EC6->EC6_CONTAB := "1"
   EC6->EC6_DIAMES := "2" 
   EC6->EC6_RATEIO := "1"
   EC6->EC6_TXCV   := "1"
   EC6->EC6_RECDES := "2"   
   EC6->(MsUnlock())
   cTexto += "O evento 603 da tabela EC6 foi atualizado." + NL
Else
   cTexto += "O evento 603 da tabela EC6 não foi atualizado." + NL
EndIf  

Return cTexto

*------------------------*
Static Function U052091()
*------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := '' 
Local cCpoErro       := ''

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}


   //Alteração de campos
   aSX3 :=    {{"EE8_FORN",   {{"X3_ORDEM", "15"}}},;
               {"EE8_FOLOJA", {{"X3_ORDEM", "16"}}}}

   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If SX3->(DbSeek(IncSpace(aSX3[i][1], 10, .F.)))
			 If !(SX3->X3_ARQUIVO $ cAlias)
				cAlias += SX3->X3_ARQUIVO + "/"
				If(Type("aArqUpd") == "A", aAdd(aArqUpd, SX3->X3_ARQUIVO),)
			 EndIf
			 RecLock("SX3",.F.)
             For j := 1 To Len(aSX3[i][2])
                cCpoSX3 := aSX3[i][2][j][1]
                cCont   := aSX3[i][2][j][2]
                If FieldPos(cCpoSX3) > 0 .And. cCont <> Nil
                   FieldPut(FieldPos(cCpoSX3), cCont)
                EndIf
             Next
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...")
		  Else
		     cCpoErro += aSX3[i][1] + "/"
		  EndIf
	   EndIf
   Next i

   If !Empty(cAlias)
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf
   If !Empty(cCpoErro)
      cTexto += "Os seguintes campos não Foram encontrados: " + cCpoErro + NL
   EndIf
End Sequence

Return cTexto

*------------------------*
Static Function U052007()  
*------------------------*
Local cTexto := ''

SX2->(DbSetOrder(1))

IF SX2->(DbSeek("EFA"))
   RecLock("SX2", .F.)
   SX2->X2_MODO := 'E'
   SX2->(MsUnlock())
   cTexto += "O Modo de gravação da tabela EFA foi atualizada." + NL
Else
   cTexto += "A tabela EFA não foi encontrada" + NL
EndIf

Return cTexto
  
*------------------------*
Static Function U052646()  
*------------------------*
Local cTexto := ""     
Local nCod   := ""
Local cCod   := "" 
                 
EEA->(DbSetOrder(1))

EEA->(DbSetFilter({||Upper(EEA->EEA_ARQUIV) = "REL23.RPT"}, "Upper(EEA->EEA_ARQUIV) = 'REL23.RPT'"))

EEA->(DBGoBottom())   

If EEA->(bof()) .OR. EEA->(Eof())

   EEA->(DbClearFilter())                      
   EEA->(DbSetOrder(1))
   EEA->(DBGoBottom())   
                 
   nCod := Val(SubStr(EEA->EEA_COD,3))+1
   cCod := SubStr(EEA->EEA_COD,1,2)+ALLTRIM(STR(nCod))

   RecLock("EEA", .T.)
   EEA->EEA_FILIAL := xFilial("EEA")
   EEA->EEA_COD    := cCod
   EEA->EEA_FASE   := "1"
   EEA->EEA_TIPDOC := "3-Relatorio"
   EEA->EEA_TITULO := "RELATORIO DE ADIANTAMENTO"  
   EEA->EEA_CLADOC := "6"
   EEA->EEA_IDIOMA := "INGLES"
   EEA->EEA_ARQUIV := "REL23.RPT"        
   EEA->EEA_RDMAKE := 'EXECBLOCK("EECPRL23",.F.,.F.)'
   EEA->EEA_CNTLIM := "2"
   EEA->(MsUnlock())
   cTexto += "O Relatório de Adiantamento foi atualizado no EEA." + NL
Else
   cTexto += "O Relatório de Adiantamento não foi Alterado. " + NL
EndIf

EEA->(dbClearFilter())
         
Return cTexto    

*------------------------*
Static Function U052807() 
*------------------------*
Local cTexto := ""       
             
SX3->(DbSetOrder(2))

IF SX3->(DbSeek("EE8_TIPCOM"))
   RecLock("SX3", .F.)
   SX3->X3_ORDEM := '62'
   SX3->(MsUnlock())
   cTexto += "A ordem do campo EE8_TIPCOM foi alterada." + NL     
Else
   cTexto += "O campo EE8_TIPCOM não foi encontrado" + NL
EndIf

IF SX3->(DbSeek("EE8_DSCAGE"))
   RecLock("SX3", .F.)
   SX3->X3_ORDEM := '61'
   SX3->(MsUnlock())
   cTexto += "A ordem do campo EE8_DSCAGE foi alterada." + NL   
Else
   cTexto += "O campo EE8_DSCAGE não foi encontrado" + NL
EndIf


IF SX3->(DbSeek("EE9_TIPCOM"))
   RecLock("SX3", .F.)
   SX3->X3_ORDEM := '70'
   SX3->(MsUnlock())
   cTexto += "A ordem do campo EE9_TIPCOM foi alterada." + NL     
Else
   cTexto += "O campo EE9_TIPCOM não foi encontrado" + NL
EndIf

IF SX3->(DbSeek("EE9_DSCAGE"))
   RecLock("SX3", .F.)
   SX3->X3_ORDEM := '69'
   SX3->(MsUnlock())
   cTexto += "A ordem do campo EE9_DSCAGE foi alterada." + NL   
Else
   cTexto += "O campo EE9_DSCAGE não foi encontrado" + NL
EndIf

Return cTexto


*------------------------*
Static Function U053451()
*------------------------*
Local cTexto := ""       

SX3->(DbSetOrder(2))

IF SX3->(DbSeek("W1_CLASS"))
   RecLock("SX3", .F.)
   SX3->X3_F3 := 'EY2'
   SX3->(MsUnlock())
   cTexto += "O campo W1_CLASS foi alterado." + NL   
Else
   cTexto += "O campo W1_CLASS não foi encontrado" + NL
EndIf             
        
SX7->(DbSetOrder(1))

IF SX7->(DbSeek("W1_CLASS"))
   RecLock("SX7", .F.)
   SX7->X7_REGRA := 'SI400Tabela("Y1",TRB->W1_CLASS)'
   SX7->(MsUnlock())
   cTexto += "O gatilho do campo W1_CLASS foi alterado." + NL   
Else
   cTexto += "O gatilho do campo W1_CLASS não foi encontrado" + NL
EndIf         
                    
                                     
Return cTexto

*------------------------*
Static Function UE054356()
*------------------------*
Local aSX2           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX2	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence       
   aEstrut:= { "X2_CHAVE","X2_PATH"  ,"X2_ARQUIVO"  ,"X2_NOME" ,"X2_NOMESPA","X2_NOMEENG","X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,;
        	   "X2_TTS","X2_UNICO","X2_PYME"}

   //Criação de novo campo na tabela EES        
   
   aAdd(aSX2,{"EEX",;                           //Chave
                   ,;                           //Pasta
	               ,;                           //Arquivo                 
                   ,;                           //Descrição
                   ,;                           //Descrição SPA
                   ,;                           //Descrição ENG
                   ,; 						    //Rotina
                   ,;                           //Modo
                   ,;                           //Deletado
                   ,;                           //TTS
              "EEX_FILIAL+EEX_NUM+EEX_PREEMB",; //Unico
                   }) 							//Pyme

   ProcRegua(Len(aSX2))

   SX2->(DbSetOrder(1))

   For i:= 1 To Len(aSX2)
       If !Empty(aSX2[i][1])
		  If SX2->(DbSeek(aSX2[i,1]))
		     lSX2	:= .T.
			 If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
				aAdd(aArqUpd,aSX2[i,1])
			 EndIf
			 RecLock("SX2",.F.)
			 For j:=1 To Len(aSX2[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...") 
		  EndIf
	   EndIf
   Next i

   If lSX2
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf
End Sequence

Return cTexto


*------------------------*
Static Function U057403()
*------------------------*
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := '' 
Local cCpoErro       := ''

Begin Sequence

SX3->(DbSetOrder(2))

   //Alteração de campos
   aSX3 :=    {{"EE9_NF", {{"X3_TAMANHO", 9 }}}}

   ProcRegua(Len(aSX3))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If SX3->(DbSeek(IncSpace(aSX3[i][1], 10, .F.)))
			 If !(SX3->X3_ARQUIVO $ cAlias)
				cAlias += SX3->X3_ARQUIVO + "/"
				aAdd(aArqUpd, SX3->X3_ARQUIVO)
			 EndIf
			 RecLock("SX3",.F.)
             For j := 1 To Len(aSX3[i][2])
                cCpoSX3 := aSX3[i][2][j][1]
                cCont   := aSX3[i][2][j][2]
                If FieldPos(cCpoSX3) > 0 .And. cCont <> Nil
                   FieldPut(FieldPos(cCpoSX3), cCont)
                EndIf
             Next
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...")
		  Else
		     cCpoErro += aSX3[i][1] + "/"
		  EndIf
	   EndIf
   Next i

   If !Empty(cAlias)
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf
   If !Empty(cCpoErro)
      cTexto += "Os seguintes campos não Foram encontrados: " + cCpoErro
   EndIf
End Sequence

Return cTexto   

*------------------------*
Static Function U044729()
*------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cUso, cReserv, cOrdem1, cOrdem2

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") 
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EEC_DSCMTS"))  // Pega X3_USADO E X3_RESERV.
      cUso := SX3->X3_USADO                       
      cReserv := SX3->X3_RESERV
   Else
      MsgStop("Campo 'EEC_DSCMTS' não Localizado no dicionário SX3. As atualizações de dicionário não poderão ser realizadas.","Atenção")
      Break
   EndIf    
	
	// Pega Ultima ordem da tabela EEC	
   SX3->(DbSetOrder(1))	
	SX3->(MsSeek("EEC"+"Z",.T.))
	SX3->(DbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "EEC"
		cOrdem1  := Soma1(SX3->X3_ORDEM)
   Else
      cOrdem1  := "J0"
	EndIf
	
	// Pega Ultima ordem da tabela EEX
	SX3->(DbSetOrder(1))	
	SX3->(MsSeek("EEX"+"Z",.T.))
	SX3->(DbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "EEX"
		cOrdem2  := Soma1(SX3->X3_ORDEM)
   Else
      cOrdem2  := "30"
	EndIf   
   
   // Dados para inclusão de novos campos no dicionário SX3
   
   aAdd(aSX3,{"EEC",;	                       //Arquivo
              cOrdem1,;					       //Ordem
			     "EEC_PTCROM",;				   //Campo    
			     "C",;	         			   //Tipo
		        01,;	            		   //Tamanho
			     0,;				   		   //Decimal
			     "CCPTC/CCROM",;    		   //Titulo
			     "CCPTC/CCROM",;	   		   //Titulo SPA
			     "CCPTC/CCROM",;	  		   //Titulo ENG
			     "ME. Amparada CCPTC/CCROM",;  //Descrição
			     "ME. Amparada CCPTC/CCROM",;  //Descrição SPA
			     "ME. Amparada CCPTC/CCROM",;  //Descrição ENG
			     "@!",;						   //Picture
			     'Pertence("12")',;			   //Valid
			     cUso,;				    	   //Usado
			     '"2"',;				       //Relação
			     ,;							   //F3
			     01,;					       //Nível
			     cReserv,;		    	       //Reserv
			     ,;						       //Check
			     ,;							   //Trigger
			     "S",;						   //Proprietário
			     "N",;						   //Browse
			     "A",;					       //Visual
			     "R",;					       //Context
			     "N",;						   //Obrigat
			     ,;							   //VldUser
			     "1=Sim;2=Não",;		       //cBox
			     "1=Si;2=No",;		           //cBox SPA
			     "1=Yes;2=No",;			       //cBox ENG
			     ,;						       //PictVar
			     "lAltera",;			       //When
			     ,;						       //IniBrw
			     ,;						       //Sxg
			     "5",;					       //Folder			
			     "N"})					       //Pyme

   aAdd(aSX3,{"EEX",;	                       //Arquivo
              cOrdem2,;			               //Ordem
			     "EEX_PTCROM",;	               //Campo    
			     "C",;	                       //Tipo
		        01,;	                       //Tamanho
			     0,;				   	       //Decimal
			     "CCPTC/CCROM",;               //Titulo
			     "CCPTC/CCROM",;	           //Titulo SPA
			     "CCPTC/CCROM",;	           //Titulo ENG
			     "ME. Amparada CCPTC/CCROM",;  //Descrição
			     "ME. Amparada CCPTC/CCROM",;  //Descrição SPA
			     "ME. Amparada CCPTC/CCROM",;  //Descrição ENG
			     "@!",;				           //Picture
			     'Pertence("12")',;	           //Valid
			     cUso,;			    	       //Usado
			     '"2"',;				       //Relação
			     ,;						       //F3
			     01,;					       //Nível
			     cReserv,;		    	       //Reserv
			     ,;						       //Check
			     ,;						       //Trigger
			     "S",;					       //Proprietário
			     "N",;					       //Browse
			     "A",;					       //Visual
			     "R",;					       //Context
			     "N",;					       //Obrigat
			     ,;						       //VldUser
			     "1=Sim;2=Nao",;		       //cBox
			     "1=Si;2=No",;				   //cBox SPA
			     "1=Yes;2=No",;			       //cBox ENG
			     ,;							   //PictVar
			     "lAltera",;				   //When
			     ,;							   //IniBrw
			     ,;							   //Sxg
			     "1",;						   //Folder			
			     "N"})						   //Pyme

   
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
          If DbSeek(aSX3[i,3])
		    RecLock("SX3", .F.)
          Else
		    RecLock("SX3",.T.)
          EndIf
          lSX3	:= .T.
		    If !(aSX3[i,1]$cAlias)
			    cAlias += aSX3[i,1]+"/"
			    aAdd(aArqUpd,aSX3[i,1])
		    EndIf
		    For j:=1 To Len(aSX3[i])
			     If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil 
			        FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			     EndIf
		    Next j
		    DbCommit()
		    MsUnlock()
	 	    IncProc("Atualizando Dicionario de Dados...") 
	    EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf
End Sequence

Return cTexto

*-------------------------*
Static Function UD050658()
*-------------------------*
//Campos
Local aSX3           := {}
Local aSX3Estrut     := {}
Local lSX3           := .F.

Local cReserv        := ""
Local cUsado         := ""

Local cAlias         := ""
Local cTexto         := ""

Local nI             := 0
Local nPos           := 0
Local i              := 0
Local j              := 0

Local aHelp          := {}

Begin Sequence

   //////////////////////
   //Criação dos Campos//
   //////////////////////

   //Campos
   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
                  "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
                  "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}

   //Não Obrigatorio
   SX3->(DbSetOrder(2))
   If SX3->(DbSeek("EDC_RE"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf

   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE"            ,"X3_VALID"   ,"X3_USADO" ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   aAdd(aSX3,{ "EDC"        ,"08"       ,"EDC_QTDBAS" ,"N"       ,7            ,0            ,"Base Estrut." ,"Base Estrut." ,"Base Estrut." ,"Base Estrut."             ,"Base Estrut."             ,"Base Estrut."             , "9999999"              ,""           , cUsado    ,""           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   aAdd(aSX3,{ "EDC"        ,"09"       ,"EDC_PERDA"  ,"N"       ,5            ,2            ,"Indice Perda" ,"Indice Perda" ,"Indice Perda" ,"Indice Perda"             ,"Indice Perda"             ,"Indice Perda"             , "@E 99.99"             ,"Positivo()" , cUsado    ,""           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   aAdd(aSX3,{ "EDC"        ,"10"       ,"EDC_QTDPRO" ,"N"       ,15           ,5            ,"Qtd. Produto" ,"Qtd. Produto" ,"Qtd. Produto" ,"Qtd. Produto"             ,"Qtd. Produto"             ,"Qtd. Produto"             , "@E 999,999,999.99999" ,"Positivo()" , cUsado    ,""           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   aAdd(aSX3,{ "EDC"        ,"11"       ,"EDC_FATNET" ,"N"       ,15           ,5            ,"Fator Net"    ,"Fator Net"    ,"Fator Net"    ,"Fator Net"                ,"Fator Net"                ,"Fator Net"                , "@E 999,999,999.99999" ,"Positivo()" , cUsado    ,""           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"V"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   aAdd(aSX3,{ "EDC"        ,"12"       ,"EDC_FATGRO" ,"N"       ,15           ,5            ,"Fator Gross"  ,"Fator Gross"  ,"Fator Gross"  ,"Fator Gross"              ,"Fator Gross"              ,"Fator Gross"              , "@E 999,999,999.99999" ,"Positivo()" , cUsado    ,""           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"V"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })


   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
  
   aAdd(aHelp,{"EDC_QTDBAS",{"Quantidade Base do Produto"}})

   aAdd(aHelp,{"EDC_PERDA" ,{"Índice de Perda para a" ,;
                             "produção do produto"    }})
   
   aAdd(aHelp,{"EDC_QTDPRO",{"Quantidades de Produtos",;
                              "relacionados ao RE "}})   

   aAdd(aHelp,{"EDC_FATNET",{"Quantidade do componente",;
                             "necessário para a produção",;
                             "da quantidade base de um conjunto"}})

   aAdd(aHelp,{"EDC_FATGRO",{"Quantidade do componente",;
                             "necessário para a produção",;
                             "da quantidade base de um conjunto",;
                             "considerando o Índice de Perda"  }})

   ////////////////////////////////
   //Inicio da Gravação de Campos//
   ////////////////////////////////
   cAlias := ""

   ProcRegua(Len(aSX3))

   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
      If !DbSeek(aSX3[i,3])
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         RecLock("SX3",.T.)
		 For j:=1 To Len(aSX3[i])
            If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != Nil

               FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
            EndIf
         Next j

         nPos := aScan(aHelp,{|e| e[1] == aSX3[i,3]})
         If nPos > 0
            PutHelp("P"+aHelp[nPos][1],aHelp[nPos][2],aHelp[nPos][2],aHelp[nPos][2],.T.)
         EndIf
         
         DbCommit()
         MsUnlock()
         IncProc("Atualizando Dicionario de Dados...") //
      EndIf
   Next i

   If lSX3
      cTexto += 'Foram incluídos campos nas seguintes tabelas: ' + cAlias +NL
   EndIf

End Sequence

Return cTexto

*-----------------------------------*
Static Function UE062467()
*-----------------------------------*

Local cTexto := ''

Begin Sequence
   DbSelectArea("SX7")
   SX7->(DbSetOrder(1))

   IF SX7->(DbSeek("EEQ_BANC  "+"001"))
      RecLock("SX7",.F.)
      SX7->X7_REGRA := "BCOAGE(M->EEQ_BANC)"
      SX7->X7_SEEK  := "N"
      SX7->X7_ALIAS := ""
      SX7->X7_ORDEM := 0
      SX7->X7_CHAVE := ""
      
      SX7->( MsUnlock() )
      cTexto := "Gatilho do Campo EEQ_BANC foi atualizado com sucesso"+NL
   Else
      cTexto := "ATENÇÃO: O Gatilho do Campo EEQ_BANC não está cadastrado no sistema"+NL
   EndIf
	
End Sequence

Return cTexto  

*------------------------*
Static Function U061332()
*------------------------*
Local lFound
Local cTexto := "O relacionamento entre as tabelas SB1 e SYD foi atualizado." + NL
SX9->(DbSetOrder(2))
lFound := SX9->(DbSeek("SB1SYD"))

SX9->(RecLock("SX9", !lFound))

SX9->X9_DOM     := "SYD"
SX9->X9_IDENT   := "011"
SX9->X9_CDOM    := "SB1"
SX9->X9_EXPDOM  := "YD_TEC"
SX9->X9_EXPCDOM := "B1_POSIPI"
SX9->X9_PROPRI  := "S"
SX9->X9_LIGDOM  := "1"
SX9->X9_LIGCDOM := "N"
SX9->X9_CONDSQL := ""
SX9->X9_USEFIL  := "S"
SX9->X9_ENABLE  := "S"

SX9->(MsUnlock())

Return cTexto 

*---------------------------*
Static Function UI062537()
*---------------------------*

Local cTexto         := ''     
Local lOk := .T.

SXB->(DbSetOrder(1))
SX3->(DbSetOrder(2))

Begin Sequence
  
   If lOk
      IF !SXB->(DbSeek("EE6AGE"+"1"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "EE6AGE" 
         SXB->XB_TIPO    := "1" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "RE"
         SXB->XB_DESCRI  := "Agentes/Empresas" 
         SXB->XB_DESCSPA := "Agentes/Empresas"
         SXB->XB_DESCENG := "Agentes/Empresas"
         SXB->XB_CONTEM  := "SY5"         
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf
   
      IF !SXB->(DbSeek("EE6AGE"+"2"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "EE6AGE"
         SXB->XB_TIPO    := "2" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "01"
         SXB->XB_CONTEM  := "EECF3AGE()" 
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf
   
      IF !SXB->(DbSeek("EE6AGE"+"5"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "EE6AGE"
         SXB->XB_TIPO    := "5" 
         SXB->XB_SEQ     := "01"
         SXB->XB_CONTEM  := "cRetorno" 
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf
   EndIf
   
   If lOk
      cTexto += "A Consulta padrao EE6AGE foi gravada com sucesso!"  + NL
   Else
      cTexto += "A Consulta padrao EE6AGE não foi gravada!" + NL
   EndIf          

   IF SX3->(DbSeek("EE6_AGENTE")) .AND. SXB->(DbSeek("EE6AGE"))
      RecLock("SX3", .F.)
      SX3->X3_F3 := "EE6AGE"
      SX3->X3_VALID := "NaoVazio() .AND. VALID_AGENTE()"
      SX3->(MsUnlock())
      
      cTexto += 'Campo EE6_AGENTE atualizado.' + NL
   Else
      cTexto += 'ATENCAO: O campo EE6_AGENTE não está na base !!! Entre em contato com a Average !!!' + NL
   EndIf
   
End Sequence

Return cTexto

*-----------------------------------*
Static Function UE063063()
*-----------------------------------*

Local cTexto := ''

Begin Sequence
   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   IF SX3->(DbSeek(IncSpace("J9_CODIGO", Len(SX3->X3_CAMPO), .F.)))
      RecLock("SX3",.F.)
      SX3->X3_PICTURE := "@R 99999"
      SX3->( MsUnlock() )
      
      cTexto := "Picture do Campo J9_CODIGO foi atualizado com sucesso"+NL
   Else
      cTexto := "ATENÇÃO: O campo J9_CODIGO não está cadastrado no sistema"+NL
   EndIf
	
End Sequence

Return cTexto 

*-----------------------------------*
Static Function UI062480()
*-----------------------------------*

Local aSX6           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX6	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criação de novo parâmetro no dicionário SX6
   aAdd(aSX6,{	Space(2),; 			//Filial
		"MV_DTTAXA",;	    //Variavel
		"C",;				//Tipo
		"Define a data referencia para buscar a taxa",;
		"",;
		"",;
		"de conversão a ser utilizada",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"dDataBase",;
		"dDataBase",;
		"dDataBase",;
		"S",;
		"N"})

   ProcRegua(Len(aSX6))

   DbSelectArea("SX6")
   SX6->(DbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !DbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
            DbCommit()
        	MsUnlock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+NL
   EndIf

End Sequence

Return cTexto 

*-----------------------------------*
Static Function UI058879()
*-----------------------------------*
 
   Local cTexto := ''

   SX1->(DbSetOrder(1))
   lSX1:= SX1->(DbSeek(IncSpace("EIC350", Len(X1_GRUPO),.F.)+"09"))
   IF !lSX1
      RecLock("SX1",.T.)
      X1_GRUPO:="EIC350"	
      X1_ORDEM:="09"	
      X1_PERGUNT:="Ordenar por ?"	
      X1_PERSPA:="?Ordenar por ?"
      X1_PERENG:="Sort by ?"	
      X1_VARIAVL:="MV_CH9"	
      X1_TIPO:="N"	
      X1_TAMANHO:=1	
      X1_DECIMAL:=0	
      X1_PRESEL:=1	
      X1_GSC:="C"	
      X1_VAR01:="mv_par09"	
      X1_DEF01:="1-Processo"	
      X1_DEFSPA1:="1-Proceso"	
      X1_DEFENG1:="1-Process"	
      X1_DEF02:="2-Vencimento"	
      X1_DEFSPA2:="2-Vencimiento"	
      X1_DEFENG2:="Due Date"	
      X1_DEF03:="3-Fornecedor"	
      X1_DEF04:="4-Grupo"	
      X1_PYME:="N" 	
      SX1->( MsUnlock() )
      cTexto := "Dicionário SX1, Grupo EIC350, Ordem 09, foi atualizado com sucesso" + NL
   EndIf  
   
   Return cTexto
	
*-----------------------------------*
Static Function UI063071()
*-----------------------------------*

   Local cTexto := ''
   
   SX1->(DbSetOrder(1))
   lSX1:= SX1->(DbSeek(IncSpace("EIR600", Len(X1_GRUPO),.F.)+"01"))
   IF !lSX1
      RecLock("SX1",.T.)
      X1_GRUPO:="EIR600"	
      X1_ORDEM:="01"	
      X1_PERGUNT:="Tipo de Consulta ?"	
      X1_PERSPA:="?Tipo de Consulta ?"
      X1_PERENG:="Search Type ?"	
      X1_VARIAVL:="mv_ch1"	
      X1_TIPO:="N"	
      X1_TAMANHO:=1	
      X1_DECIMAL:=0	
      X1_PRESEL:=4	
      X1_GSC:="C"	
      X1_VALID:='TR600VALID("TIPO")'
      X1_VAR01:="mv_par01"	
      X1_DEF01:="Nao Pagos"	
      X1_DEFSPA1:="No Pagados"	
      X1_DEFENG1:="Unpaid"	
      X1_DEF02:="Invoices a Pag."	
      X1_DEFSPA2:="Invoices a Pag."	
      X1_DEFENG2:="Payable Invs."	
      X1_DEF03:="Invoices p/Forn"	
      X1_DEFSPA3:="Invoices p/Prov"	
      X1_DEFENG3:="Supp's Invs"
      X1_DEF04:="Invoices Pagas"
      X1_DEFSPA4:="Invoices Pagad."	
      X1_DEFENG4:="Paid Invoices"	
      X1_PYME:="N" 	
      SX1->( MsUnlock() )
      cTexto := "Dicionário SX1, Grupo EIR600, Ordem 01, foi atualizado com sucesso"  +NL
   EndIf  
   
   Return cTexto          
   
*-----------------------------------*
Static Function UI061402()
*-----------------------------------*
 
Local cTexto := ''

Begin Sequence

SX1->(DbSetOrder(1))
lSX1:=SX1->(DbSeek(IncSpace("EIC285", Len(X1_GRUPO),.F.)+"04"))
IF !lSX1
   RecLock("SX1", .T.)
   SX1->X1_GRUPO   := "EIC285"
   SX1->X1_ORDEM   := "04"
   SX1->X1_PERGUNT := "Considerar dias uteis?"
   SX1->X1_VARIAVL := "MV_CH4"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 1
   SX1->X1_DECIMAL := 0
   SX1->X1_PRESEL  := 1
   SX1->X1_GSC     := "C"
   SX1->X1_VAR01   := "MV_PAR04"
   SX1->X1_DEF01   := "Sim"
   SX1->X1_DEF02   := "Não"
   SX1->(MsUnlock())
   cTexto := 'Dicionário SX1, Grupo EIC285, Ordem 04, foi atualizado com sucesso' +NL
EndIf 

End Sequence

Return cTexto

*-----------------------------------*
Static Function UE064558()
*-----------------------------------*

Local cTexto         := ''     
Local lOk := .T.

SXB->(DbSetOrder(1))
SX7->(DbSetOrder(1))

Begin Sequence
  
   If lOk
   
      IF SXB->(!Eof()) .And. SXB->(DbSeek("SYD"))
         Do While SXB->XB_ALIAS == "SYD   " 
            RecLock("SXB",.F.)
            SXB->(DbDelete())
            SXB->(MsUnlock())
            SXB->(DbSkip())
         EndDo
      EndIf

   
      IF !SXB->(DbSeek("SYD"+Space(3)+"1"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "1" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "DB"
         SXB->XB_DESCRI  := "TEC"
         SXB->XB_DESCSPA := "TEC"
         SXB->XB_DESCENG := "TEC"
         SXB->XB_CONTEM  := "SYD"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf
   
      IF !SXB->(DbSeek("SYD"+Space(3)+"2"+"01"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "2" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "01"
         SXB->XB_DESCRI  := "Codigo"
         SXB->XB_DESCSPA := "Codigo"
         SXB->XB_DESCENG := "Code"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf
   
      IF !SXB->(DbSeek("SYD"+Space(3)+"2"+"02"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "2" 
         SXB->XB_SEQ     := "02"
         SXB->XB_COLUNA  := "02"
         SXB->XB_DESCRI  := "Descricao"
         SXB->XB_DESCSPA := "Descripcion"
         SXB->XB_DESCENG := "Description" 
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf   
   
      IF !SXB->(DbSeek("SYD"+Space(3)+"4"+"01"+"01"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "01"
         SXB->XB_DESCRI  := "Codigo"
         SXB->XB_DESCSPA := "Codigo"
         SXB->XB_DESCENG := "Code" 
         SXB->XB_CONTEM  := "YD_TEC"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf   
      
      IF !SXB->(DbSeek("SYD"+Space(3)+"4"+"01"+"02"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "02"
         SXB->XB_DESCRI  := "Descricao"
         SXB->XB_DESCSPA := "Descripcion"
         SXB->XB_DESCENG := "Description" 
         SXB->XB_CONTEM  := "YD_DESC_P"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf   
      
      IF !SXB->(DbSeek("SYD"+Space(3)+"4"+"01"+"03"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "03"
         SXB->XB_DESCRI  := "EX-NCM"
         SXB->XB_DESCSPA := "EX-NCM"
         SXB->XB_DESCENG := "EX-NCM" 
         SXB->XB_CONTEM  := "YD_EX_NCM"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf  
      
      IF !SXB->(DbSeek("SYD"+Space(3)+"4"+"01"+"04"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "04"
         SXB->XB_DESCRI  := "EX-NBM"
         SXB->XB_DESCSPA := "EX-NBM"
         SXB->XB_DESCENG := "EX-NBM" 
         SXB->XB_CONTEM  := "YD_EX_NBM"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf  
      
      IF !SXB->(DbSeek("SYD"+Space(3)+"4"+"02"+"01"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "02"
         SXB->XB_COLUNA  := "01"
         SXB->XB_DESCRI  := "Descricao"
         SXB->XB_DESCSPA := "Descripcion"
         SXB->XB_DESCENG := "Description" 
         SXB->XB_CONTEM  := "YD_DESC_P"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf  
      
      IF !SXB->(DbSeek("SYD"+Space(3)+"4"+"02"+"02"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "02"
         SXB->XB_COLUNA  := "02"
         SXB->XB_DESCRI  := "Codigo"
         SXB->XB_DESCSPA := "Codigo"
         SXB->XB_DESCENG := "Code" 
         SXB->XB_CONTEM  := "YD_TEC"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf  
      
         IF !SXB->(DbSeek("SYD"+Space(3)+"4"+"02"+"03"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "02"
         SXB->XB_COLUNA  := "03"
         SXB->XB_DESCRI  := "EX-NCM"
         SXB->XB_DESCSPA := "EX-NCM"
         SXB->XB_DESCENG := "EX-NCM" 
         SXB->XB_CONTEM  := "YD_EX_NCM"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf  
      
      IF !SXB->(DbSeek("SYD"+Space(3)+"4"+"02"+"04"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "02"
         SXB->XB_COLUNA  := "04"
         SXB->XB_DESCRI  := "EX-NBM"
         SXB->XB_DESCSPA := "EX-NBM"
         SXB->XB_DESCENG := "EX-NBM" 
         SXB->XB_CONTEM  := "YD_EX_NBM"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf
      
      IF !SXB->(DbSeek("SYD"+Space(3)+"01"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "5" 
         SXB->XB_SEQ     := "01"
         SXB->XB_CONTEM  := "SYD->YD_TEC"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf  
      
      IF !SXB->(DbSeek("SYD"+Space(3)+"02"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "5" 
         SXB->XB_SEQ     := "02"
         SXB->XB_CONTEM  := "SYD->YD_EX_NCM"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf  
      
      IF !SXB->(DbSeek("SYD"+Space(3)+"03"))
         RecLock("SXB", .T.)
         SXB->XB_ALIAS   := "SYD"
         SXB->XB_TIPO    := "5" 
         SXB->XB_SEQ     := "03"
         SXB->XB_CONTEM  := "SYD->YD_EX_NBM"
         SXB->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf  
      
      IF SX7->(DbSeek("B1_POSIPI "+"001"))
         RecLock("SX7", .F.)
         SX7->X7_REGRA:= "SYD->YD_EX_NCM"
         SX7->X7_SEEK:= "S"
         SX7->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf

      IF !SX7->(DbSeek("B1_POSIPI "+"002"))
         RecLock("SX7", .T.)
         SX7->X7_CAMPO:= "B1_POSIPI"
         SX7->X7_SEQUENC:= "002"
         SX7->X7_REGRA:= "SYD->YD_EX_NBM"
         SX7->X7_CDOMIN:= "B1_EX_NBM"
         SX7->X7_TIPO:= "P"
         SX7->X7_SEEK:= "S"
         SX7->X7_ALIAS:= "SYD"
         SX7->X7_ORDEM:= 1
         SX7->X7_CHAVE:= 'xFilial("SYD")+M->B1_POSIPI+M->B1_EX_NCM'
         SX7->X7_CONDIC:= "nModulo <> 12"
         SX7->X7_PROPRI:= "S"
         SX7->(MsUnlock())
         lOk := .T.
      Else
         lOk := .F.
         Break
      EndIf
   
   EndIf
   
   If lOk
      cTexto += "A Consulta padrao SYD foi gravada com sucesso!"  +NL
      cTexto += "Gatilho do campo B1_POSIPI foi atualizado com sucesso." +NL
   Else
      cTexto += "A Consulta padrao SYD não foi gravada!" +NL
      cTexto += "Gatilho do campo B1_POSIPI não foi atualizado!" +NL
   EndIf    

End Sequence

Return cTexto 

*-----------------------------------*
Static Function UE060061()
*-----------------------------------*
 
Local cTexto := ''

Begin Sequence

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If SX3->(DbSeek(IncSpace("EX6_CLIEDE", Len(SX3->X3_CAMPO), .F.)))
   RecLock("SX3", .F.)
   SX3->X3_INIBRW   := 'POSICIONE("SA1",1,XFILIAL("SA1")+EX6->EX6_CLIENT+EX6->EX6_CLLOJA,"A1_NOME")'
   SX3->(MsUnlock())
   cTexto := "Campo EX6_CLIEDE atualizado com sucesso." +NL
EndIf

End Sequence

Return cTexto 

*-----------------------------------*
Static Function U061427()
*-----------------------------------*  

Local cTexto:= ''
                     
Begin Sequence

SX1->(DbSetOrder(1))
lSX1:=SX1->(DbSeek(IncSpace("EFFMV1",Len(X1_GRUPO),.F.)+"20"))
If lSx1
  RecLock("Sx1", .F.) 
  X1_VALID:= "If (!Empty(mv_par20),AvgExistCpo('SA2',mv_par20),.T.)"
  SX1->(MsUnlock())
  cTexto:= 'Dicionário SX1, Grupo EFFMV1, Ordem 20, foi atualizado com sucesso' +NL
EndIf  
  
End Sequence

Return cTexto  


*-----------------------------------*
Static Function U061429 ()
*-----------------------------------*      

Local cTexto :=""

Sx1->(DbSetOrder(1))
lSx1 := Sx1->(DbSeek(IncSpace("EFFBA1",Len(X1_GRUPO),.F.)+"17"))
If !lSx1
   RecLock("SX1",.T.) 
   SX1->X1_GRUPO   := "EFFBA1"
   SX1->X1_ORDEM   := "17"
   SX1->X1_PERGUNT := "Tipo de Cambio"
   SX1->X1_VARIAVL := "MV_CHH"
   SX1->X1_TIPO    := "N"
   SX1->X1_TAMANHO := 1            
   SX1->X1_DECIMAL := 0
   SX1->X1_PRESEL  := 3
   SX1->X1_GSC     := "C"
   SX1->X1_VAR01   := "mv_par17"
   SX1->X1_DEF01   := "Importação"
   SX1->X1_DEF02   := "Exportação"
   SX1->X1_DEF03   := "Ambos
   SX1->(MsUnlock())
   cTexto += 'Dicionário SX1, Grupo EFFBA1, Ordem 17, foi atualizado com sucesso' +NL
 EndIf 

Return cTexto  

*-----------------------------------*
Static Function U061454()
*-----------------------------------*      

Local cTexto :=""

lSx1 := Sx1->(DbSeek(IncSpace("ECOSC1",Len(X1_GRUPO),.F.)+"05"))
If lSx1
   RecLock("SX1",.F.) 
   SX1->X1_TIPO    := "N"          
   SX1->X1_GSC     := "C"
   SX1->(MsUnlock())
   cTexto += 'Dicionário SX1, Grupo ECOSC1, Ordem 05, foi atualizado com sucesso' +NL
 EndIf 
 
 Return cTexto   

*------------------------*
Static Function UI065896()
*------------------------*
Local cTexto  := ""
Local aCDomin := {"WI_MOEDA","WI_PERCAPL","WI_DESPBAS","WI_VALOR","WI_QTDDIAS"}
Local aRegra  := {"M->WI_MOEDA:=SYB->YB_MOEDA","M->WI_PERCAPL:=SYB->YB_PERCAPL","M->WI_DESPBAS:=SYB->YB_DESPBAS",;
                  "M->WI_VALOR:=SYB->YB_VALOR","M->WI_QTDDIAS:=SYB->YB_QTDEDIA"}
Local cSeek   := "S"
Local nOrdem  := 1
Local cChave  := "xFilial("+CHR(34)+"SYB"+CHR(34)+")+M->WI_DESP"
Local cAlias  := "SYB"

Local cCDomin := ""
Local nPos    := 0

Begin Sequence

   DbSelectArea("SX7")
   SX7->(DbSetOrder(1))
   If SX7->(DbSeek("WI_DESP"))
      While SX7->(!Eof()) .and. AllTrim(SX7->X7_CAMPO) == "WI_DESP"
         
         cCDomin := Alltrim(SX7->X7_CDOMIN)
         
         nPos := aScan(aCDomin,cCDomin)
         If nPos > 0
            If aRegra[nPos] == Alltrim(SX7->X7_REGRA) .and. cSeek == Alltrim(SX7->X7_SEEK) .and. ;
               nOrdem == SX7->X7_ORDEM .and. cChave == Alltrim(SX7->X7_CHAVE) .and. cAlias == Alltrim(SX7->X7_ALIAS)
            
               SX7->(RecLock("SX7",.F.))
               SX7->(DbDelete())         
               SX7->(MsUnlock())
            
               cTexto += "A sequencia " + SX7->X7_SEQUENC + " de gatilho para o campo WI_DESP foi deletada." + NL
            EndIf
         EndIf
      
         SX7->(DbSkip())
      EndDo
   EndIf
   
End Sequence

Return cTexto

*-------------------------*
Static Function UI063355()
*-------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   // Dados para alterações do dicionário SX3  
   
   aAdd(aSX3,{"EI6",;	                //Arquivo
              ,;					    //Ordem
			  "EI6_TOTAL",;	            //Campo    
			  ,;			            //Tipo
		      15,;			            //Tamanho
			  5,;						//Decimal
			  ,;                        //Titulo
			  ,;	                    //Titulo SPA
			  ,;		                //Titulo ENG
			  ,;	                    //Descrição
			  ,;                        //Descrição SPA
			  ,;                    	//Descrição ENG
			  "@E 999,999,999.99999",;	//Picture
			  ,;						//Valid
			  ,;				    	//Usado
			  ,;						//Relação
			  ,;						//F3
			  ,;						//Nível
			  ,;				    	//Reserv
			  ,;						//Check
			  ,;						//Trigger
			  ,;						//Proprietário
			  ,;						//Browse
			  ,;						//Visual
			  ,;						//Context
			  ,;						//Obrigat
			  ,;						//VldUser
			  ,;						//cBox
			  ,;						//cBox SPA
			  ,;						//cBox ENG
			  ,;						//PictVar
			  ,;						//When
			  ,;						//IniBrw
			  ,;						//Sxg
			  ,;						//Folder			
			  })						//Pyme
			  
   aAdd(aSX3,{"EI6",;	                //Arquivo
              ,;					    //Ordem
			  "EI6_QTD_EM",;	        //Campo    
			  ,;			            //Tipo
		      10,;			            //Tamanho
			  5,;						//Decimal
			  ,;                        //Titulo
			  ,;	                    //Titulo SPA
			  ,;		                //Titulo ENG
			  ,;	                    //Descrição
			  ,;                        //Descrição SPA
			  ,;                    	//Descrição ENG
			  "@E 9,999.99999",;     	//Picture
			  ,;						//Valid
			  ,;				    	//Usado
			  ,;						//Relação
			  ,;						//F3
			  ,;						//Nível
			  ,;				    	//Reserv
			  ,;						//Check
			  ,;						//Trigger
			  ,;						//Proprietário
			  ,;						//Browse
			  ,;						//Visual
			  ,;						//Context
			  ,;						//Obrigat
			  ,;						//VldUser
			  ,;						//cBox
			  ,;						//cBox SPA
			  ,;						//cBox ENG
			  ,;						//PictVar
			  ,;						//When
			  ,;						//IniBrw
			  ,;						//Sxg
			  ,;						//Folder			
			  })						//Pyme


   ProcRegua(Len(aSX3))
   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If DbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.F.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil .And. j <> 1 .And. j <> 3
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf
End Sequence

Return cTexto

*------------------------*
Static Function UD062232()
*------------------------*
Local aSX6           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX6	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criação de novo parâmetro no dicionário SX6
   aAdd(aSX6,{	Space(2),; 		                            	//Filial
		"MV_EDC0004",;	                                        //Variável
		"L",;				                                    //Tipo
		"Habilita (conteudo = T) / Desabilita(conteudo =F)",;   //Descrição
		"Habilita (conteudo = T) / Desabilita(conteudo =F)",;   //Descrição SPA
		"Habilita (conteudo = T) / Desabilita(conteudo =F)",;	//Descrição ENG
		"a comparacao de estruturas nas validacoes do",;        //Complemento Descrição
		"a comparacao de estruturas nas validacoes do",;		//Complemento Descrição SPA
		"a comparacao de estruturas nas validacoes do",;		//Complemento Descrição ENG
		"modulo DrawBack.",;                                    //Complemento 2 Descrição
		"modulo DrawBack.",;									//Complemento 2 Descrição SPA
		"modulo DrawBack.",;									//Complemento 2 Descrição ENG
		"F",;                                                   //Conteúdo
		"F",;                                                   //Conteúdo SPA
		"F",;                                                   //Conteúdo ENG
		"S",;                                                   //Proprietário
		"N"})                                                   //Pyme

   ProcRegua(Len(aSX6))

   DbSelectArea("SX6")
   SX6->(DbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !DbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
            DbCommit()
        	MsUnlock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+NL
   EndIf

End Sequence

Return cTexto

*-------------------------*
Static Function UE055834()
*-------------------------*
Local aSIX           := {}
Local aSX2           := {}  
Local aSX3           := {}  
Local aSX6           := {}  
Local aSX7           := {}  
Local aSXB           := {}  
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local nI             := 0
Local lSIX	         := .F.
Local lSX2	         := .F.
Local lSX3	         := .F.
Local lSX6	         := .F.
Local lSX7	         := .F.
Local lSXB	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cResFil, cUsFil,cObrFil
Local cResObrig, cUsObrig,cObrObrig
Local cResNorm, cUsNorm,cObrNorm
Local cResNBrow, cUsNBrow,cObrNBrow
Local aHelp := {}
Local lDelInd   := .F.
Local NL := CHR(13) + CHR(10)

Begin Sequence       
   // Atualiza SX2 
   aEstrut:= { "X2_CHAVE","X2_PATH"  ,"X2_ARQUIVO"  ,"X2_NOME" ,"X2_NOMESPA","X2_NOMEENG","X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,;
        	   "X2_TTS","X2_UNICO","X2_PYME"}

   //Criação de novo campo na tabela EES   
   
   aAdd(aSX2,{"EYU",;    					     //Chave
              "\DATA\",; 					     //Pasta
	          "EYU"+SM0->M0_CODIGO+"0",;		     //Arquivo
              "DADOS FABR.ITENS EMBARQUE EXP.",; //Descrição
              "DADOS FABR.ITENS EMBARQUE EXP.",; //Descrição SPA
              "DADOS FABR.ITENS EMBARQUE EXP.",; //Descrição ENG
                   ,; 							 //Rotina
              "E"  ,; 							 //Modo
                   ,; 							 //Deletado
                   ,; 							 //TTS
                   ,; 							 //Único
                   }) 							 //Pyme

   ProcRegua(Len(aSX2))

   SX2->(DbSetOrder(1))

   For i:= 1 To Len(aSX2)
       If !Empty(aSX2[i][1])
		  If !SX2->(DbSeek(aSX2[i,1]))
		     lSX2	:= .T.
			 If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
				aAdd(aArqUpd,aSX2[i,1])
			 EndIf
			 RecLock("SX2",.T.)
			 For j:=1 To Len(aSX2[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If lSX2
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf
//End Sequence

//Return cTexto
//********
 //Cria campos SX3
 aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo Usado
   SX3->(DbSetOrder(2))     
   cResFil := ""
   cUsFil  := ""
   cObrFil := ""
   If SX3->(MsSeek("EEC_FILIAL"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cResFil := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
	      If "X3_OBRIGAT"  $ SX3->(FieldName(nI))
		     cObrFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf
   cResObrig := ""
   cUsObrig  := ""
   cObrObrig := ""
   If SX3->(MsSeek("EEC_PREEMB"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cResObrig := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsObrig  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
	      If "X3_OBRIGAT"  $ SX3->(FieldName(nI))
		     cObrObrig  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf
   cResNorm := ""
   cUsNorm := ""
   cObrNorm := ""
   If SX3->(MsSeek("EEC_DTPROC"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cResNorm := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsNorm  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
	      If "X3_OBRIGAT"  $ SX3->(FieldName(nI))
		     cObrNorm  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   cResNBrow := ""
   cUsNBrow := ""
   cObrNBrow := ""
   If SX3->(MsSeek("EEC_ENDIMP"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cResNBrow := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsNBrow  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
	      If "X3_OBRIGAT"  $ SX3->(FieldName(nI))
		     cObrNBrow  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   //Criação de Campos da Tabela EYU.
   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "01",;								//Ordem
			  "EYU_FILIAL",;						//Campo
			  "C",;			        				//Tipo
		       2,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Filial",;    				        //Titulo
			  "Sucursal",;  				        //Titulo SPA
			  "Branch",;	    				    //Titulo ENG
			  "Filial do Sistema",;                 //Descrição
			  "Sucursal ",;                         //Descrição SPA
			  "Branch ",;		                    //Descrição ENG
  			  "",;								    //Picture
  		      "",;  		                        //Valid 
			  cUsFil,;				             	//Usado
			  "",;    					            //Relação
			  "",;						            //F3
			  1,;						            //Nível
			  cResFil,;				             	//Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "N",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrFil,;						        //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme
			  
   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "02",;								//Ordem
			  "EYU_PREEMB",;						//Campo
			  "C",;			        				//Tipo
		       20,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Processo",;    				        //Titulo
			  "Processo",;  				        //Titulo SPA
			  "Processo",;	    				    //Titulo ENG
			  "Processo de Exportacao",;            //Descrição
			  "Processo de Exportacao",;            //Descrição SPA
			  "Processo de Exportacao",;            //Descrição ENG
  			  "@!",;								//Picture
  		      "",;  		                        //Valid
			  cUsNorm,;				             	//Usado
			  "",;       			                //Relação
			  "EEC",;						        //F3
			  1,;						            //Nível
			  cResNorm,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "N",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrNorm,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme
			  
   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "03",;								//Ordem
			  "EYU_SEQEMB",;						//Campo
			  "C",;			        				//Tipo
		       6,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Seq.Embarq.",;    				    //Titulo
			  "Seq.Embarq.",;  				        //Titulo SPA
			  "Seq.Embarq.",;	    				//Titulo ENG
			  "Ordem de embarque",;                 //Descrição
			  "Ordem de embarque",;                 //Descrição SPA
			  "Ordem de embarque",;                 //Descrição ENG
  			  "@R !!!!!!",;							//Picture
  		      "",;  		                        //Valid
			  cUsNorm,;				             	//Usado
			  "",;       			                //Relação
			  "",;						            //F3
			  1,;						            //Nível
			  cResNorm,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "N",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrNorm,;				            //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme                 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "04",;								//Ordem
			  "EYU_PR_DES",;						//Campo
			  "C",;			        				//Tipo
		       6,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Descricao",;    				        //Titulo
			  "Descricao",;  				        //Titulo SPA
			  "Descricao",;	    				    //Titulo ENG
			  "Codigo Memo Descric. Prod",;         //Descrição
			  "Codigo Memo Descric. Prod",;         //Descrição SPA
			  "Codigo Memo Descric. Prod",;         //Descrição ENG
  			  "",;							        //Picture
  		      "",;  		                        //Valid
			  cUsNorm,;				             	//Usado
			  "",;       			                //Relação
			  "",;						            //F3
			  1,;						            //Nível
			  cResNorm,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "N",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrNorm,;				            //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "04",;								//Ordem
			  "EYU_PR_DES",;						//Campo
			  "C",;			        				//Tipo
		       6,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Descricao",;    				        //Titulo
			  "Descricao",;  				        //Titulo SPA
			  "Descricao",;	    				    //Titulo ENG
			  "Codigo Memo Descric. Prod",;         //Descrição
			  "Codigo Memo Descric. Prod",;         //Descrição SPA
			  "Codigo Memo Descric. Prod",;         //Descrição ENG
  			  "",;							        //Picture
  		      "",;  		                        //Valid
			  cUsNorm,;				             	//Usado
			  "",;       			                //Relação
			  "",;						            //F3
			  1,;						            //Nível
			  cResNorm,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "N",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrNorm,;				            //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "05",;								//Ordem
			  "EYU_TIPO",;		    				//Campo
			  "C",;			        				//Tipo
		       1,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Tipo",;    				            //Titulo
			  "Tipo",;  				            //Titulo SPA
			  "Tipo",;	    				        //Titulo ENG
			  "Tipo",;                              //Descrição
			  "Tipo",;                              //Descrição SPA
			  "Tipo",;                              //Descrição ENG
  			  "@!",;							    //Picture
  		      'AE109VlFabr("EYU_TIPO") .And. Pertence("12")',; //Valid
              cUsObrig,;				            //Usado
			  '"1"',;      			                //Relação
			  "",;						            //F3
			  1,;						            //Nível	  
			  cResObrig,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrObrig,;				            //Obrigat
			  "",;						            //VldUser
			  "1=Empresa Industrial-Intermediaria;2=Fabricante-Intermediario",; //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "06",;								//Ordem
			  "EYU_FABR",;		    				//Campo
			  "C",;			        				//Tipo
		       6,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Fabricante",;    				    //Titulo
			  "Fabricante",;  				        //Titulo SPA
			  "Fabricante",;	    				//Titulo ENG
			  "Fabricante",;                        //Descrição
			  "Fabricante",;                        //Descrição SPA
			  "Fabricante",;                        //Descrição ENG
  			  "@!",;						        //Picture
  		      'Vazio() .Or. ExistCpo("SA2")',;      //Valid
			  cUsNorm,;				             	//Usado
			  "",;       			                //Relação
			  "For",;						        //F3
			  1,;						            //Nível
			  cResNorm,;				            //Reserv
			  "",;					            	//Check
			  "S",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrNorm,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "07",;								//Ordem
			  "EYU_FA_LOJ",;		   				//Campo
			  "C",;			        				//Tipo
		       2,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Loja Fabr.",;    				    //Titulo
			  "Loja Fabr.",;  				        //Titulo SPA
			  "Loja Fabr.",;	    				//Titulo ENG
			  "Loja Fabricante",;                   //Descrição
			  "Loja Fabricante",;                   //Descrição SPA
			  "Loja Fabricante",;                   //Descrição ENG
  			  "@!",;						        //Picture
  		      'Vazio() .Or. ExistCpo("SA2",M->EYU_FABR+M->EYU_FA_LOJ)',; //Valid
			  cUsNorm,;				             	//Usado
			  "",;       			                //Relação
			  "",;						            //F3
			  1,;						            //Nível
			  cResNorm,;				            //Reserv
			  "",;					            	//Check
			  "S",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;	    				            //Context
			  cObrNorm,;				            //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "08",;								//Ordem
			  "EYU_FA_DES",;		   				//Campo
			  "C",;			        				//Tipo
		       20,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Nome Fabr.",;    				    //Titulo
			  "Nome Fabr.",;  				        //Titulo SPA
			  "Nome Fabr.",;	    				//Titulo ENG
			  "Nome Fantasia Fabricante",;          //Descrição
			  "Nome Fantasia Fabricante",;          //Descrição SPA
			  "Nome Fantasia Fabricante",;          //Descrição ENG
  			  "@!",;						        //Picture
  		      "",; 									//Valid
			  cUsNBrow,;				            //Usado
			  'POSICIONE("SA2",1,XFILIAL("SA2")+M->EYU_FABR+M->EYU_FA_LOJ,"A2_NREDUZ")',;  //Relação
			  "",;						            //F3
			  1,;						            //Nível
			  cResNBrow,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "N",;						            //Browse
			  "V",;						            //Visual
			  "V",;						            //Context
			  cObrNBrow,;				            //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "09",;								//Ordem
			  "EYU_CNPJ",;		   				    //Campo
			  "C",;			        				//Tipo
		       14,;	                				//Tamanho
			   0,;				  					//Decimal
			  "CNPJ Fabr.",;    				    //Titulo
			  "CNPJ Fabr.",;  				        //Titulo SPA
			  "CNPJ Fabr.",;	    				//Titulo ENG
			  "CNPJ Fabricante",;                   //Descrição
			  "CNPJ Fabricante",;                   //Descrição SPA
			  "CNPJ Fabricante",;                   //Descrição ENG
  			  "@R 99.999.999/9999-99",;				//Picture
  		      'AE109VlFabr("EYU_CNPJ")',;           //Valid
			  cUsObrig,;				            //Usado
			  "",;       			                //Relação
			  "",;						            //F3
			  1,;						            //Nível
			  cResObrig,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrObrig,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "10",;								//Ordem
			  "EYU_UF",;		   				    //Campo
			  "C",;			        				//Tipo
		       2,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Unid.Federac",;    				    //Titulo
			  "Unid.Federac",;  				    //Titulo SPA
			  "Unid.Federac",;	    				//Titulo ENG
			  "Unidade Federacao Fabrica",;         //Descrição
			  "Unidade Federacao Fabrica",;         //Descrição SPA
			  "Unidade Federacao Fabrica",;         //Descrição ENG
  			  "@!",;				                //Picture
  		      'ExistCpo("SX5","12"+M->EYU_UF)',;    //Valid
			  cUsObrig,;				            //Usado
			  "",;       			                //Relação
			  "12",;						        //F3
			  1,;						            //Nível
			  cResObrig,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrObrig,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "11",;								//Ordem
			  "EYU_ATOCON",;		   				//Campo
			  "C",;			        				//Tipo
		       13,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Ato Concesso",;    				    //Titulo
			  "Ato Concesso",;  				    //Titulo SPA
			  "Ato Concesso",;	    				//Titulo ENG
			  "Ato Concessorio Mod. Susp",;         //Descrição
			  "Ato Concessorio Mod. Susp",;         //Descrição SPA
			  "Ato Concessorio Mod. Susp",;         //Descrição ENG
  			  "9999999999999",;				        //Picture
  		      '',;                                  //Valid
			  cUsNorm,;				             	//Usado
			  "",;       			                //Relação
			  "EI1",;						        //F3
			  1,;						            //Nível
			  cResNorm,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrNorm,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "12",;								//Ordem
			  "EYU_PROD",;		   				    //Campo
			  "C",;			        				//Tipo
		       15,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Cod.Produto",;    				    //Titulo
			  "Cod.Produto",;  				        //Titulo SPA
			  "Cod.Produto",;	    				//Titulo ENG
			  "Codigo do Produto",;                 //Descrição
			  "Codigo do Produto",;                 //Descrição SPA
			  "Codigo do Produto",;                 //Descrição ENG
  			  "@!",;				                //Picture
  		      'Vazio() .Or. ExistCpo("SB1")',;      //Valid
			  cUsNorm,;				             	//Usado
			  "",;       			                //Relação
			  "EYUPRD",;					        //F3
			  1,;						            //Nível
			  cResNorm,;				            //Reserv
			  "",;					            	//Check
			  "S",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrNorm,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "13",;								//Ordem
			  "EYU_VM_DES",;		   				//Campo
			  "M",;			        				//Tipo
		       60,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Desc.Prod.",;    				    //Titulo
			  "Desc.Prod.",;  				        //Titulo SPA
			  "Desc.Prod.",;	    				//Titulo ENG
			  "Descricao do Produto Inte",;         //Descrição
			  "Descricao do Produto Inte",;         //Descrição SPA
			  "Descricao do Produto Inte",;         //Descrição ENG
  			  "",;				                    //Picture
  		      '',;                                  //Valid
			  cUsNBrow,;				            //Usado
			  'EECINIPAD("EYU_VM_DES")',;       	//Relação
			  "",;					                //F3
			  1,;						            //Nível
			  cResNBrow,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "N",;						            //Browse
			  "A",;						            //Visual
			  "V",;						            //Context
			  cObrNBrow,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "14",;								//Ordem
			  "EYU_POSIPI",;		 			    //Campo
			  "C",;			        				//Tipo
		       10,;	                				//Tamanho
			   0,;				  					//Decimal
			  "NCM",;    				            //Titulo
			  "NCM",;  				                //Titulo SPA
			  "NCM",;	    				        //Titulo ENG
			  "NCM Produto Intermediario",;         //Descrição
			  "NCM Produto Intermediario",;         //Descrição SPA
			  "NCM Produto Intermediario",;         //Descrição ENG
  			  "@R 9999.99.99",;				        //Picture
  		      'Vazio() .OR.ExistCpo("SYD",M->EYU_POSIPI)',; //Valid
			  cUsObrig,;				            //Usado
			  '',;       		                	//Relação
			  "SYD",;					            //F3
			  1,;						            //Nível
			  cResObrig,;				            //Reserv
			  "",;					            	//Check
			  "S",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrObrig,;				            //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 
   
   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "15",;								//Ordem
			  "EYU_NCMDES",;		 			    //Campo
			  "C",;			        				//Tipo
		       40,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Descric. NCM",;    				    //Titulo
			  "Descric. NCM",;  				    //Titulo SPA
			  "Descric. NCM",;	    				//Titulo ENG
			  "Descricao NCM",;                     //Descrição
			  "Descricao NCM",;                     //Descrição SPA
			  "Descricao NCM",;                     //Descrição ENG
  			  "@!",;				                //Picture
  		      '',;                                  //Valid
			  cUsNBrow,;				            //Usado
			  'POSICIONE("SYD",1,XFILIAL("SYD")+M->EYU_POSIPI,"YD_DESC_P")',;  //Relação
			  "",;					                //F3
			  1,;						            //Nível
			  cResNBrow,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "N",;						            //Browse
			  "V",;						            //Visual
			  "V",;						            //Context
			  cObrNBrow,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "16",;								//Ordem
			  "EYU_NCM_UM",;		 			    //Campo
			  "C",;			        				//Tipo
		       2,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Unidade NCM",;    				    //Titulo
			  "Unidade NCM",;  				        //Titulo SPA
			  "Unidade NCM",;	    				//Titulo ENG
			  "Unidade NCM",;                       //Descrição
			  "Unidade NCM",;                       //Descrição SPA
			  "Unidade NCM",;                       //Descrição ENG
  			  "@!",;				                //Picture
  		      'Vazio() .OR. ExistCpo("SAH",M->EYU_NCM_UM)',; //Valid
			  cUsNorm,;				             	//Usado
			  '',;                                  //Relação
			  "SAH",;					            //F3
			  1,;						            //Nível
			  cResNorm,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrNorm,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "17",;								//Ordem
			  "EYU_QTD",;		 			        //Campo
			  "N",;			        				//Tipo
		       15,;	                				//Tamanho
			   3,;				  					//Decimal
			  "Qtd.Intermed",;    				    //Titulo
			  "Qtd.Intermed",;  			        //Titulo SPA
			  "Qtd.Intermed",;	    				//Titulo ENG
			  "Quantidade Produto Interm",;         //Descrição
			  "Quantidade Produto Interm",;         //Descrição SPA
			  "Quantidade Produto Interm",;         //Descrição ENG
  			  "@E 999,999,999.999",;                //Picture
  		      '',;                                  //Valid
			  cUsObrig,;				            //Usado
			  '',;                                  //Relação
			  "",;					                //F3
			  1,;						            //Nível
			  cResObrig,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrObrig,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 			  

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "18",;								//Ordem
			  "EYU_UMPROD",;		 			    //Campo
			  "C",;			        				//Tipo
		       2,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Unid.Med.Pro",;    				    //Titulo
			  "Unid.Med.Pro",;  			        //Titulo SPA
			  "Unid.Med.Pro",;	    				//Titulo ENG
			  "Unidade Medida do Produto",;         //Descrição
			  "Unidade Medida do Produto",;         //Descrição SPA
			  "Unidade Medida do Produto",;         //Descrição ENG
  			  "@!",;                                //Picture
  		      'Vazio() .OR. ExistCpo("SAH",M->EYU_UMPROD)',; //Valid
			  cUsObrig,;				            //Usado
			  '',;                                  //Relação
			  "SAH",;					            //F3
			  1,;						            //Nível
			  cResObrig,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrObrig,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 			  

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "19",;								//Ordem
			  "EYU_QTDPRO",;		 			    //Campo
			  "N",;			        				//Tipo
		       15,;	                				//Tamanho
			   3,;				  					//Decimal
			  "Qtd.Prod.Fin",;    				    //Titulo
			  "Qtd.Prod.Fin",;  			        //Titulo SPA
			  "Qtd.Prod.Fin",;	    				//Titulo ENG
			  "Quantidade Produto Final",;          //Descrição
			  "Quantidade Produto Final",;          //Descrição SPA
			  "Quantidade Produto Final",;          //Descrição ENG
  			  "@E 999,999,999.999",;                //Picture
  		      'AE109VlFabr("EYU_QTDPRO")',;         //Valid
			  cUsObrig,;				            //Usado
			  '',;                                  //Relação
			  "",;   					            //F3
			  1,;						            //Nível
			  cResObrig,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrObrig,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 			  

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "20",;								//Ordem
			  "EYU_MOEDA",;		 			        //Campo
			  "C",;			        				//Tipo
		       3,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Moeda",;    				            //Titulo
			  "Moeda",;  			                //Titulo SPA
			  "Moeda",;	    			         	//Titulo ENG
			  "Moeda",;                             //Descrição
			  "Moeda",;                             //Descrição SPA
			  "Moeda",;                             //Descrição ENG
  			  "@!",;                                //Picture
  		      'NaoVazio() .AND. EXISTCPO("SYF")',;  //Valid			
			  cUsObrig,;				            //Usado
			  '',;                                  //Relação
			  "SYF",;   					        //F3
			  1,;						            //Nível
			  cResObrig,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrObrig,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 			  

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "21",;								//Ordem
			  "EYU_DTNF",;		 			        //Campo
			  "D",;			        				//Tipo
		       8,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Data N.F.",;    				        //Titulo
			  "Data N.F.",;  			            //Titulo SPA
			  "Data N.F.",;	    			        //Titulo ENG
			  "Data Nota Fisc. Forn. Pro",;         //Descrição
			  "Data Nota Fisc. Forn. Pro",;         //Descrição SPA
			  "Data Nota Fisc. Forn. Pro",;         //Descrição ENG
  			  "@D",;                                //Picture
  		      'AE109VlFabr("EYU_VALOR")',;          //Valid
			  cUsNorm,;				             	//Usado
			  '',;                                  //Relação
			  "",;      					        //F3
			  1,;						            //Nível
			  cResNorm,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrNorm,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 			  

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "22",;								//Ordem
			  "EYU_VALOR",;		 			        //Campo
			  "N",;			        				//Tipo
		       17,;	                				//Tamanho
			   2,;				  					//Decimal
			  "Valor Total",;    				    //Titulo
			  "Valor Total",;  			            //Titulo SPA
			  "Valor Total",;	    			    //Titulo ENG
			  "Valor Total Produto",;               //Descrição
			  "Valor Total Produto",;               //Descrição SPA
			  "Valor Total Produto",;               //Descrição ENG
  			  "@E 999,999,999,999.99",;             //Picture
  		      'AE109VlFabr("EYU_VALOR")',;          //Valid
			  cUsNorm,;				             	//Usado
			  '',;                                  //Relação
			  "",;      					        //F3
			  1,;						            //Nível
			  cResNorm,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "S",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrNorm,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 			  

   aAdd(aSX3,{"EYU",;	            				//Arquivo
              "23",;								//Ordem
			  "EYU_SEQED3",;		 			    //Campo
			  "C",;			        				//Tipo
		       3,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Seq. A.C.",;    				        //Titulo
			  "Seq. A.C.",;  			            //Titulo SPA
			  "Seq. A.C.",;	    			        //Titulo ENG
			  "Sequencia no Ato Conc.",;            //Descrição
			  "Sequencia no Ato Conc.",;            //Descrição SPA
			  "Sequencia no Ato Conc.",;            //Descrição ENG
  			  "999",;                               //Picture
  		      '',;                                  //Valid
			  cUsNBrow,;				            //Usado
			  '',;                                  //Relação
			  "",;      					        //F3
			  1,;						            //Nível
			  cResNBrow,;				            //Reserv
			  "",;					            	//Check
			  "",;						            //Trigger
			  "S",;						            //Proprietário
			  "N",;						            //Browse
			  "A",;						            //Visual
			  "R",;						            //Context
			  cObrNBrow,;						    //Obrigat
			  "",;						            //VldUser
			  "",; 		                            //cBox
			  "",;						            //cBox SPA
			  "",;						            //cBox ENG
			  "",;						            //PictVar
			  "",;						            //When
			  "",;						            //IniBrw
			  "",;						            //Sxg
			  "",;						            //Folder
			  "N"})						            //Pyme 			  
			                                                               
   aAdd(aSX3,{ "EDC"        ,;    //Arquivo
               "08"       ,;      //Ordem
               "EDC_QTDBAS" ,;    //Campo
               "N"       ,;       //Tipo 
               7            ,;    //Tamanho
               0            ,;    //Decimal
               "Base Estrut." ,;  //Titulo
               "Base Estrut." ,;  //Titulo SPA
               "Base Estrut." ,;  //Titulo ENG
               "Base Estrut." ,;  //Descrição
               "Base Estrut." ,;  //Descrição SPA
               "Base Estrut." ,;  //Descrição ENG
               "9999999"      ,;  //Picture
               ""           ,;    //Valid
               cUsNBrow    ,;     //Usado
               ""           ,;    //Relação
               ""      ,;         //F3
               1          ,;      //Nível
               cResNBrow    ,;    //Reserv
               ""         ,;      //Check
               ""           ,;    //Trigger
               ""          ,;     //Proprietário
               "N"         ,;     //Browse
               "A"         ,;     //Visual
               "R"         ,;     //Context
               ""          ,;     //Obrigat
               ""          ,;     //VldUser
               ""        ,;       //cBox
               ""           ,;    //cBox SPA 
               ""           ,;    //cBox ENG
               ""           ,;    //PictVar
               ""        ,;       //When 
               ""          ,;     //IniBrw
               ""          ,;     //Sxg
               ""          ,;     //Folder
               "N"      })        //Pyme 
               			  
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE"            ,"X3_VALID"   ,"X3_USADO" ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"               
   aAdd(aSX3,{ "EDC"        ,"09"       ,"EDC_PERDA"  ,"N"       ,5            ,2            ,"Indice Perda" ,"Indice Perda" ,"Indice Perda" ,"Indice Perda"             ,"Indice Perda"             ,"Indice Perda"             , "@E 99.99"             ,"Positivo()" , cUsNBrow    ,""           ,""      ,1          , cResNBrow    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   aAdd(aSX3,{ "EDC"        ,"10"       ,"EDC_QTDPRO" ,"N"       ,15           ,5            ,"Qtd. Produto" ,"Qtd. Produto" ,"Qtd. Produto" ,"Qtd. Produto"             ,"Qtd. Produto"             ,"Qtd. Produto"             , "@E 999,999,999.99999" ,"Positivo()" , cUsNBrow    ,""           ,""      ,1          , cResNBrow    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   aAdd(aSX3,{ "EDC"        ,"11"       ,"EDC_FATNET" ,"N"       ,15           ,5            ,"Fator Net"    ,"Fator Net"    ,"Fator Net"    ,"Fator Net"                ,"Fator Net"                ,"Fator Net"                , "@E 999,999,999.99999" ,"Positivo()" , cUsNBrow    ,""           ,""      ,1          , cResNBrow    ,""         ,""           ,""          ,"N"         ,"A"         ,"V"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   aAdd(aSX3,{ "EDC"        ,"12"       ,"EDC_FATGRO" ,"N"       ,15           ,5            ,"Fator Gross"  ,"Fator Gross"  ,"Fator Gross"  ,"Fator Gross"              ,"Fator Gross"              ,"Fator Gross"              , "@E 999,999,999.99999" ,"Positivo()" , cUsNBrow    ,""           ,""      ,1          , cResNBrow    ,""         ,""           ,""          ,"N"         ,"A"         ,"V"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   aAdd(aSX3,{ "ED9"        ,"23"       ,"ED9_SEQSIS" ,"N"       ,3            ,0            ,"Seq.AC."      ,"Seq.AC."      ,"Seq.AC."      ,"Sequencia Ato C."         ,"Sequencia Ato C."         ,"Sequencia Ato C."         , "999"                  ,"Positivo()" , cUsNBrow    ,""           ,""      ,1          , cResNBrow    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })   
   aAdd(aHelp,{"EDC_QTDBAS",{"Quantidade Base do Produto"}})

   aAdd(aHelp,{"EDC_PERDA" ,{"Índice de Perda para a" ,;
                             "produção do produto"    }})
   
   aAdd(aHelp,{"EDC_QTDPRO",{"Quantidades de Produtos",;
                              "relacionados ao RE "}})   

   aAdd(aHelp,{"EDC_FATNET",{"Quantidade do componente",;
                             "necessário para a produção",;
                             "da quantidade base de um conjunto"}})

   aAdd(aHelp,{"EDC_FATGRO",{"Quantidade do componente",;
                             "necessário para a produção",;
                             "da quantidade base de um conjunto",;
                             "considerando o Índice de Perda"  }})
                             
   aAdd(aHelp,{"EYU_PREEMB",{"Numero do processo de exportação"}})
   aAdd(aHelp,{"EYU_SEQEMB",{"Numero da sequencia do item de ",;
                             "embarque na qual os itens",;
                             "intermediários estão vinculados"}}) 
   aAdd(aHelp,{"EYU_PR_DES",{"Código memo da descrição do ",;
                             "Produto."}}) 

   aAdd(aHelp,{"EYU_TIPO",{"Determina qual é o tipo do fabricante ",;
                           "do item itermediário.",;
                           "1=Empresa Industrial Intermediária",;
                           "2=Fabricante Intermediário"}}) 
   
   aAdd(aHelp,{"EYU_FABR",{"Código do fabricante do produto ",;
                             "Intermediário."}}) 

   aAdd(aHelp,{"EYU_FA_LOJ",{"Loja do fabricante do produto ",;
                             "Intermediário."}}) 
   
   aAdd(aHelp,{"EYU_FA_DES",{"Nome Fantasia do fabricante",; 
                             "do produto Intermediário."}}) 

   aAdd(aHelp,{"EYU_CNPJ",{"Numero do CNPJ do fabricante ",;
                           "do produto Intermediário."}}) 

   aAdd(aHelp,{"EYU_UF",{"Unidade da Federação do fabricante ",;
                           "do produto Intermediário."}}) 

   aAdd(aHelp,{"EYU_ATOCON",{"Numero do Ato Concessorio do ",;
                           " produto Intermediário."}}) 

   aAdd(aHelp,{"EYU_PROD",{"Código do Produto Intermediário "}}) 

   aAdd(aHelp,{"EYU_VM_DES",{"Descrição do produto Intermediário."}}) 

   aAdd(aHelp,{"EYU_POSIPI",{"Numero da NCM do ",;
                           "produto Intermediário."}}) 

   aAdd(aHelp,{"EYU_NCMDES",{"Descrição da NCM do ",;
                           "produto Intermediário."}}) 

   aAdd(aHelp,{"EYU_NCM_UM",{"Unidade de medida estatistica ",;
                           "da NCM do produto Intermediário."}}) 

   aAdd(aHelp,{"EYU_QTD",{"Quantidade de produto intermediario ",;
                          "efetivamente utilizado no produto ",;
                          "final na unidade de medida da Ncm."}}) 
  
   aAdd(aHelp,{"EYU_UMPROD",{"Unidade de medida do produto final "}}) 
                          
   aAdd(aHelp,{"EYU_QTDPRO",{"Quantidade do produto final que ",;
                           "contém a quantidade de produto ",;
                           "Intermediário informada."}})   

   aAdd(aHelp,{"EYU_MOEDA",{"Moeda na qual se encontra o ",;
                           "produto Intermediário."}}) 
                                                       
   aAdd(aHelp,{"EYU_VALOR",{"Valor do produto intermediario ",;
                            "na moeda informada."}}) 
   
   aAdd(aHelp,{"EYU_DTNF",{"Data da nota fiscal de Fornecimento ",;
                           "do produto Intermediário."}}) 

   aAdd(aHelp,{"EYU_SEQED3",{"Numero de sequencia do item ",;
                           "Intermediário na tabela de",;
                           "saldos ED3."}}) 



   
   ////////////////////////////////
   //Inicio da Gravação de Campos//
   ////////////////////////////////
   cAlias := ""

   ProcRegua(Len(aSX3))

   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
      If !DbSeek(aSX3[i,3])
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         RecLock("SX3",.T.)
		 For j:=1 To Len(aSX3[i])
            If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil

               FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
            EndIf
         Next j

         nPos := aScan(aHelp,{|e| e[1] == aSX3[i,3]})
         If nPos > 0
            PutHelp("P"+aHelp[nPos][1],aHelp[nPos][2],aHelp[nPos][2],aHelp[nPos][2],.T.)
         EndIf
         
         DbCommit()
         MsUnlock()
         IncProc("Atualizando Dicionario de Dados...") 
      EndIf
   Next i
   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + NL
   EndIf
   aSX3 := {}
   aAdd(aSX3,{ "ED8"        ,;    //Arquivo
                          ,;      //Ordem
               "ED8_SEQSIS" ,;    //Campo
                      ,;          //Tipo 
                          ,;      //Tamanho
                          ,;      //Decimal
                ,;  			  //Titulo
                ,;  			  //Titulo SPA
                ,;  			  //Titulo ENG
                ,;  			  //Descrição
                ,;  		      //Descrição SPA
                ,; 				  //Descrição ENG
                     ,;  		  //Picture
                          ,;      //Valid
                   ,;             //Usado
                          ,;      //Relação
                     ,;           //F3
                        ,;        //Nível
                   ,;             //Reserv
                        ,;        //Check
                          ,;      //Trigger
                         ,;       //Proprietário
                        ,;        //Browse
                        ,;        //Visual
                        ,;        //Context
                         ,;       //Obrigat
                         ,;       //VldUser
                       ,;         //cBox
                          ,;      //cBox SPA 
                          ,;      //cBox ENG
                          ,;      //PictVar
                       ,;         //When 
                         ,;       //IniBrw
                         ,;       //Sxg
                         "1",;    //Folder
                     })           //Pyme 			  
                     
   For i:= 1 To Len(aSX3)
       If DbSeek(aSX3[i,3])
         //If !(aSX3[i,1]$cAlias)
         //   lSX3	:= .T.
         //   cAlias  += aSX3[i,1]+"/"
         //   aAdd(aArqUpd,aSX3[i,1])
         //EndIf
         RecLock("SX3",.F.)
		 For j:=1 To Len(aSX3[i])
            If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil .And. J <> 1 .And. J <> 3

               FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
            EndIf
         Next j

         nPos := aScan(aHelp,{|e| e[1] == aSX3[i,3]})
         If nPos > 0
            PutHelp("P"+aHelp[nPos][1],aHelp[nPos][2],aHelp[nPos][2],aHelp[nPos][2],.T.)
         EndIf
         
         DbCommit()
         MsUnlock()
         IncProc("Atualizando Dicionario de Dados...") //
      EndIf
   Next i
   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + NL
   EndIf
   
   // Atualização dos indices na tabela SIX
   
   aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

   aAdd(aSIX,{"EYU",;           													  //Indice
		"1",;                    													  //Ordem
		"EYU_FILIAL+EYU_PREEMB+EYU_SEQEMB+EYU_TIPO+EYU_CNPJ+EYU_POSIPI+EYU_ATOCON",;  //Chave
		"Processo+Seq.Embarq.+Tipo+CNPJ Fabr.+NCM+Ato Concesso",;             		  //Descrição Port.
		"Processo+Seq.Embarq.+Tipo+CNPJ Fabr.+NCM+Ato Concesso",;			 		  //Descrição Spa.
		"Processo+Seq.Embarq.+Tipo+CNPJ Fabr.+NCM+Ato Concesso",;			 		  //Descrição Eng.
		"S",; 					 													  //Proprietario
		"",;  					 													  //F3
		"",;  					 													  //NickName
		"S"}) 					 													  //ShowPesq

   ProcRegua(Len(aSIX))

   DbSelectArea("SIX")
   SIX->(DbSetOrder(1))	

   For i:= 1 To Len(aSIX)
       If !Empty(aSIX[i,1])
	       If !MsSeek(aSIX[i,1]+aSIX[i,2])
		      RecLock("SIX",.T.)
			  lDelInd := .F.
		   Else
			  RecLock("SIX",.F.)
			  lDelInd := .T. //Se For alteracao precisa apagar o indice do banco
		   EndIf
		
		   If Upper(AllTrim(CHAVE)) != Upper(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			DbCommit()        
			MsUnlock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + NL )
			If lDelInd
			   #IFDEF TOP
			      TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
   			   #ENDIF
			EndIf	
		 EndIf
	 	 IncProc("Atualizando índices...")
	   EndIf
	   If lSix
	      cTexto += "Índices atualizados  : "+cAlias+NL
       EndIf
   Next i
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criação de novo parâmetro no dicionário SX6            
   
   aAdd(aSX6,{	Space(2),; 										//Filial
		"MV_AVG0138",;	    									//Variavel
		"L",;													//Tipo
		"Define se habilita a Manutencao de Dados do Fabric",;  //Descrição
		"Define se habilita a Manutencao de Dados do Fabric",;  //Descrição SPA
		"Define se habilita a Manutencao de Dados do Fabric",;  //Descrição ENG
		"ante para os itens do Embarque de Exportacao.",;       //Complemento Descrição
		"ante para os itens do Embarque de Exportacao.",;		//Complemento Descrição SPA
		"ante para os itens do Embarque de Exportacao.",;		//Complemento Descrição ENG
		"",;                                                    //Complemento 2 Descrição 
		"",;													//Complemento 2 Descrição SPA
		"",;													//Complemento 2 Descrição ENG
		"T",;                                                   //Conteúdo
		"T",;                                                   //Conteúdo SPA
		"T",;                                                   //Conteúdo ENG
		"S",;                                                   //Proprietário
		"N"})                                                   //Pyme

   ProcRegua(Len(aSX6))

   DbSelectArea("SX6")
   SX6->(DbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !DbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
            DbCommit()
        	MsUnlock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+NL
   EndIf
    
   // Atualiza Gatilhos SX7.
   SXB->(DbSetOrder(1))
   SX7->(DbSetOrder(1))
  lOk := .F. 
  If !SXB->(DbSeek("EYUPRD"+"1"))
     RecLock("SXB", .T.)
     SXB->XB_ALIAS   := "EYUPRD"
     SXB->XB_TIPO    := "1" 
     SXB->XB_SEQ     := "01"
     SXB->XB_COLUNA  := "RE"
     SXB->XB_DESCRI  := "Produtos"
     SXB->XB_DESCSPA := "Produtos"
     SXB->XB_DESCENG := "Produtos"
     SXB->XB_CONTEM  := "SB1"
     SXB->(MsUnlock())
     lOk := .T.
  EndIf
  If !SXB->(DbSeek("EYUPRD"+"2"+"01"))
     RecLock("SXB", .T.)
     SXB->XB_ALIAS   := "EYUPRD"
     SXB->XB_TIPO    := "2" 
     SXB->XB_SEQ     := "01"
     SXB->XB_COLUNA  := "01"
     SXB->XB_DESCRI  := ""
     SXB->XB_DESCSPA := ""
     SXB->XB_DESCENG := "" 
     SXB->XB_CONTEM  := "AE109F3PRD()"
     SXB->(MsUnlock())
     lOk := .T.
  EndIf
  If !SXB->(DbSeek("EYUPRD"+"5"+"01"))
     RecLock("SXB", .T.)
     SXB->XB_ALIAS   := "SYD"
     SXB->XB_TIPO    := "5" 
     SXB->XB_SEQ     := "01"
     SXB->XB_COLUNA  := "01"
     SXB->XB_DESCRI  := ""
     SXB->XB_DESCSPA := ""
     SXB->XB_DESCENG := "" 
     SXB->(MsUnlock())
     lOk := .T.
  EndIf
  If lOk
     cTexto += "A Consulta padrao EYUPRD foi gravada com sucesso!"  +NL
  Else
     cTexto += "A Consulta padrao EYUPRD não foi gravada!" +NL
  EndIf                                 
  
  // Atualizando gatilhos da tabela SX7                               
  
  If !SX7->(DbSeek("EYU_FABR  "+"001"))
     RecLock("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FABR"
     SX7->X7_SEQUENC:= "001"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR,"A2_NREDUZ")'
     SX7->X7_CDOMIN:= "EYU_FA_DES"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MsUnlock())
     lOk := .T.
  EndIf   
  If !SX7->(DbSeek("EYU_FABR  "+"002"))
     RecLock("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FABR"
     SX7->X7_SEQUENC:= "002"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR,"A2_CGC")'
     SX7->X7_CDOMIN:= "EYU_CNPJ"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MsUnlock())
     lOk := .T.
  EndIf   

  If !SX7->(DbSeek("EYU_FABR  "+"003"))
     RecLock("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FABR"
     SX7->X7_SEQUENC:= "003"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR,"A2_EST")'
     SX7->X7_CDOMIN:= "EYU_UF"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MsUnlock())
     lOk := .T.
  EndIf 
  If !SX7->(DbSeek("EYU_FA_LOJ"+"001"))
     RecLock("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FA_LOJ"
     SX7->X7_SEQUENC:= "001"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR+M->EYU_FA_LOJ,"A2_NREDUZ")'
     SX7->X7_CDOMIN:= "EYU_FA_DES"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MsUnlock())
     lOk := .T.
  EndIf 
  
  If !SX7->(DbSeek("EYU_FA_LOJ"+"002"))
     RecLock("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FA_LOJ"
     SX7->X7_SEQUENC:= "002"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR+M->EYU_FA_LOJ,"A2_CGC")'
     SX7->X7_CDOMIN:= "EYU_CNPJ"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MsUnlock())
     lOk := .T.
  EndIf 
        
  If !SX7->(DbSeek("EYU_FA_LOJ"+"003"))
     RecLock("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FA_LOJ"
     SX7->X7_SEQUENC:= "003"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR+M->EYU_FA_LOJ,"A2_EST")'
     SX7->X7_CDOMIN:= "EYU_UF"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MsUnlock())
     lOk := .T.
  EndIf 
  
  If !SX7->(DbSeek("EYU_PROD  "+"001"))
     RecLock("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_PROD"
     SX7->X7_SEQUENC:= "001"
     SX7->X7_REGRA:= 'Posicione("SB1",1,xFilial("SB1")+M->EYU_PROD,"B1_DESC")'
     SX7->X7_CDOMIN:= "EYU_VM_DES"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MsUnlock())
     lOk := .T.
  EndIf 

  If !SX7->(DbSeek("EYU_FABR  "+"004"))
     RecLock("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FABR"
     SX7->X7_SEQUENC:= "004"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR,"A2_LOJA")'
     SX7->X7_CDOMIN:= "EYU_FA_LOJ"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MsUnlock())
     lOk := .T.
  EndIf 
  
  If !SX7->(DbSeek("EYU_POSIPI"+"001"))
     RecLock("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_POSIPI"
     SX7->X7_SEQUENC:= "001"
     SX7->X7_REGRA:= 'SYD->YD_DESC_P'
     SX7->X7_CDOMIN:= "EYU_NCMDES"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "S"
     SX7->X7_ALIAS:= "SYD"
     SX7->X7_ORDEM:= 1
     SX7->X7_CHAVE:= 'xFilial("SYD")+M->EYU_POSIPI'
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MsUnlock())
     lOk := .T.
  EndIf 
  If lOk
     cTexto += "Gatilho dos campos EYU_FABR,EYU_FA_LOJ, EYU_PROD, EYU_POSIPI Foram atualizados com sucesso." +NL
  Else
     cTexto += "Gatilho dos campos EYU_FABR,EYU_FA_LOJ, EYU_PROD, EYU_POSIPI NÃO Foram atualizados!" +NL
  EndIf    

End Sequence

Return cTexto   

/*
Funcao      : UI052754()
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do SX3 - Campos
Autor       : Julio de Paula Paz
Data/Hora   : 07/12/2007 - 16:00
Revisao     :
Obs.        :
*/

Static Function UI052754()
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
               "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
               "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
               "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}
      
   // Dados para alterações do dicionário SX3
   aAdd(aSX3,{"SW2",;	            				//Arquivo
              ,;								    //Ordem
			  "W2_OUT_DES",;						//Campo
			  ,;			        				//Tipo
		      15,;	                				//Tamanho
			  2,;				  					//Decimal
			  ,;    				                //Titulo
			  ,;  				                    //Titulo SPA
			  ,;	    				            //Titulo ENG
			  ,;                                    //Descrição
			  ,;                                    //Descrição SPA
			  ,;		                            //Descrição ENG
  			  '@E 999,999,999,999.99',;			    //Picture
  		      ,;  		                            //Valid 
			  ,;				             	    //Usado
			  ,;    					            //Relação
			  ,;						            //F3
			  ,;						            //Nível
			  ,;				             	    //Reserv
			  ,;					            	//Check
			  ,;						            //Trigger
			  ,;						            //Proprietário
			  ,;						            //Browse
			  ,;						            //Visual
			  ,;						            //Context
			  ,;						            //Obrigat
			  ,;						            //VldUser
			  ,; 		                            //cBox
			  ,;						            //cBox SPA
			  ,;						            //cBox ENG
			  ,;						            //PictVar
			  ,;						            //When
			  ,;						            //IniBrw
			  ,;						            //Sxg
			  ,;						            //Folder
			  })						            //Pyme

   aAdd(aSX3,{"SW2",;	            				//Arquivo
              ,;								    //Ordem
			  "W2_FOB_GER",;						//Campo
			  ,;			        				//Tipo
		      15,;	                				//Tamanho
			  2,;				  					//Decimal
			  ,;    				                //Titulo
			  ,;  				                    //Titulo SPA
			  ,;	    				            //Titulo ENG
			  ,;                                    //Descrição
			  ,;                                    //Descrição SPA
			  ,;		                            //Descrição ENG
  			  '@E 999,999,999,999.99',;			    //Picture
  		      ,;  		                            //Valid 
			  ,;				             	    //Usado
			  ,;    					            //Relação
			  ,;						            //F3
			  ,;						            //Nível
			  ,;				             	    //Reserv
			  ,;					            	//Check
			  ,;						            //Trigger
			  ,;						            //Proprietário
			  ,;						            //Browse
			  ,;						            //Visual
			  ,;						            //Context
			  ,;						            //Obrigat
			  ,;						            //VldUser
			  ,; 		                            //cBox
			  ,;						            //cBox SPA
			  ,;						            //cBox ENG
			  ,;						            //PictVar
			  ,;						            //When
			  ,;						            //IniBrw
			  ,;						            //Sxg
			  ,;						            //Folder
			  })						            //Pyme

   ProcRegua(Len(aSX3))
   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If DbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.F.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil .And. j <> 1 .And. j <> 3
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...") 
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf
End Sequence

Return cTexto

*----------------------*
Static Function UI065514
*----------------------*
Local cTexto  := ""
Local nInc    := 0
Local aCampos := {"WB_COMAG","WB_FOBMOE","WB_FOBREAL","WB_PGTANT","WB_RETIDO"}

Begin Sequence                  
   
   
   SWB->(DbGoTop())
   While SWB->(!Eof())
   
      For nInc := 1 To Len(aCampos)
         If SWB->(FieldPos(aCampos[nInc])) > 0
            SWB->(RecLock("SWB",.F.))
		    SWB->&(aCampos[nInc]) := Round(SWB->&(aCampos[nInc]),2)
		    SWB->(MsUnlock())
	   EndIf
      Next

      SWB->(DbSkip())
   EndDo

   SX3->(DbSetOrder(2))
   For nInc := 1 To Len(aCampos)
      If SX3->(DbSeek(aCampos[nInc]))
         If SX3->X3_DECIMAL <> 2
            
            SX3->(RecLock("SX3",.F.))
            SX3->X3_DECIMAL := 2            
            SX3->X3_PICTURE := "@E 9,999,999,999.99"
            SX3->(MsUnlock())
            
            cTexto += "O decimal do campo " + Alltrim(SX3->X3_CAMPO) + " foi atualizado." +NL
            
            If aScan(aArqUpd,SX3->X3_ARQUIVO) == 0
               aAdd(aArqUpd,SX3->X3_ARQUIVO)
            EndIf

         EndIf
      EndIf
   Next

End Sequence

Return cTexto  

*-------------------------*
Static Function UE066166()
*-------------------------*        

Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EEA_CNTLIM"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   //Criação de novo campo na tabela EES
   aAdd(aSX3,{"EEA",;	                //Arquivo
              "26",;			    	//Ordem
			  "EEA_IMPINV",;			//Campo
			  "C",;			            //Tipo
		      1,;			            //Tamanho
			  0,;					    //Decimal
			  "Imp por Inv.",;          //Titulo
			  "Imp por Inv.",;	        //Titulo SPA
			  "Imp por Inv.",;		    //Titulo ENG
			  "Impr. por Invoice",;  	//Descrição
			  "Impr. por Invoice",;     //Descrição SPA
			  "Impr. por Invoice ",;	//Descrição ENG
			  "9",;					    //Picture
			  'Pertence("12")',;	    //Valid
			  cUsado,;					//Usado
			  '"2"',;					//Relação
			  "",;						//F3
			  1,;						//Nível
			  cReserv,;					//Reserv
			  "",;						//Check
			  "",;						//Trigger
			  "S",;						//Proprietário
			  "S",;						//Browse
			  "A",;						//Visual
			  "R",;						//Context
			  "N",;						//Obrigat
			  "",;						//VldUser
			  "1=Sim;2=Nao	",;			//cBox
			  "1=Sim;2=Nao",;			//cBox SPA
			  "1=Sim;2=Nao",;			//cBox ENG
			  "",;						//PictVar
			  "",;						//When
			  "",;						//IniBrw
			  "",;						//Sxg
			  "3",;						//Folder
			  "N"})						//Pyme

   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !DbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf
End Sequence

Return cTexto

*-------------------------*
Static Function UI062591()
*-------------------------*

Local cTexto := ''

SX1->(DbSetOrder(1))

IF !SX1->(DbSeek(IncSpace("EIC010",len(X1_GRUPO),.F.)+"03"))
   RecLock("SX1", .T.)
   SX1->X1_GRUPO   := "EIC010"
   SX1->X1_ORDEM   := "03"
   SX1->X1_PERGUNT := "Considerar dias uteis?"
   SX1->X1_VARIAVL := "MV_CH3"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 1
   SX1->X1_DECIMAL := 0
   SX1->X1_PRESEL  := 1
   SX1->X1_GSC     := "C"
   SX1->X1_VAR01   := "MV_PAR03"
   SX1->X1_DEF01   := "Sim"
   SX1->X1_DEF02   := "Não"
   SX1->(MsUnlock())
   cTexto := 'Pergunte EIC010 foi atualizado com sucesso.'
EndIf

Return cTexto
             

*-------------------------*
Static Function UE042723()
*-------------------------*

Local cTexto := '' 
               
EEA->(DbSetOrder(1))

If EEA->(DbSeek(xFilial("EEA")+IncSpace("A-137",Len(EEA_COD),.F.))) .And. EEA->EEA_FASE # "1"   
   RecLock("EEA", .F.)
   EEA->EEA_FASE := "1"   
   EEA->(MsUnlock())
   cTexto := 'Documento A-137 da exportação foi atualizado com sucesso.'+NL
EndIf   
 
lEEA:=EEA->(DbSeek(xFilial("EEA")+IncSpace("A-138",len(EEA_COD),.F.)))
If !lEEA 
   RecLock("EEA",.T.)
   EEA->EEA_COD   :="A-138"
   EEA->EEA_FASE  :="2"
   EEA->EEA_TIPDOC:="2-Documento"
   EEA->EEA_TITULO:="Documento Pre-Custo"
   EEA->EEA_CLADOC:="6-Outros"
   EEA->EEA_IDIOMA:="PORT. -PORTUGUES" 
   EEA->EEA_ARQUIV:="PC150.RPT"
   EEA->EEA_RDMAKE:="EECPC150()"
   EEA->EEA_CNTLIM:="2"
   EEA->EEA_ATIVO :="1"
   EEA->EEA_DOCAUT:="2" 
   EEA->(MsUnlock())
   cTexto += 'Documento A-138 da exportação foi incluído com sucesso.'+NL 
EndIf


Return cTexto  


*------------------------*
Static Function U068950A()  
*------------------------*
      
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("ED0_FILIAL"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	       EndIf
      Next
   EndIf

   //Criação de novo campo na tabela ED0    
   
   aAdd(aSX3,{"ED0",;	                //Arquivo
              "64",;			    	//Ordem
			  "ED0_SEQED3",;			//Campo
			  "C",;			            //Tipo
		      3,;			            //Tamanho
			  0,;					    //Decimal
			  "Seq ED3",;               //Titulo
			  "Seq ED3",;	            //Titulo SPA
			  "Seq ED3",;		        //Titulo ENG
			  "Ultima Sequencia ED3",;  //Descrição
			  "Ultima Sequencia ED3",;  //Descrição SPA
			  "Ultima Sequencia ED3",;	//Descrição ENG
			  "",;					    //Picture
			  "",;	                    //Valid
			  cUsado,;					//Usado
			  "",;					    //Relação
			  "",;						//F3
			  ,;						//Nível
			  ,;					    //Reserv
			  "",;						//Check
			  "",;						//Trigger
			  "S",;						//Proprietário
			  "N",;						//Browse
			  "A",;						//Visual
			  "R",;						//Context
			  "N",;						//Obrigat
			  "",;						//VldUser
			  "",;			            //cBox
			  "",;			            //cBox SPA
			  "",;		            	//cBox ENG
			  "",;						//PictVar
			  "",;						//When
			  "",;						//IniBrw
			  "",;						//Sxg
			  "",;						//Folder
			  ""})						//Pyme
       
   aAdd(aSX3,{"ED0",;	                //Arquivo
              "65",;			    	//Ordem
			  "ED0_SEQED4",;			//Campo
			  "C",;			            //Tipo
		      3,;			            //Tamanho
			  0,;					    //Decimal
			  "Seq ED4",;               //Titulo
			  "Seq ED4",;	            //Titulo SPA
			  "Seq ED4",;		        //Titulo ENG
			  "Ultima Sequencia ED4",;  //Descrição
			  "Ultima Sequencia ED4",;  //Descrição SPA
			  "Ultima Sequencia ED4",;	//Descrição ENG
			  "",;					    //Picture
			  "",;	                    //Valid
			  cUsado,;					//Usado
			  "",;					    //Relação
			  "",;						//F3
			  ,;						//Nível
			  ,;				    	//Reserv
			  "",;						//Check
			  "",;						//Trigger
			  "S",;						//Proprietário
			  "N",;						//Browse
			  "A",;						//Visual
			  "R",;						//Context
			  "N",;						//Obrigat
			  "",;						//VldUser
			  "",;			            //cBox
			  "",;			            //cBox SPA
			  "",;			            //cBox ENG
			  "",;						//PictVar
			  "",;						//When
			  "",;						//IniBrw
			  "",;						//Sxg
			  "",;						//Folder
			  ""})						//Pyme			  
			  		  
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !DbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf
End Sequence   

Return cTexto
                    

*------------------------*
Static Function U068950B()  
*------------------------*
      
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("ED0_PD"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   //Criação de novo campo na tabela ED0
		
   aAdd(aSX3,{"ED0",;	                  //Arquivo
              "66",;			      	  //Ordem
			  "ED0_STATUS",;		 	  //Campo
			  "C",;			              //Tipo
		      1,;			              //Tamanho
			  0,;					      //Decimal
			  "Situacao",;                //Titulo
			  "Situacao",;	              //Titulo SPA
			  "Situacao",;		          //Titulo ENG
			  "Sit. Pedido de DrawBack",; //Descrição
			  "Sit. Pedido de DrawBack",; //Descrição SPA
			  "Sit. Pedido de DrawBack",; //Descrição ENG
			  "@!",;					  //Picture
			  'Pertence("0123456")',;     //Valid
			  cUsado,;					  //Usado
			  '"0"',;					  //Relação
			  "",;					      //F3
			  ,;						  //Nível
			  ,;					      //Reserv
			  "",;						  //Check
			  "",;						  //Trigger
			  "S",;						  //Proprietário
			  "S",;						  //Browse
			  "A",;						  //Visual
			  "R",;						  //Context
			  "S",;						  //Obrigat
			  "",;						  //VldUser
			  "0=Em Confeccao;1=Digitando no Siscomex;2=Digitado no Siscomex Web;3=Em Analise;4=Indeferido;5=Deferido Com Alteracoes;6=Deferido",; //cBox
			  "0=Em Confeccao;1=Digitando no Siscomex;2=Digitado no Siscomex Web;3=Em Analise;4=Indeferido;5=Deferido Com Alteracoes;6=Deferido",; //cBox SPA
			  "0=Em Confeccao;1=Digitando no Siscomex;2=Digitado no Siscomex Web;3=Em Analise;4=Indeferido;5=Deferido Com Alteracoes;6=Deferido",; //cBox ENG
			  "",;						  //PictVar
			  'M->(ED0_MODAL<>"1".OR. ED0_ELETRO=="2")',; //When
			  "",;						  //IniBrw
			  "",;						  //Sxg
			  "",;						  //Folder
			   ""})						  //Pyme

aAdd(aSX3,{"ED0",;	                        //Arquivo
              "67",;			    	    //Ordem
			  "ED0_PTOTAL",;			    //Campo
			  "N",;			                //Tipo
		      5,;			                //Tamanho
			  2,;					        //Decimal
			  "Sub Residuo",;               //Titulo
			  "Sub Residuo",;	            //Titulo SPA
			  "Sub Residuo",;		        //Titulo ENG
			  "Percentual de Sub Residuo",; //Descrição
			  "Percentual de Sub Residuo",; //Descrição SPA
			  "Percentual de Sub Residuo",;	//Descrição ENG
			  "",;					        //Picture
			  "",;           	            //Valid
			  cUsado,;					    //Usado
			  "AC401CALCPER()",;			//Relação
			  "",;						    //F3
			  ,;						    //Nível
			  ,;					        //Reserv
			  "",;						    //Check
			  "",;						    //Trigger
			  "S",;						    //Proprietário
			  "N",;						    //Browse
			  "V",;						    //Visual
			  "V",;						    //Context
			  "N",;						    //Obrigat
			  "",;						    //VldUser
			  "",;		                	//cBox
			  "",;		                	//cBox SPA
			  "",;		                	//cBox ENG
			  "",;					     	//PictVar
			  "",;					    	//When
			  "",;						    //IniBrw
			  "",;					    	//Sxg
			  "",;					    	//Folder
			  ""})					    	//Pyme	
			  
			  		  
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !DbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   
End Sequence   

Return cTexto
 
*-----------------------------------*
Static Function U068950C()
*-----------------------------------*

Local aSX6           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX6	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criação de novo parâmetro no dicionário SX6
   
   aAdd(aSX6,{	Space(2),; 			                      //Filial
		"MV_EDC0005",;	                                  //Variável
		"L",;				                              //Tipo
		"Indica se o envio ao Siscomex Web esta ativo",;  //Descrição
		"",;                                              //Descrição SPA
		"",;											  //Descrição ENG
		"",;											  //Complemento Descrição 
		"",;											  //Complemento Descrição SPA
		"",;											  //Complemento Descrição ENG
		"",;											  //Complemento 2 Descrição 
		"",;											  //Complemento 2 Descrição SPA
		"",;											  //Complemento 2 Descrição ENG
		"F",;                                             //Conteúdo 
		"F",;                                             //Conteúdo SPA
		"F",;                                             //Conteúdo ENG
		"S",;                                             //Proprietário
		"N"})                                             //Pyme
		                                                          
	aAdd(aSX6,{	Space(2),; 			                      //Filial
		"MV_EDC0006",;	                                  //Variável
		"C",;				                              //Tipo
		"Define diretorio usado para o EasyWebWriter do",;//Descrição
		"",;                                              //Descrição SPA
		"",;											  //Descrição ENG
		"modulo Siscomex Web",;							  //Complemento Descrição 
		"",;											  //Complemento Descrição SPA
		"",;											  //Complemento Descrição ENG
		"",;											  //Complemento 2 Descrição 
		"",;											  //Complemento 2 Descrição SPA
		"",;											  //Complemento 2 Descrição ENG
		"",;                                              //Conteúdo 
		"",;                                              //Conteúdo SPA
		"",;                                              //Conteúdo ENG
		"S",;                                             //Proprietário
		"N"})                                             //Pyme	

   ProcRegua(Len(aSX6))

   DbSelectArea("SX6")
   SX6->(DbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !DbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
            DbCommit()
        	MsUnlock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+NL
   EndIf

End Sequence

Return cTexto 
          

*-------------------------*
Static Function UI070753()
*-------------------------*
Local cTexto         := ''

DbSelectArea("SX6") 
If !SX6->(DbSeek(xFilial()+"MV_G901DIN"))
	RecLock("SX6",.T.)
	SX6->X6_FIL     := xFilial()
	SX6->X6_VAR     := "MV_G901DIN"
	SX6->X6_TIPO    := "L"
	SX6->X6_DESCRIC := "Indica se deve gravar a despesa 901 na DI de nacio"
	SX6->X6_DESC1   := "nalizacao."
	SX6->X6_DSCSPA  := "Indica se deve gravar a despesa 901 na DI de nacio"
	SX6->X6_DSCENG  := "Indica se deve gravar a despesa 901 na DIN"
	SX6->X6_CONTEUD := ".T."
	SX6->X6_CONTSPA := ".T."
	SX6->X6_CONTENG := ".T."
	SX6->X6_PROPRI  := "S"
	SX6->X6_PYME    := "N"
	cTexto := "Parâmetro MV_G901DIN adicionado com sucesso." +NL
Else
	cTexto := "Parâmetro MV_G901DIN já existe neste ambiente." +NL
EndIf

Return cTexto

*----------------------*
Static Function UE069670
*----------------------*
Local cAlias         := ""
Local cTexto         := ""

Local aSX7Estrut     := {}
Local aSX7           := {}

Local lSX7           := .F.

Local i              := 0
Local j              := 0

Begin Sequence

   //Gatilhos
   aSX7Estrut:= { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE",;
        	      "X7_CONDIC", "X7_PROPRI"  }


   aAdd(aSX7,{"YE_MOEDA",;                                  //X7_CAMPO
              "002"     ,;                                  //X7_SEQUENC
              "STR(SYF->YF_MOEFAT,AVSX3('YE_MOE_FIN',3))",; //X7_REGRA
              "YE_MOE_FIN",;                                //X7_CDOMIN
              "P",;                                         //X7_TIPO
              "S",;                                         //X7_SEEK
              "SYF",;                                       //X7_ALIAS
              1,;                                           //X7_ORDEM
              "xFilial('SYF')+M->YE_MOEDA",;                //X7_CHAVE
              "",;                                          //X7_CONDIC
              "S"})                                         //X7_PROPRI
   
   //////////////////////////////////
   //Inicio da Gravação de Gatilhos//
   //////////////////////////////////
   cAlias := ""

   ProcRegua(Len(aSX7))

   DbSelectArea("SX7")
   SX7->(DbSetOrder(1))

   For i:= 1 To Len(aSX7)
      If !DbSeek(IncSpace(aSX7[i,1],10,.F.)+aSX7[i,2])
         If !(aSX7[i,1]$cAlias)
            lSX7	:= .T.
            cAlias  += aSX7[i,1]+"/"
         EndIf
         RecLock("SX7",.T.)
		 For j:=1 To Len(aSX7[i])
            If FieldPos(aSX7Estrut[j])>0 .And. aSX7[i,j] != Nil
               FieldPut(FieldPos(aSX7Estrut[j]),aSX7[i,j])
            EndIf
         Next j
         DbCommit()
         MsUnlock()
         IncProc("Atualizando Dicionario de Dados...")
      EndIf
   Next i

   If lSX7
      cTexto += "Foram incluídos gatilhos para os campos: " + cAlias + NL
   EndIf

End Sequence

Return cTexto   

*------------------------*
Static Function UD056820()
*------------------------*

Local cTexto := ''

SX6->(DbSetOrder(1))

IF !SX6->( DbSeek(xFilial()+"MV_EDC0003") )
   RecLock("SX6",.T.)
   SX6->X6_FIL     := "  "
   SX6->X6_VAR     := "MV_EDC0003"
   SX6->X6_TIPO    := "L"
   SX6->X6_DESCRIC := "Define se e permitido Apropriar Ato Concessorio a "
   SX6->X6_DSCSPA  := "Define se e permitido Apropriar Ato Concessorio a "
   SX6->X6_DSCENG  := "Define se e permitido Apropriar Ato Concessorio a "
   SX6->X6_DESC1   := "Produto de Exportacao quando o Saldo do Ato For me"
   SX6->X6_DSCSPA1 := "Produto de Exportacao quando o Saldo do Ato For me"
   SX6->X6_DSCENG1 := "Produto de Exportacao quando o Saldo do Ato For me"
   SX6->X6_DESC2   := "nor do que a Quantidade do Produto."
   SX6->X6_DSCSPA2 := "nor do que a Quantidade do Produto."
   SX6->X6_DSCENG2 := "nor do que a Quantidade do Produto."
   SX6->X6_CONTEUD := "T"
   SX6->X6_CONTSPA := "T"
   SX6->X6_CONTENG := "T"
   SX6->X6_PROPRI  := "S"
   SX6->X6_PYME    := "N"
   cTexto += "Parâmetro MV_EDC0003 adicionado." +NL
Else
   cTexto += "Parâmetro MV_EDC0003 já existe neste ambiente." +NL
EndIf

Return cTexto       

*------------------------*
Static Function UE045495() 
*------------------------*     

Local cTexto := ''

SX6->(DbSetOrder(1))

IF !SX6->(DbSeek(xFilial()+"MV_AVG0136"))
   RecLock("SX6",.T.)
   SX6->X6_FIL     := "  "
   SX6->X6_VAR     := "MV_AVG0136"
   SX6->X6_TIPO    := "L"
   SX6->X6_DESCRIC := "Desabilita/Habilita mensagem(opcao) para eliminar"
   SX6->X6_DSCSPA  := "Desabilita/Habilita mensagem(opcao) para eliminar"
   SX6->X6_DSCENG  := "Desabilita/Habilita mensagem(opcao) para eliminar"
   SX6->X6_DESC1   := "saldo de pedidos embarcados parcialmente."
   SX6->X6_DSCSPA1 := "saldo de pedidos embarcados parcialmente."
   SX6->X6_DSCENG1 := "saldo de pedidos embarcados parcialmente."
   SX6->X6_CONTEUD := "F"
   SX6->X6_CONTSPA := "F"
   SX6->X6_CONTENG := "F"
   SX6->X6_PROPRI  := "S"
   SX6->X6_PYME    := "N"
   cTexto += "MV_AVG0136 adicionado." +NL
EndIf

cTexto := IF(!Empty(cTexto), cTexto, 'Este update já foi executado neste ambiente.') +NL

Return cTexto     

*------------------------*
Static Function UE054732()
*------------------------*       

Local cTexto         := ''

DbSelectArea("SX3") 
SX3->(DbSetOrder(2))

//Inicia atualização do SX3

If SX3->(DbSeek("EE7_CODBOL")) //Cod. Bolsa
   RecLock("SX3", .F.)
   SX3->X3_VALID := 'NaoVazio() .And. ExistCpo("SX5","YP"+M->EE7_CODBOL)'
   SX3->X3_F3    := 'YP'
   SX3->(MsUnlock())
   cTexto += "O campo EE7_CODBOL foi atualizado." +NL
Else
   cTexto += "O campo EE7_CODBOL não encontrado" +NL
EndIf	
     
If SX3->(DbSeek("EE7_DSCBOL")) //Desc. Bolsa
   RecLock("SX3", .F.)
   SX3->X3_RELACAO := 'POSICIONE("SX5",1,XFILIAL("SX5")+"YP"+M->EE7_CODBOL,"X5_DESCRI")'
   SX3->(MsUnlock())
   cTexto += "O campo EE7_DSCBOL foi atualizado." +NL
Else
   cTexto += "O campo EE7_DSCBOL não encontrado" +NL
EndIf	                     

If SX3->(DbSeek("EY4_CODBOL")) // Cod. Bolsa
   RecLock("SX3", .F.)
   SX3->X3_VALID := 'ExistCpo("SX5","YP"+ M->EY4_CODBOL) .or. Vazio()' 
   SX3->X3_F3    := 'YP'
   SX3->(MsUnlock())
   cTexto += "O campo EY4_CODBOL foi atualizado." +NL
Else
   cTexto += "O campo EY4_CODBOL não encontrado" +NL
EndIf	
            
If SX3->(DbSeek("EY4_DSCBOL")) //Desc. Bolsa
   RecLock("SX3", .F.)
   SX3->X3_RELACAO := 'IF(INCLUI," ",(TABELA("YP",EY4->EY4_CODBOL)))'
   SX3->(MsUnlock())
   cTexto += "O campo EY4_DSCBOL foi atualizado." +NL
Else
   cTexto += "O campo EY4_DSCBOL não encontrado" +NL
EndIf  

If SX3->(DbSeek("EX7_DSCBOL")) //Desc. Bolsa
   RecLock("SX3", .F.)
   SX3->X3_RELACAO := 'Tabela("YP",M->EX7_CODBOL)' 
   SX3->X3_INIBRW  := 'Tabela("YP",EX7->EX7_CODBOL)'
   SX3->(MsUnlock())
   cTexto += "O campo EX7_DSCBOL foi atualizado." +NL
Else
   cTexto += "O campo EX7_DSCBOL não encontrado" +NL
EndIf  

If SX3->(DbSeek("EY8_CODMOT")) // Cod. Motivo
   RecLock("SX3", .F.)
   SX3->X3_F3    := 'YO'
   SX3->(MsUnlock())
   cTexto += "O campo EY8_CODMOT foi atualizado." +NL
Else
   cTexto += "O campo EY8_CODMOT não encontrado" +NL
EndIf	
            
If SX3->(DbSeek("EY8_DSCMOT")) //Desc. Motivo
   RecLock("SX3", .F.)
   SX3->X3_RELACAO := 'If(!Empty(M->EY8_CODMOT), Tabela("YO",M->EY8_CODMOT),"")'
   SX3->(MsUnlock())
   cTexto += "O campo EY8_DSCMOT foi atualizado." +NL
Else
   cTexto += "O campo EY8_DSCMOT não encontrado" +NL
EndIf  

//Inicia atualização do SX7       

DbSelectArea("SX7") 
SX7->(DbSetOrder(1))
If SX7->(DbSeek("EE7_CODBOL"+"001")) //Desc. Bolsa
   RecLock("SX7", .F.)
   SX7->X7_CHAVE := 'xFilial("SX5")+"YP"+M->EE7_CODBOL' 
   SX7->(MsUnlock())
   cTexto += "O gatilho do campo EE7_CODBOL foi atualizado." +NL
Else
   cTexto += "O gatilho do campo EE7_CODBOL não encontrado" +NL
EndIf  

If SX7->(DbSeek("EY4_CODBOL"+"001")) //Desc. Bolsa
   RecLock("SX7", .F.)
   SX7->X7_REGRA := 'IF(!Empty(M->EY4_CODBOL), Tabela("YP" ,M->EY4_CODBOL),"")' 
   SX7->(MsUnlock())
   cTexto += "O gatilho do campo EY4_CODBOL foi atualizado." +NL
Else
   cTexto += "O gatilho do campo EY4_CODBOL não encontrado" +NL
EndIf  
                                                   
If SX7->(DbSeek("EX7_CODBOL"+"001")) //Desc. Bolsa
   RecLock("SX7", .F.)
   SX7->X7_CHAVE := 'xFilial("SX5")+"YP"+EX7_CODBOL' 
   SX7->(MsUnlock())
   cTexto += "O gatilho do campo EX7_CODBOL foi atualizado." +NL
Else
   cTexto += "O gatilho do campo EX7_CODBOL não encontrado" +NL
EndIf 

Return cTexto             

*------------------------*
Static Function UE055436() 
*------------------------*   

Local cTexto := ''

SX6->(DbSetOrder(1))

IF !SX6->(DbSeek(xFilial()+"MV_DESPFor"))
   RecLock("SX6",.T.)
   SX6->X6_FIL     := "  "
   SX6->X6_VAR     := "MV_DESPFor"
   SX6->X6_TIPO    := "L"
   SX6->X6_DESCRIC := "Desabilita/Habilita envio de email para o Fornec" 
   SX6->X6_DSCSPA  := "Desabilita/Habilita envio de email para o Fornec"
   SX6->X6_DSCENG  := "Desabilita/Habilita envio de email para o Fornec"
   SX6->X6_DESC1   := "despesas"    
   SX6->X6_DSCSPA1 := "despesas" 
   SX6->X6_DSCENG1 := "despesas"       
   SX6->X6_CONTEUD := "F"
   SX6->X6_CONTSPA := "F"
   SX6->X6_CONTENG := "F"
   SX6->X6_PROPRI  := "S"
   SX6->X6_PYME    := "N"
   cTexto += "MV_DESPFOR adicionado." + NL
EndIf

cTexto := IF(!Empty(cTexto), cTexto, 'Parâmetro MV_DESPFor já está atualizado neste ambiente') +NL

Return cTexto  

*------------------------*
Static Function UE057933()
*------------------------*             

Local cTexto         := ''

Begin Sequence

   DbSelectArea("SX6") 
   SX6->(DbSetOrder(1))     
   IF !SX6->(DbSeek(xFilial()+"MV_AVG0134"))
      RecLock("SX6",.T.)
      SX6->X6_FIL     := "  "
      SX6->X6_VAR     := "MV_AVG0134"
      SX6->X6_TIPO    := "C"
      SX6->X6_DESCRIC := "Numeracao dos titulos gerados no SIGAFIN pelo "
      SX6->X6_DESC1   := "SIGAEEC"
      SX6->X6_CONTEUD := "0"
      SX6->X6_CONTSPA := "0"
      SX6->X6_CONTENG := "0"
      SX6->X6_PROPRI  := "S"
      SX6->X6_PYME    := "N"
      cTexto += "O parâmetro MV_AVG0134 foi adicionado." + NL
   Else
      cTexto += "O parâmetro MV_AVG0134 já existe na base" + NL 
EndIf

End Sequence

Return cTexto        

*------------------------*
Static Function UF041530()
*------------------------*     

Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

	aAdd(aSIX,{"SWB",;           //Indice
		"6",;                    //Ordem
		"WB_FILIAL+WB_CA_NUM",;  //Chave
		"Contrato",;             //Descicao Port.
		"Contrato",;			 //Descicao Spa.
		"Contrato",;			 //Descicao Eng.
		"S",; 					 //Proprietario
		"",;  					 //F3
		"",;  					 //NickName
		"S"}) 					 //ShowPesq

ProcRegua(Len(aSIX))

DbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		EndIf
		
		If Upper(AllTrim(CHAVE)) != Upper(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
		    For j:=1 To Len(aSIX[i])
            If FieldPos(aEstrut[j])>0 .And. aSIX[i,j] != Nil
               FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
            EndIf
            Next j
			DbCommit()        
			MsUnlock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + NL)
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Índices atualizados  : " +cAlias+NL   
Else
    cTexto += "A tabela SWB já foi atualizada neste ambiente " +NL	
EndIf

Return cTexto    

*------------------------*
Static Function UF052184()
*------------------------*       

Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 

Begin Sequence                  

   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   SX3->( DbSetOrder(1) )
   If SX3->( AvSeekLast("EF2") )
      nOrdem := Val(SX3->X3_ORDEM)
   Else
      nOrdem := 0
   EndIf
   // Pega o X3_RESERV e X3_USADO de um campo Não Usado
   SX3->( DbSetOrder(2) )
   If SX3->( DbSeek("EF2_FILIAL") )
      cUsado  := SX3->X3_USADO
      cReserv := SX3->X3_RESERV
   EndIf

                //        uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso 
   cReserv :=   Reservado(cReserv,  .F. ,   .T.  ,   .T.  ,  .T.  ,  .T.  ,   .T.   ,   .T.  ,  .T.  )  // Desativa tudo

   aAdd(aSX3,{"EF2"                        ,;  //Arquivo
              StrZero(++nOrdem,2)          ,;  //Ordem
			  "EF2_SEQPER"                 ,;  //Campo
			  "C"                          ,;  //Tipo
		       2                           ,;  //Tamanho
			   0                           ,;  //Decimal
			  "Seq. Periodo"               ,;  //Titulo
              "Seq. Periodo"               ,;  //Titulo SPA
              "Seq. Periodo"               ,;  //Titulo ENG
			  "Sequencia do Periodo  "     ,;  //Descrição
			  "Sequencia do Periodo  "     ,;  //Descrição SPA
			  "Sequencia do Periodo  "     ,;  //Descrição ENG
  			  "99"                         ,;  //Picture
  		      ""                           ,;  //Valid
			  cUsado                       ,;  //Usado
			  ""                           ,;  //Relação
			  ""                           ,;  //F3
			  1                            ,;  //Nível
			  cReserv                      ,;  //Reserv
			  ""                           ,;  //Check
			  ""                           ,;  //Trigger
			  ""                           ,;  //Proprietário
			  "N"                          ,;  //Browse
			  "V"                          ,;  //Visual
			  "R"                          ,;  //Context
			  ""                           ,;  //Obrigat
			  ""                           ,;  //VldUser
			  ""                           ,;  //cBox
			  ""                           ,;  //cBox SPA
			  ""                           ,;  //cBox ENG
			  ""                           ,;  //PictVar
			  ""                           ,;  //When
			  ""                           ,;  //IniBrw
			  ""                           ,;  //Sxg
			  ""                           ,;  //Folder
			  "N"                           ;  //Pyme
			  } )
                    
   SX3->( DbSetOrder(1) )
   If SX3->( AvSeekLast("EF3") )
      nOrdem := Val(SX3->X3_ORDEM)
   Else
      nOrdem := 0
   EndIf

   aAdd(aSX3,{"EF3"                        ,;  //Arquivo
              StrZero(++nOrdem,2)          ,;  //Ordem
			  "EF3_SEQPER"                 ,;  //Campo
			  "C"                          ,;  //Tipo
		       2                           ,;  //Tamanho
			   0                           ,;  //Decimal
			  "Seq. Periodo"               ,;  //Titulo
              "Seq. Periodo"               ,;  //Titulo SPA
              "Seq. Periodo"               ,;  //Titulo ENG
			  "Sequencia do Periodo  "     ,;  //Descrição
			  "Sequencia do Periodo  "     ,;  //Descrição SPA
			  "Sequencia do Periodo  "     ,;  //Descrição ENG
  			  "99"                         ,;  //Picture
  		      ""                           ,;  //Valid
			  cUsado                       ,;  //Usado
			  ""                           ,;  //Relação
			  ""                           ,;  //F3
			  1                            ,;  //Nível
			  cReserv                      ,;  //Reserv
			  ""                           ,;  //Check
			  ""                           ,;  //Trigger
			  ""                           ,;  //Proprietário
			  "N"                          ,;  //Browse
			  "V"                          ,;  //Visual
			  "R"                          ,;  //Context
			  ""                           ,;  //Obrigat
			  ""                           ,;  //VldUser
			  ""                           ,;  //cBox
			  ""                           ,;  //cBox SPA
			  ""                           ,;  //cBox ENG
			  ""                           ,;  //PictVar
			  ""                           ,;  //When
			  ""                           ,;  //IniBrw
			  ""                           ,;  //Sxg
			  ""                           ,;  //Folder
			  "N"                           ;  //Pyme
			  } )

   SX3->( DbSetOrder(2) )

   ProcRegua(Len(aSX3))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !SX3->( DbSeek(aSX3[i,3]) )
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...")
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + NL
   EndIf       
   
   //RMD - 13/06/08 - Deve ser executado após criar o campo na base
   //uInipadEF3() //Executa Inicializador Padrão
   
End Sequence

Return cTexto              

*--------------------------*
Static Function uInipadEF3()
*--------------------------*  

EF2->( DBSetOrder(1) )
   EF3->( DBSetOrder(1) )
   EF2->( DBGoTop() )

   bComp  := { || EF2->( EF2->EF2_FILIAL+EF2_TPMODU+EF2_CONTRA+EF2_BAN_FI+EF2_PRACA+EF2_SEQCNT ) == cChave }

   bCompEF3 := { || EF3->( EF3_FILIAL+EF3_TPMODU+EF3_CONTRA+EF3_BAN_FI+EF3_PRACA+EF3_SEQCNT ) == &uChave }

   uChave := "EF2->( EF2->EF2_FILIAL+EF2->EF2_TPMODU+EF2->EF2_CONTRA+EF2->EF2_BAN_FI+EF2->EF2_PRACA+EF2->EF2_SEQCNT )"
   cChave := &uChave

   nOrdem := 0

   Begin TransAction

      Do While EF2->( !EoF() )
         If EF2->( Empty(EF2_FILORI+EF2_INVOIC+EF2_PARC) )
            If Empty(EF2->EF2_SEQPER)
               If Eval(bComp)
                  nOrdem++
               Else
                  nOrdem := 1
               EndIf             
               RecLock("EF2",.F.)
               EF2->EF2_SEQPER := StrZero(nOrdem,2)
               EF2->( MSUnLock() )
               EF3->( DBSeek(&(uChave)+"64"+EF2->EF2_TIPJUR+Space(Len(EF3_PARC+EF3_INVOIC))) )
               Do While  EF3->( !EoF()  .And.  Eval(bCompEF3)  .And.  Left(EF3_CODEVE,2) == "64"  .And.  Right(EF3_CODEVE,1) == EF2->EF2_TIPJUR  .And.  Empty(EF3_PARC+EF3_INVOIC) )
                  If EF3->EF3_DT_EVE == EF2_DT_FIM
                     RecLock("EF3",.F.)
                     EF3->EF3_SEQPER := EF2->EF2_SEQPER
                     EF3->( MSUnLock() )
                  EndIf
                  EF3->( DBSkip() )
               EndDo
            Else
               nOrdem := Val(EF2->EF2_SEQPER)
            EndIf
         EndIf
         cChave := &uChave
         EF2->( DBSkip() )
      EndDo
   
   End TransAction

Return NIL
*------------------------*
Static Function UI048925()
*------------------------*         

Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 

Begin Sequence                  

   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   SX3->( DbSetOrder(1) )
   If SX3->( AvSeekLast("SWN") )
      nOrdem := Val(SX3->X3_ORDEM)
   Else
      nOrdem := 0
   EndIf
   // Pega o X3_RESERV e X3_USADO de um campo Usado
   SX3->( DbSetOrder(2) )
   If SX3->( DbSeek("WN_HAWB") )
      cUsado  := SX3->X3_USADO
      cReserv := SX3->X3_RESERV
   EndIf

                //        uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso 
   cReserv :=   Reservado(cReserv,  .F. ,   .T.  ,   .T.  ,  .T.  ,  .T.  ,   .T.   ,   .T.  ,  .T.  )  // Desativa tudo
   cReserv :=   Reservado(cReserv,  .T. ,        ,        ,  .T.  ,  .T.  ,   .T.   ,        ,  .T.  )  // Ativa necessários

   aAdd(aSX3,{"SWN"                        ,;  //Arquivo
              StrZero(++nOrdem,2)          ,;  //Ordem
			  "WN_VICMDIF"                 ,;  //Campo
			  "N"                          ,;  //Tipo
		       12                          ,;  //Tamanho
			   2                           ,;  //Decimal
			  "ICMS Difer."                ,;  //Titulo
			  "ICMS Difer."                ,;  //Titulo SPA
			  "ICMS Difer."                ,;  //Titulo ENG
			  "Valor do ICMS diferido"     ,;  //Descrição
			  "Valor do ICMS diferido"     ,;  //Descrição SPA
			  "Valor do ICMS diferido"     ,;  //Descrição ENG
  			  "@E 999,999,999.99"          ,;  //Picture
  		      ""                           ,;  //Valid
			  cUsado                       ,;  //Usado
			  ""                           ,;  //Relação
			  ""                           ,;  //F3
			  1                            ,;  //Nível
			  cReserv                      ,;  //Reserv
			  ""                           ,;  //Check
			  ""                           ,;  //Trigger
			  ""                           ,;  //Proprietário
			  "S"                          ,;  //Browse
			  "A"                          ,;  //Visual
			  "R"                          ,;  //Context
			  ""                           ,;  //Obrigat
			  ""                           ,;  //VldUser
			  ""                           ,;  //cBox
			  ""                           ,;  //cBox SPA
			  ""                           ,;  //cBox ENG
			  ""                           ,;  //PictVar
			  ""                           ,;  //When
			  ""                           ,;  //IniBrw
			  ""                           ,;  //Sxg
			  ""                           ,;  //Folder
			  "N"                           ;  //Pyme
			  } )
                    
   aAdd(aSX3,{"SWN"                        ,;  //Arquivo
              StrZero(++nOrdem,2)          ,;  //Ordem
			  "WN_VICM_CP"                 ,;  //Campo
			  "N"                          ,;  //Tipo
		       12                          ,;  //Tamanho
			   2                           ,;  //Decimal
			  "ICMS Cr.Pres"               ,;  //Titulo
			  "ICMS Cr.Pres"               ,;  //Titulo SPA
			  "ICMS Cr.Pres"               ,;  //Titulo ENG
			  "Valor Cred Presumido ICMS"  ,;  //Descrição
			  "Valor Cred Presumido ICMS"  ,;  //Descrição SPA
			  "Valor Cred Presumido ICMS"  ,;  //Descrição ENG
  			  "@E 999,999,999.99"          ,;  //Picture
  		      ""                           ,;  //Valid
			  cUsado                       ,;  //Usado
			  ""                           ,;  //Relação
			  ""                           ,;  //F3
			  1                            ,;  //Nível
			  cReserv                      ,;  //Reserv
			  ""                           ,;  //Check
			  ""                           ,;  //Trigger
			  ""                           ,;  //Proprietário
			  "S"                          ,;  //Browse
			  "A"                          ,;  //Visual
			  "R"                          ,;  //Context
			  ""                           ,;  //Obrigat
			  ""                           ,;  //VldUser
			  ""                           ,;  //cBox
			  ""                           ,;  //cBox SPA
			  ""                           ,;  //cBox ENG
			  ""                           ,;  //PictVar
			  ""                           ,;  //When
			  ""                           ,;  //IniBrw
			  ""                           ,;  //Sxg
			  ""                           ,;  //Folder
			  "N"                           ;  //Pyme
			  } )

   aAdd(aSX3,{"SWN"                        ,;  //Arquivo
              StrZero(++nOrdem,2)          ,;  //Ordem
			  "WN_VICM_PD"                 ,;  //Campo
			  "N"                          ,;  //Tipo
		       12                          ,;  //Tamanho
			   2                           ,;  //Decimal
			  "ICMS Pg. Des"               ,;  //Titulo
			  "ICMS Pg. Des"               ,;  //Titulo SPA
			  "ICMS Pg. Des"               ,;  //Titulo ENG
			  "Valor ICMS pago no Desemb"  ,;  //Descrição
			  "Valor ICMS pago no Desemb"  ,;  //Descrição SPA
			  "Valor ICMS pago no Desemb"  ,;  //Descrição ENG
  			  "@E 999,999,999.99"          ,;  //Picture
  		      ""                           ,;  //Valid
			  cUsado                       ,;  //Usado
			  ""                           ,;  //Relação
			  ""                           ,;  //F3
			  1                            ,;  //Nível
			  cReserv                      ,;  //Reserv
			  ""                           ,;  //Check
			  ""                           ,;  //Trigger
			  ""                           ,;  //Proprietário
			  "S"                          ,;  //Browse
			  "A"                          ,;  //Visual
			  "R"                          ,;  //Context
			  ""                           ,;  //Obrigat
			  ""                           ,;  //VldUser
			  ""                           ,;  //cBox
			  ""                           ,;  //cBox SPA
			  ""                           ,;  //cBox ENG
			  ""                           ,;  //PictVar
			  ""                           ,;  //When
			  ""                           ,;  //IniBrw
			  ""                           ,;  //Sxg
			  ""                           ,;  //Folder
			  "N"                           ;  //Pyme
			  } )

                //        uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso 
   cReserv :=   Reservado(cReserv,  .F. ,   .T.  ,   .T.  ,  .T.  ,  .T.  ,   .T.   ,   .T.  ,  .T.  )  // Desativa tudo
   cReserv :=   Reservado(cReserv,  .T. ,        ,        ,       ,       ,   .T.   ,   .T.  ,       )  // Ativa necessários

   SX3->( DbSetOrder(1) )
   If SX3->( AvSeekLast("SWZ") )
      nOrdem := Val(SX3->X3_ORDEM)
   Else
      nOrdem := 0
   EndIf

   aAdd(aSX3,{"SWZ"                              ,;  //Arquivo
              StrZero(++nOrdem,2)                ,;  //Ordem
			  "WZ_ICMSUSP"                       ,;  //Campo
			  "C"                                ,;  //Tipo
		       1                                 ,;  //Tamanho
			   0                                 ,;  //Decimal
			  "ICMS Susp.?"                      ,;  //Titulo
			  "ICMS Susp.?"                      ,;  //Titulo SPA
			  "ICMS Susp.?"                      ,;  //Titulo ENG
			  "ICMS Suspenso?"                   ,;  //Descrição
			  "ICMS Suspenso?"                   ,;  //Descrição SPA
			  "ICMS Suspenso?"                   ,;  //Descrição ENG
  			  ""                                 ,;  //Picture
  		      "NaoVazio() .And. Pertence('12')"  ,;  //Valid
			  cUsado                             ,;  //Usado
			  "'2'"                              ,;  //Relação
			  ""                                 ,;  //F3
			  1                                  ,;  //Nível
			  cReserv                            ,;  //Reserv
			  ""                                 ,;  //Check
			  ""                                 ,;  //Trigger
			  ""                                 ,;  //Proprietário
			  "S"                                ,;  //Browse
			  "A"                                ,;  //Visual
			  "R"                                ,;  //Context
			  ""                                 ,;  //Obrigat
			  ""                                 ,;  //VldUser
			  "1=SIM;2=NAO"                      ,;  //cBox
			  "1=SI;2=NO"                        ,;  //cBox SPA
			  "1=YES;2=NO"                       ,;  //cBox ENG
			  ""                                 ,;  //PictVar
			  ""                                 ,;  //When
			  ""                                 ,;  //IniBrw
			  ""                                 ,;  //Sxg
			  ""                                 ,;  //Folder
			  "N"                                 ;  //Pyme
			  } )

                //        uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso 
   cReserv :=   Reservado(cReserv,  .F. ,   .T.  ,   .T.  ,  .T.  ,  .T.  ,   .T.   ,   .T.  ,  .T.  )  // Desativa tudo
   cReserv :=   Reservado(cReserv,  .T. ,        ,        ,       ,       ,   .T.   ,        ,  .T.  )  // Ativa necessários

   aAdd(aSX3,{"SWZ"                              ,;  			//Arquivo
              StrZero(++nOrdem,2)                ,;  			//Ordem
			  "WZ_ICMSDIF"                       ,;  			//Campo
			  "N"                                ,;  			//Tipo
		       8                                 ,;  			//Tamanho
			   4                                 ,; 		    //Decimal
			  "%Difer. ICMS"                     ,;  			//Titulo
			  "%Difer. ICMS"                     ,;  			//Titulo SPA
			  "%Difer. ICMS"                     ,;  			//Titulo ENG
			  "% Diferimento de ICMS"            ,;  			//Descrição
			  "% Diferimento de ICMS"            ,;  			//Descrição SPA
			  "% Diferimento de ICMS"            ,;  			//Descrição ENG
  			  "@E 999.9999"                      ,;  		    //Picture
  		      "Positivo() .And. OP100Valid('WZ_ICMSDIF')"  ,;   //Valid
			  cUsado                             ,;  			//Usado
			  ""                                 ,;  			//Relação
			  ""                                 ,;  			//F3
			  1                                  ,;  			//Nível
			  cReserv                            ,;  			//Reserv
			  ""                                 ,;  			//Check
			  ""                                 ,;  			//Trigger
			  ""                                 ,;  			//Proprietário
			  "S"                                ,;  			//Browse
			  "A"                                ,;  			//Visual
			  "R"                                ,;  			//Context
			  ""                                 ,;  			//Obrigat
			  ""                                 ,;  			//VldUser
			  ""                                 ,;  			//cBox
			  ""                                 ,;  			//cBox SPA
			  ""                                 ,;  			//cBox ENG
			  ""                                 ,;  			//PictVar
			  ""                                 ,;  			//When
			  ""                                 ,;  			//IniBrw
			  ""                                 ,;  			//Sxg  	
			  ""                                 ,;  			//Folder
			  "N"                                 ;  			//Pyme
			  } )

   aAdd(aSX3,{"SWZ"                              ,;  //Arquivo
              StrZero(++nOrdem,2)                ,;  //Ordem
			  "WZ_ICMS_CP"                       ,;  //Campo
			  "N"                                ,;  //Tipo
		       6                                 ,;  //Tamanho
			   2                                 ,;  //Decimal
			  "%Cre.Pr.ICMS"                     ,;  //Titulo
			  "%Cre.Pr.ICMS"                     ,;  //Titulo SPA
			  "%Cre.Pr.ICMS"                     ,;  //Titulo ENG
			  "% Credito Presumido ICMS"         ,;  //Descrição
			  "% Credito Presumido ICMS"         ,;  //Descrição SPA
			  "% Credito Presumido ICMS"         ,;  //Descrição ENG
  			  "@E 999.99"                        ,;  //Picture
  		      "Positivo() .And. OP100Valid('WZ_ICMS_CP')"  ,;  //Valid
			  cUsado                             ,;  //Usado
			  ""                                 ,;  //Relação
			  ""                                 ,;  //F3
			  1                                  ,;  //Nível
			  cReserv                            ,;  //Reserv
			  ""                                 ,;  //Check
			  ""                                 ,;  //Trigger
			  ""                                 ,;  //Proprietário
			  "S"                                ,;  //Browse
			  "A"                                ,;  //Visual
			  "R"                                ,;  //Context
			  ""                                 ,;  //Obrigat
			  ""                                 ,;  //VldUser
			  ""                                 ,;  //cBox
			  ""                                 ,;  //cBox SPA
			  ""                                 ,;  //cBox ENG
			  ""                                 ,;  //PictVar
			  ""                                 ,;  //When
			  ""                                 ,;  //IniBrw
			  ""                                 ,;  //Sxg
			  ""                                 ,;  //Folder
			  "N"                                 ;  //Pyme
			  } )

   aAdd(aSX3,{"SWZ"                              ,;  //Arquivo
              StrZero(++nOrdem,2)                ,;  //Ordem
			  "WZ_ICMS_PD"                       ,;  //Campo
			  "N"                                ,;  //Tipo
		       6                                 ,;  //Tamanho
			   2                                 ,;  //Decimal
			  "%ICMS Pg.Des"                     ,;  //Titulo
			  "%ICMS Pg.Des"                     ,;  //Titulo SPA
			  "%ICMS Pg.Des"                     ,;  //Titulo ENG
			  "%ICMS pago no Desembaraço"        ,;  //Descrição
			  "%ICMS pago no Desembaraço"        ,;  //Descrição SPA
			  "%ICMS pago no Desembaraço"        ,;  //Descrição ENG
  			  "@E 999.99"                        ,;  //Picture
  		      "Positivo() .And. OP100Valid('WZ_ICMS_PD')"  ,;  //Valid
			  cUsado                             ,;  //Usado
			  ""                                 ,;  //Relação
			  ""                                 ,;  //F3
			  1                                  ,;  //Nível
			  cReserv                            ,;  //Reserv
			  ""                                 ,;  //Check
			  ""                                 ,;  //Trigger
			  ""                                 ,;  //Proprietário
			  "S"                                ,;  //Browse
			  "A"                                ,;  //Visual
			  "R"                                ,;  //Context
			  ""                                 ,;  //Obrigat
			  ""                                 ,;  //VldUser
			  ""                                 ,;  //cBox
			  ""                                 ,;  //cBox SPA
			  ""                                 ,;  //cBox ENG
			  ""                                 ,;  //PictVar
			  ""                                 ,;  //When
			  ""                                 ,;  //IniBrw
			  ""                                 ,;  //Sxg
			  ""                                 ,;  //Folder
			  "N"                                 ;  //Pyme
			  } )

   SX3->( DbSetOrder(2) )

   ProcRegua(Len(aSX3))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !SX3->( DbSeek(aSX3[i,3]) )
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...")
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + NL    
   Else
      cTexto += "As tabelas SWZ e SWN já Foram atualizadas neste ambiente" +NL 
   EndIf
End Sequence

Return cTexto  

*------------------------*
Static Function UI053578()  
*------------------------*
   
Local cTexto := ''
Local lInclui := .F.

Begin Sequence

   DbSelectArea("SX1")
   SX1->( DbSetOrder(1) )

   lInclui:= !SX1->( DbSeek("EIR500    "+"04") )

   RecLock("SX1",lInclui)
   SX1->X1_GRUPO   := "EIR500"
   SX1->X1_ORDEM   := "04"
   SX1->X1_PERGUNT := "Fornecedor ?"
   SX1->X1_PERSPA  := "Proveedor ?"
   SX1->X1_PERENG  := "Supplier ?"
   SX1->X1_VARIAVL := "MV_CH4"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 6
   SX1->X1_DECIMAL := 0
   SX1->X1_PRESEL  := 0
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "TR500ValForn(mv_par03, mv_par04)"
   SX1->X1_VAR01   := "MV_PAR04"
   SX1->X1_F3      := "SA2"
   SX1->X1_PYME    := "N"
   SX1->( MsUnlock() )
   If lInclui
      cTexto := 'Pergunte EIR500 foi incluido com sucesso.' +NL
   Else
      cTexto := 'Pergunte EIR500 foi atualizado com sucesso.' +NL
   EndIf
	
End Sequence

Return cTexto          

*------------------------*
Static Function UI054617() 
*------------------------*                    

Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := '' 
Local lSX3           := .F.

Begin Sequence                  

   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
               "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
               "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
               "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   SX3->( DbSetOrder(2) )
   SX3->( DbSeek("W4_REGIMP") )

   If !( AllTrim(SX3->X3_VALID) == "Vazio() .OR. (ExistCpo('SY8', M->W4_REGIMP) .AND. GI400Val('REGIMP'))" )
      RecLock("SX3",.F.)
      SX3->X3_VALID := "Vazio() .OR. (ExistCpo('SY8', M->W4_REGIMP) .AND. GI400Val('REGIMP'))"
      SX3->X3_F3    := "SY_"
      SX3->X3_WHEN  := "!Empty(M->W4_REG_TRI)"
      SX3->( MsUnlock() )
      cTexto += "Campo W4_REGIMP foi atualizado com sucesso."+NL
   EndIf

              //        uReserv,       lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso 
   cReserv := Reservado(SX3->X3_RESERV,  .F. ,   .T.  ,   .T.  ,  .T.  ,  .T.  ,   .T.   ,   .T.  ,  .T.  )  // Desativa tudo

   aAdd(aSX3,{"SW4"                                ,;  //Arquivo
              AllTrim(Str(Val(SX3->X3_ORDEM)-1))   ,;  //Ordem
			  "W4_REG_TRI"                         ,;  //Campo
			  "C"                                  ,;  //Tipo
		       1                                   ,;  //Tamanho
			   0                                   ,;  //Decimal
			  "Reg. Tribut."                       ,;  //Titulo
              "Reg. Tribut."                       ,;  //Titulo SPA
              "Reg. Tribut."                       ,;  //Titulo ENG
			  "Regime Tributario     "             ,;  //Descrição
			  "Regime Tributario     "             ,;  //Descrição SPA
			  "Regime Tributario     "             ,;  //Descrição ENG
  			  "@!"                                 ,;  //Picture
  		      "(Vazio() .OR. ExistCpo('SJP', M->W4_REG_TRI)) .AND. GI400RegTri(M->W4_REG_TRI)"  ,;  //Valid
			  SX3->X3_USADO                        ,;  //Usado
			  ""                                   ,;  //Relação
			  "SP_"                                ,;  //F3
			  1                                    ,;  //Nível
			  cReserv                              ,;  //Reserv
			  ""                                   ,;  //Check
			  "S"                                  ,;  //Trigger
			  ""                                   ,;  //Proprietário
			  "S"                                  ,;  //Browse
			  "A"                                  ,;  //Visual
			  "R"                                  ,;  //Context
			  ""                                   ,;  //Obrigat
			  ""                                   ,;  //VldUser
			  ""                                   ,;  //cBox
			  ""                                   ,;  //cBox SPA
			  ""                                   ,;  //cBox ENG
			  ""                                   ,;  //PictVar
			  ""                                   ,;  //When
			  ""                                   ,;  //IniBrw
			  ""                                   ,;  //Sxg
			  "2"                                  ,;  //Folder
			  "N"                                   ;  //Pyme
			  } )
                    
   aAdd(aSX3,{"SW4"                                ,;  //Arquivo
              AllTrim(Str(Val(SX3->X3_ORDEM)-1))   ,;  //Ordem
			  "W4_VM_REGT"                         ,;  //Campo
			  "C"                                  ,;  //Tipo
		       60                                  ,;  //Tamanho
			   0                                   ,;  //Decimal
			  "Des. Regime "                       ,;  //Titulo
              "Des. Regime "                       ,;  //Titulo SPA
              "Des. Regime "                       ,;  //Titulo ENG
			  "Descricao Reg. Tributacao"          ,;  //Descrição
			  "Descricao Reg. Tributacao"          ,;  //Descrição SPA
			  "Descricao Reg. Tributacao"          ,;  //Descrição ENG
  			  "@!"                                 ,;  //Picture
  		      ""                                   ,;  //Valid
			  SX3->X3_USADO                        ,;  //Usado
			  "E_Field('W4_REG_TRI','JP_DESC',,,1)",;  //Relação
			  ""                                   ,;  //F3
			  1                                    ,;  //Nível
			  cReserv                              ,;  //Reserv
			  ""                                   ,;  //Check
			  ""                                   ,;  //Trigger
			  ""                                   ,;  //Proprietário
			  ""                                   ,;  //Browse
			  "V"                                  ,;  //Visual
			  "V"                                  ,;  //Context
			  ""                                   ,;  //Obrigat
			  ""                                   ,;  //VldUser
			  ""                                   ,;  //cBox
			  ""                                   ,;  //cBox SPA
			  ""                                   ,;  //cBox ENG
			  ""                                   ,;  //PictVar
			  ""                                   ,;  //When
			  ""                                   ,;  //IniBrw
			  ""                                   ,;  //Sxg
			  "2"                                  ,;  //Folder
			  "N"                                   ;  //Pyme
			  } )

   ProcRegua(Len(aSX3))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !SX3->( DbSeek(aSX3[i,3]) )
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...")
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + NL
   EndIf

SX7->( DbSetOrder(1) )

   If !SX7->( DbSeek("W4_REG_TRI"+"001") )
      RecLock("SX7",.T.)
      SX7->X7_CAMPO   := "W4_REG_TRI"
      SX7->X7_SEQUENC := "001"
      SX7->X7_REGRA   := "SJP->JP_DESC"
      SX7->X7_CDOMIN  := "W4_VM_REGT"
      SX7->X7_TIPO    := "P"
      SX7->X7_SEEK    := "S"
      SX7->X7_ALIAS   := "SJP"
      SX7->X7_ORDEM   := 1
      SX7->X7_CHAVE   := "xFilial('SJP')+M->W4_REG_TRI"
      SX7->X7_CONDIC  := ""
      SX7->X7_PROPRI  := "S"
      SX7->( MsUnlock() )
      cTexto += "Gatilho do campo W4_REG_TRI foi incluído com sucesso."+NL
   Else
      RecLock("SX7",.T.)
      SX7->X7_TIPO    := "P"
      SX7->( MsUnlock() ) 
      cTexto += "Gatilho do campo W4_REG_TRI foi alterado com sucesso."+NL
   EndIf        
   
   UIniPadSY8() //Executa Inicializador Padrão

End Sequence

Return cTexto     

*-------------------------------------------*
Static Function UIniPadSY8()
*-------------------------------------------*

 Local cFilSY8  := xFilial("SY8")  ,;
       cFilSW5  := xFilial("SW5")  ,;
       cFilSWP  := xFilial("SWP")  ,;
       lTem_LSI := GetMV("MV_TEM_DSI",,.F.)

   SY8->( DBSetOrder(1) )
   SW5->( DBSetOrder(1) )
   SWP->( DBSetOrder(1) )
   SW4->( DBGoTop() )

   Begin TransAction

      Do While SW4->( !EoF() )
         If !Empty(SW4->W4_REGIMP)  .And.  SY8->( DBSeek(cFilSY8+SW4->W4_REGIMP) )
            RecLock("SW4",.F.)
            SW4->W4_REG_TRI := SY8->Y8_REG_TRI
            SW4->( MSUnLock() )
            SW5->( DBSeek(cFilSW5+SW4->W4_PGI_NUM) )
            Do While SW5->( !EoF()  .And.  W5_PGI_NUM == SW4->W4_PGI_NUM )
               If SW5->W5_SEQ == 0  ;
                  .And.  SWP->( DBSeek(cFilSWP+SW5->W5_PGI_NUM+SW5->W5_SEQ_LI) )  ;
                  .And.  IIF(lTem_LSI,( Empty(SWP->WP_LSI)  .Or.  SWP->WP_LSI $ cNao ),.T.)  ;
                  .And.  Empty(SWP->WP_NR_MAQ)
                  RecLock("SWP",.F.)
                  SWP->WP_REG_TRI := SW4->W4_REG_TRI
                  SWP->WP_FUN_REG := SW4->W4_REGIMP
                  SWP->( MSUnLock() )
               EndIf
               SW5->( DBSkip() )
            EndDo
         EndIf
         SW4->( DBSkip() )
      EndDo
   
   End TransAction

Return NIL       

*------------------------*
Static Function UI057695()
*------------------------*   

Local cTexto         := ''

SXB->(DbSetOrder(1))
IF SXB->(DbSeek("EOD"+Space(3)+"6"))
   RecLock("SXB", .F.)
   SXB->XB_CONTEM := "SYR->YR_VIA = M->W2_TIPO_EM .AND. !EMPTY(SYR->YR_PAIS_OR)"
   SXB->(MsUnlock())
   cTexto += "Consulta padrao EOD foi atualizada." +NL
Else
   cTexto += "Consulta padrao EOD não encontrada" +NL
EndIf

Return cTexto  

*------------------------*
Static Function UI058814()
*------------------------*              

Local aSX3           := {}
Local aEstrut        := {}
//Local i              := 0 SVG - 07/08/08 Não utilizada 
//Local j              := 0 SVG - 07/08/08 Não utilizada
Local cTexto         := ''
//Local cAlias         := '' SVG - 07/08/08 Não utilizada 
Local cReserv        := ''

Begin Sequence                  

   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
               "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
               "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
               "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   SX3->( DbSetOrder(2) )

   // Pega o X3_RESERV e X3_USADO de um campo Não Usado
   If SX3->( DbSeek("WT_FILIAL") )
      cUsado  := SX3->X3_USADO
      cReserv := SX3->X3_RESERV
   EndIf

   If SX3->( DbSeek("WT_FOB_UNI")  .And.  !( X3_VISUAL == "V" ))
      nOrdem := Val(SX3->X3_ORDEM)
      RecLock("SX3",.F.)
      SX3->X3_RELACAO := "M->WT_FOB_UNI"
      SX3->X3_VISUAL  := "V"
      SX3->( MsUnlock() )
      cTexto += "Campo WT_FOB_UNI foi atualizado com sucesso."+NL
   EndIf

   // Caso campos já existam para a atualização
   If SX3->( DbSeek("WT_VL_UNIT")  .Or.  DbSeek("WT_INCOTER") )
      Break
   EndIf

   If SX3->( DbSeek("WT_FOB_UNI") )
      nOrdem := Val(SX3->X3_ORDEM)
      RecLock("SX3",.F.)
      SX3->X3_ORDEM := StrZero(nOrdem+1,2)  // Aumenta em uma unidade a ordem do campo, para inclusão de campos
      SX3->( MsUnlock() )
   EndIf
   
   If SX3->( DbSeek("WT_MOEDA") )
      nOrdem := Val(SX3->X3_ORDEM)-1  // Obtém a ordem do campo moeda menos uma unidade, para inclusão de campos
      cUsado := SX3->X3_USADO
   Else
      SX3->( DbSetOrder(1) )
      If SX3->( AvSeekLast("SWT") )
         nOrdem := Val(SX3->X3_ORDEM)
      Else
         nOrdem := 0
      EndIf
   EndIf
   
              //        uReserv,       lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso 
   cReserv := Reservado(SX3->X3_RESERV,  .F. ,   .T.  ,   .T.  ,  .T.  ,  .T.  ,   .T.   ,   .T.  ,  .T.  )  // Desativa tudo

   cReserv := Reservado(SX3->X3_RESERV,  .T. ,        ,        ,       ,       ,         ,   .T.  ,       )  // Ativa Obrigatório

   aAdd(aSX3,{"SWT"                                ,;  //Arquivo
              StrZero(++nOrdem,2)                  ,;  //Ordem
			  "WT_VL_UNIT"                         ,;  //Campo
			  "N"                                  ,;  //Tipo
		       15                                  ,;  //Tamanho
			   5                                   ,;  //Decimal
			  "Vl.Un.Cond.V"                       ,;  //Titulo
              "Vl.Un.Cond.V"                       ,;  //Titulo SPA
              "Vl.Un.Cond.V"                       ,;  //Titulo ENG
			  "Vl.Unit.Condicao Venda"             ,;  //Descrição
			  "Vl.Unit.Condicao Venda"             ,;  //Descrição SPA
			  "Vl.Unit.Condicao Venda"             ,;  //Descrição ENG
  			  "@E 999,999,999.99999"               ,;  //Picture
  		      "Positivo() .And. QC210VAL('23')"    ,;  //Valid
			  cUsado                               ,;  //Usado
			  ""                                   ,;  //Relação
			  ""                                   ,;  //F3
			  1                                    ,;  //Nível
			  cReserv                              ,;  //Reserv
			  ""                                   ,;  //Check
			  ""                                   ,;  //Trigger
			  ""                                   ,;  //Proprietário
			  "S"                                  ,;  //Browse
			  "A"                                  ,;  //Visual
			  "R"                                  ,;  //Context
			  ""                                   ,;  //Obrigat
			  ""                                   ,;  //VldUser
			  ""                                   ,;  //cBox
			  ""                                   ,;  //cBox SPA
			  ""                                   ,;  //cBox ENG
			  ""                                   ,;  //PictVar
			  ""                                   ,;  //When
			  ""                                   ,;  //IniBrw
			  ""                                   ,;  //Sxg
			  ""                                   ,;  //Folder
			  "N"                                   ;  //Pyme
			  } )

   aAdd(aSX3,{"SWT"                                ,;  					//Arquivo
              StrZero(++nOrdem,2)                  ,;  					//Ordem
			  "WT_INCOTER"                         ,;  					//Campo
			  "C"                                  ,;  					//Tipo
		       3                                   ,;  					//Tamanho
			   0                                   ,;                   //Decimal
			  "Incoterm    "                       ,;                   //Titulo
              "Incoterm    "                       ,;                   //Titulo SPA
              "Incoterm    "                       ,;                   //Titulo ENG
			  "Incoterm              "             ,;                   //Descrição
			  "Incoterm              "             ,;                   //Descrição SPA
			  "Incoterm              "             ,;                   //Descrição ENG
  			  "@!"                                 ,;                   //Picture
  		      "ExistCpo('SYJ',M->WT_INCOTER) .And. QC210Val('24')"  ,;  //Valid
			  cUsado                               ,;  					//Usado
			  ""                                   ,;  					//Relação
			  "SYJ"                                ,;  					//F3
			  1                                    ,;  					//Nível
			  cReserv                              ,;  					//Reserv
			  ""                                   ,;  					//Check
			  ""                                   ,;  					//Trigger
			  ""                                   ,;  					//Proprietário
			  "S"                                  ,;  					//Browse
			  "A"                                  ,;  					//Visual
			  "R"                                  ,;  					//Context
			  ""                                   ,;  					//Obrigat
			  ""                                   ,;  					//VldUser
			  ""                                   ,;  					//cBox
			  ""                                   ,; 				    //cBox SPA
			  ""                                   ,;  					//cBox ENG
			  ""                                   ,;  					//PictVar
			  ""                                   ,; 					//When
			  ""                                   ,;  					//IniBrw
			  ""                                   ,;  					//Sxg
			  ""                                   ,;  					//Folder
			  "N"                                   ;  					//Pyme
			  } )
  /*  SVG 07/08/08 Rotina substituida pela função X3Atu chamado 706741
   ProcRegua(Len(aSX3))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !SX3->( DbSeek(aSX3[i,3]) )
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...")
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + NL   
   Else
      cTexto += 'Tabela SWT já atualizada neste ambiente' +NL   
   EndIf                    
   
   uInipadSWT() //Executa Inicializador Padrão
   */
   
   cTexto+=X3Atu(aSX3)
End Sequence

Return cTexto    
       
//Atualização INIPAD   
*--------------------------*
Static Function uInipadSWT()
*--------------------------*
   ChkFile("SWT")
   SWT->( DbGoTop() )
   
      Do While SWT->( !Eof() )
         RecLock("SWT",.F.)
         If Empty(SWT->WT_INCOTER)
            SWT->WT_INCOTER := "FOB"
         EndIf
         If Empty(SWT->WT_VL_UNIT)
            SWT->( WT_VL_UNIT := WT_FOB_UNI )
         EndIf
         SWT->( MsUnlock() )
         SWT->( DbSkip() )
      EndDo
   
*------------------------*
Static Function UI064392()  
*------------------------*

Local cTexto         := ''

Begin Sequence      

SX3->(DbSetOrder(2))

IF SX3->(DbSeek("WI_DESP"))
   RecLock("SX3", .F.)
   SX3->X3_TRIGGER := ''
   SX3->(MsUnlock())
   cTexto += "O campo WI_DESP foi alterado." + NL   
Else
   cTexto += "O campo WI_DESP não foi encontrado" + NL
EndIf             
        
End Sequence

Return cTexto       

*------------------------*
Static Function UI064675()
*------------------------* 

Local aSX6           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX6	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criação de novo parâmetro no dicionário SX6
   aAdd(aSX6,{	Space(2),;   		                	//Filial
		"MV_VLDNOTA",;	                                //Variavel
		"L",;				                            //Tipo
		"Indica se deve ser validada a integração de",; //Descrição
		"",;                                            //Descrição SPA
		"",;                                            //Descrição ENG
		" despesas com 1a Nota Fiscal já emitida.",;    //Complemento Descrição
		"",;                                            //Complemento Descrição SPA
		"",;                                            //Complemento Descrição ENG
		"",;                                            //Complemento 2 Descrição
		"",;											//Complemento 2 Descrição SPA
		"",;											//Complemento 2 Descrição ENG
		"F",;                                           //Conteúdo
		"F",;                                           //Conteúdo SPA
		"F",;                                           //Conteúdo ENG
		"S",;                                           //Proprietário
		"N"})                                           //Pyme

   ProcRegua(Len(aSX6))

   DbSelectArea("SX6")
   SX6->(DbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !DbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
            DbCommit()
        	MsUnlock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto += 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+NL   
   Else
      cTexto += 'Parâmetro MV_VLDNOTA já atualizado na base' +NL   
   EndIf

End Sequence

Return cTexto     

*------------------------*
Static Function UI066049()
*------------------------* 

Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := ''
Local cReserv        := ''
Local cUsado         := ''
Local nI

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))
   If SX3->(MsSeek("F1_CTR_NFC"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
	        cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf
   If SX3->(MsSeek("F1_CTR_NFC"))
      RecLock("SX3",.F.)
      SX3->(DbDelete())
      MsUnlock()
   Else
	   cTexto := "ATENÇÃO: O campo F1_CTR_NFC não está cadastrado no sistema!"
   EndIf

   //Criação de novo campo na tabela SW2
   aAdd(aSX3,{"SF1",;	                                                //Arquivo
              "68",;					                                //Ordem
			  "F1_CTR_NFC",;				                            //Campo
			  "C",;			                                            //Tipo
		      12,;			                                            //Tamanho
			  0,;							                            //Decimal
			  "Contr. N.F.C",;                                          //Titulo
			  "Contr. N.F.C",;	                                        //Titulo SPA
			  "N.F.C Cont. ",;		                                    //Titulo ENG
			  "Controle de N.F.C",;     	                            //Descrição
			  "Control de N.F.C",;                                      //Descrição SPA
			  "N.F.C. Control",;     	                                //Descrição ENG
			  "@!",;					                                //Picture
              "",; 	                                                    //Valid
			  cUsado,;					                                //Usado
			  "",;						                                //Relação
			  "",;				                                        //F3
			  1,;						                                //Nível
			  cReserv,;					                                //Reserv
			  "",;						                                //Check
			  "",;						                                //Trigger
			  "S",;						                                //Proprietário
			  "N",;						                                //Browse
			  "A",;						                                //Visual
			  "R",;					                                	//Context
			  "",;						                                //Obrigat
			  "",;					                                	//VldUser
			  "",;					                                	//cBox
			  "",;					                                	//cBox SPA
			  "",;					                                	//cBox ENG
			  "",;					                                	//PictVar
			  "",;                   	                                //When
			  "",;					                                	//IniBrw
			  "",;					                                	//Sxg
			  "",;					                                	//Folder
			  "N"})					                                	//Pyme

   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !DbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf     
   
End Sequence

Return cTexto

*-----------------------------------------------------------------------------------*
Static Function UpDateIA()
*-----------------------------------------------------------------------------------*
Local cTexto    := ''
Local aSIX      := {}
Local aSIXEstrut:= {}
Local lSIX      := .F.
Local i         := 0
Local j         := 0
Local cAlias    := '' 
Local aSX2Estrut:= {}
Local aSX2      := {}
Local lSX2      := .F.
Local aSX3Estrut:= {} 
Local aSX3      := {}
Local lSX3      := .F.
Local aSXBEstrut:= {} 
Local aSXB      := {}
Local lSXB      := .F.

Begin Sequence       

//////////////////////      
//Criação de Índíces// 
//////////////////////

aSIXEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}   

DbSelectArea("SIX")
    
      If SIX->(DbSeek("ED7"))
         RecLock("SIX",.F.) 
         SIX->(DbDelete())  
         MsUnlock()        
      EndIf      
   
   aAdd(aSIX,{"ED7",;                            //Indice
      "1",;                                      //Ordem
	  "ED7_FILIAL+ED7_TPITEM+ED7_PARA+ED7_PD",;  //Chave
	  "Tp.Item + Altern. + Pedido",;             //Descrição Port.
	  "Tp.Item + Altern. + Pedido",;             //Descrição Spa.
	  "Tp.Item + Altern. + Pedido",;             //Descrição Eng.
	  "",; 					                     //Proprietario
	  "",;  				                     //F3
	  "",;  				                     //NickName
	  ""}) 					                     //ShowPesq   
      
   aAdd(aSIX,{"ED7",;                            //Indice
      "2",;                                      //Ordem
	  "ED7_FILIAL+ED7_TPITEM+ED7_DE+ED7_PD",;    //Chave
	  "Tp.Item + Princ. + Pedido",;              //Descrição Port.
	  "Tp.Item + Princ. + Pedido",;              //Descrição Spa.
	  "Tp.Item + Princ. + Pedido",;              //Descrição Eng.
	  "S",; 					                 //Proprietario
	  "",;  					                 //F3
	  "",;  					                 //NickName
	  "S"}) 					                 //ShowPesq	
         
   ProcRegua(Len(aSIX))

   DbSelectArea("SIX")
   SIX->(DbSetOrder(1))

   For i:= 1 To Len(aSIX)                 	
      If !DbSeek(aSIX[i,1]+aSIX[i,2])
         If !(aSIX[i,1]$cAlias)
            lSIX	:= .T.
            cAlias  += aSIX[i,1]+"/"
         EndIf
         RecLock("SIX",.T.)
		 For j:=1 To Len(aSIX[i])
            If FieldPos(aSIXEstrut[j])>0 .And. aSIX[i,j] != Nil
               FieldPut(FieldPos(aSIXEstrut[j]),aSIX[i,j])
            EndIf
         Next j
         DbCommit()
         MsUnlock()
         IncProc("Atualizando Dicionario de Dados...")   
      EndIf   
   Next i

   If lSIX
      cTexto += 'Foram incluídos índices para as seguintes tabelas: ' + cAlias + NL 
   Else
      cTexto += 'Update já aplicado neste ambiente' +NL
   EndIf                  
   
//////////////////////      
//Criação de Tabelas// 
//////////////////////

aSX2Estrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO",;
              "X2_TTS","X2_UNICO","X2_PYME","X2_MODULO"}
              
IF SX2->(DbSeek("ED7"))

   aAdd(aSX2,{"ED7" ,;                                  //Chave
             "\DATA\" ,;                                //Nome  
             ,;                                         //Arquivo 
             "ITENS ALTERNATIVOS",;                     //Descrição
             ,;                                         //Nome Espanhol
             ,;                                         //Nome Inglês
             ,;                                         //Rotina
             ,;                                         //Modo
             ,;                                         //TTS
             "ED7_FILIAL+ED7_TPITEM+ED7_PARA+ED7_PD",;  //Único
             ,;                                         //Pyme
             })                                         //Módulo
Else
   cTexto += "Tabela ED7 não encontrada no Protheus" +NL               
EndIf    

SX2->(DbSetOrder(1))	

   For i:= 1 To Len(aSX2)
       If !Empty(aSX2[i][1])
		  If SX2->(DbSeek(aSX2[i,1]))
		     lSX2	:= .T.
			 If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
				aAdd(aArqUpd,aSX2[i,1])
			 EndIf
			 RecLock("SX2",.F.)
			 For j:=1 To Len(aSX2[i])
				 If FieldPos(aSX2Estrut[j])>0 .And. aSX2[i,j] != Nil
					FieldPut(FieldPos(aSX2Estrut[j]),aSX2[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		  EndIf
	   EndIf
   Next i

   If lSX2
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf     
   
/////////////////////      
//Criação de Campos// 
///////////////////// 

aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
               "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
               "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
               "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME" }

cAlias := ""
 
     aAdd(aSX3,{"ED7",;	                   //Arquivo
              "02",;					   //Ordem
			  "ED7_TPITEM",;	           //Campo    
			  "C",;			               //Tipo
		       1,;			               //Tamanho
			   0,;						   //Decimal
			  "Tipo Item",;                //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Tipo do Item",;             //Descrição
			  ,;                           //Descrição SPA
			  ,;                    	   //Descrição ENG
			  "@!",;    			       //Picture
			  "Pertence('IE')",;           //Valid
			  "€€€ð€€À€€€€€€€",;   	   //Usado
			  "'I'",;					   //Relação
			  ,;						   //F3
			   1,;						   //Nível
			  "—€",;			    	   //Reserv
			  ,;						   //Check
			  ,;						   //Trigger
			  ,;						   //Proprietário
			  "S",;						   //Browse
			  ,;						   //Visual
			  ,;						   //Context
			  ,;						   //Obrigat
			  ,;						   //VldUser
			  "I=Importacao;E=Exportacao",;//cBox
			  ,;						   //cBox SPA
			  ,;						   //cBox ENG
			  ,;						   //PictVar
			  ,;						   //When
			  ,;						   //IniBrw
			  ,;						   //Sxg
			  "1",;						   //Folder			
  					  "N"})				   //Pyme  

     aAdd(aSX3,{"ED7",;	                   //Arquivo
              "06",;					   //Ordem
			  "ED7_PD",;	               //Campo    
			  "C",;			               //Tipo
		       13,;			               //Tamanho
			   0,;						   //Decimal
			  "Ped.Drawback",;             //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Pedido de Drawback",;       //Descrição
			  ,;                           //Descrição SPA
			  ,;                    	   //Descrição ENG
			  "@!",;    			       //Picture
			  "IG400Valid('ED7_PD')",;     //Valid
			  "€€€ð€€À€€€€€€€",;   	   //Usado
			  "",;   					   //Relação
			  "E28",;					   //F3
			   1,;						   //Nível
			  "þÀ",;			    	   //Reserv
			  ,;						   //Check
			  ,;						   //Trigger
			  ,;						   //Proprietário
			  "S",;						   //Browse
			  ,;						   //Visual
			  ,;						   //Context
			  ,;						   //Obrigat
			  ,;						   //VldUser
			  ,;                           //cBox
			  ,;						   //cBox SPA
			  ,;						   //cBox ENG
			  ,;						   //PictVar
			  ,;						   //When
			  ,;						   //IniBrw
			  ,;						   //Sxg
			  "1",;						   //Folder			
  			  "N"})						   //Pyme  

DbSelectArea("SX3")
SX3->(DbSetOrder(2))

//Para inclusão   
   For i:= 1 To Len(aSX3)
      If !DbSeek(aSX3[i,3]) 
         If !(aSX3[i,1]$cAlias) 
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         RecLock("SX3",.T.)
		 For j:=1 To Len(aSX3[i])
            If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != Nil              
               FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
            EndIf   
         Next j                      
         DbCommit()
         MsUnlock()
         IncProc("Atualizando Dicionario de Dados...")                     
            cTexto += "Campo "+ Alltrim(aSX3[i,3])+ " incluso com Sucesso" +NL  
         EndIf  
   Next i   

cAlias := ""
           
      aAdd(aSX3,{"ED7",;	              //Arquivo
              "03",;					  //Ordem
			  "ED7_DE",;	              //Campo    
			  ,;			              //Tipo
		      ,;			              //Tamanho
			  ,;						  //Decimal
			  "Principal",;               //Titulo
			  "",;	                      //Titulo SPA
			  "",;		                  //Titulo ENG
			  "Item/Produto Principal",;  //Descrição
			  "",;                        //Descrição SPA
			  "",;                    	  //Descrição ENG
			  ,;					      //Picture
			  "IG400Valid('ED7_DE')",;    //Valid
			  ,;				    	  //Usado
			  ,;						  //Relação
			  ,;						  //F3
			  ,;						  //Nível
			  ,;				    	  //Reserv
			  ,;						  //Check
			  ,;						  //Trigger
			  ,;						  //Proprietário
			  ,;						  //Browse
			  ,;						  //Visual
			  ,;						  //Context
			  ,;						  //Obrigat
			  ,;						  //VldUser
			  ,;						  //cBox
			  ,;						  //cBox SPA
			  ,;						  //cBox ENG
			  ,;						  //PictVar
			  ,;						  //When
			  ,;						  //IniBrw
			  ,;						  //Sxg
	 		  ,;						  //Folder			
			  })						  //Pyme  
   
   aAdd(aSX3,{"ED7",;	                  //Arquivo
              "04",;					  //Ordem
			  "ED7_PARA",;	              //Campo    
			  ,;			              //Tipo
		      ,;			              //Tamanho
			  ,;						  //Decimal
			  "Alternativo",;             //Titulo
			  "",;	                      //Titulo SPA
			  "",;		                  //Titulo ENG
			  "Item/Produto Alternativo",;//Descrição
			  "",;                        //Descrição SPA
			  "",;                    	  //Descrição ENG
			  ,;					      //Picture
			  "IG400Valid('ED7_PARA')",;  //Valid
			  ,;				    	  //Usado
			  ,;						  //Relação
			  ,;						  //F3
			  ,;						  //Nível
			  ,;				    	  //Reserv
			  ,;						  //Check
			  ,;						  //Trigger
			  ,;						  //Proprietário
			  ,;						  //Browse
			  ,;						  //Visual
			  ,;						  //Context
			  ,;						  //Obrigat
			  ,;						  //VldUser
			  ,;						  //cBox
			  ,;						  //cBox SPA
			  ,;						  //cBox ENG
			  ,;						  //PictVar
			  ,;						  //When
			  ,;						  //IniBrw
			  ,;						  //Sxg
			  ,;						  //Folder			
			  })						  //Pyme  
   
   aAdd(aSX3,{"ED7",;       	          //Arquivo
              "05",;					  //Ordem
			  "ED7_DESC",;	              //Campo    
			  ,;			              //Tipo
		      ,;			              //Tamanho
			  ,;						  //Decimal
			  "Descricao",;               //Titulo
			  "",;	                      //Titulo SPA
			  "",;		                  //Titulo ENG
			  "Descricao",;               //Descrição
			  "",;                        //Descrição SPA
			  "",;                    	  //Descrição ENG
			  ,;					      //Picture
			  ,;                          //Valid
			  ,;				    	  //Usado
			  ,;						  //Relação
			  ,;						  //F3
			  ,;						  //Nível
			  ,;				    	  //Reserv
			  ,;						  //Check
			  ,;						  //Trigger
			  ,;						  //Proprietário
			  ,;						  //Browse
			  ,;						  //Visual
			  ,;						  //Context
			  ,;						  //Obrigat
			  ,;						  //VldUser
			  ,;						  //cBox
			  ,;						  //cBox SPA
			  ,;						  //cBox ENG
			  ,;						  //PictVar
			  ,;						  //When
			  ,;						  //IniBrw
			  ,;						  //Sxg
			  ,;						  //Folder			
			  })						  //Pyme  
   
DbSelectArea("SX3")
SX3->(DbSetOrder(2))

//Para alteração
   For i:= 1 To Len(aSX3)
      If SX3->(DbSeek(aSX3[i,3]))
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf                  
         If Alltrim(SX3->X3_CAMPO) == Alltrim(aSX3[i,3]) 
            RecLock("SX3",.F.)
		    For j:=1 To Len(aSX3[i])
               If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != Nil              
                  FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
               EndIf   
            Next j                      
            DbCommit()
            MsUnlock()
         EndIf
         IncProc("Atualizando Dicionario de Dados...")     
         cTexto += "Campo "+ Alltrim(aSX3[i,3])+ " atualizado com Sucesso" +NL
      Else
         cTexto += "Campo "+ Alltrim(aSX3[i,3])+ " não encontrado na base" +NL
      EndIf
   Next i                  
   
//////////////////////////////      
//Criação de Consulta Padrão// 
//////////////////////////////      

aSXBEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","X5_DESCENG","XB_CONTEM"}

   aAdd(aSXB,{"ED4" ,;                                  //Alias
             "6" ,;                                     //Tipo  
             ,;                                         //Sequência 
             ,;                                         //Coluna
             ,;                                         //Descrição
             ,;                                         //Desc. Espanhol
             ,;                                         //Desc. Inglês
             "!Empty(ED4->ED4_AC) .AND.((ED4->ED4_ITEM $ cItens .or. (ED4->ED4_NCM==Work->WKTEC .and. Empty(ED4->ED4_ITEM))) .AND. (ED4->ED4_QT_LI > 0 .AND. ED4->ED4_SNCMLI > 0)) .or. Left(ED4->ED4_NCM,8)=='99999999'.AND. ED4->ED4_DT_VAL >= DDATABASE"})
             //"!Empty(ED4->ED4_AC) .AND. (ED4->ED4_ITEM $ cItens .or. Left(ED4->ED4_NCM,8)=='99999999' .or. (ED4->ED4_NCM==Work->WKTEC .and. Empty(ED4->ED4_ITEM))) .AND. ((ED4->ED4_QT_LI > 0 .AND. ED4->ED4_SNCMLI > 0 ) .AND. ED4->ED4_DT_VAL >= DDATABASE)"}) //Contém
      
   aAdd(aSXB,{"E29" ,;                                  //Alias
             "6" ,;                                     //Tipo  
             ,;                                         //Sequência 
             ,;                                         //Coluna
             ,;                                         //Descrição
             ,;                                         //Desc. Espanhol
             ,;                                         //Desc. Inglês
             "ED4->ED4_ITEM $ cItens .or. Left(ED4->ED4_NCM,8)=='99999999' .or.  (ED4->ED4_NCM==Work->WKTEC .and. Empty(ED4->ED4_ITEM))"}) //Contém             
             
   aAdd(aSXB,{"EI1" ,;                                  //Alias
             "6" ,;                                     //Tipo  
             ,;                                         //Sequência 
             ,;                                         //Coluna
             ,;                                         //Descrição
             ,;                                         //Desc. Espanhol
             ,;                                         //Desc. Inglês
             "ED3->((If(Type('cIt')=='C',ED3_PROD$cIt,ED3_PROD==M->EE9_COD_I).or.Left(ED3_NCM,8)==M->EE9_POSIPI).AND.((ED3_SALDO>0.AND.ED3_SALNCM>0).AND.ED3_DT_VAL>=DDATABASE).AND.Posicione('ED0',2,xFilial('ED0')+ED3_AC,'ED0_MODAL')=='1')"}) //Contém                          
            
cAlias := ""                                                                                                                
                                                                                                                            
ProcRegua(Len(aSXB))                                                                                                        
                                                                                                                            
DbSelectArea("SXB")                                                                                                         
SXB->(DbSetOrder(1))                                                                                                        
                                                                                                                            
For i:= 1 To Len(aSXB)                                                                                                      
   If DbSeek(AvKey(aSXB[i,1],"XB_ALIAS")+AvKey(aSXB[i,2],"XB_TIPO"))
      If !(aSXB[i,1]$cAlias)                                                                                                
         lSXB	:= .T.                                                                                                 
         cAlias  += aSXB[i,1]+" / "                                                                                           
      EndIf                                                                                                                 
      RecLock("SXB",.F.)                                                                                                    
		 For j:=1 To Len(aSXB[i])                                                                                      
         If FieldPos(aSXBEstrut[j])>0 .And. aSXB[i,j] != Nil                                                                
            FieldPut(FieldPos(aSXBEstrut[j]),aSXB[i,j])                                                                     
         EndIf                                                                                                              
      Next j                                                                                                                
      DbCommit()                                                                                                            
      MsUnlock()                                                                                                            
      IncProc("Atualizando Dicionario de Dados...")                                                                  
   EndIf                                                                                                                    
Next i                                                                                                                      
                                                                                                                            
If lSXB                                                                                                                     
   cTexto += 'Foram incluídas as seguintes consultas padrão : ' + cAlias + NL
Else
   cTexto += 'Consulta padrão ED4 não foi encontrada na base' + NL
EndIf                                                                                                                                    
                
End Sequence     

Return cTexto  

/*************************************************************************************************************************************************
************************************* Adição das Funções dos Updates Soltos em I:\Chamados\Desenvolvimento\Updates *******************************                   
*************************************************************************************************************************************************/

*------------------------*
Static Function UC043030()
*------------------------*
Local cTexto := "" 

SX6->(DbSetOrder(1))

If SX6->(DbSeek(xFilial()+"MV_MESPROC"))
   RecLock("SX6",.F.)
   SX6->X6_CONTEUD := StrZero(MONTH(dDataBase),2)+STR(YEAR(dDataBase),4)
   SX6->(MsUnlock())
   cTexto += 'Parâmetro MV_MESPROC atualizado com Sucesso' +NL 
Else
   cTexto += 'Parâmetro MV_MESPROC não encontrado na base' +NL   
EndIf

If SX6->(DbSeek(xFilial()+"MV_MESPEXP"))
   RecLock("SX6",.F.)
   SX6->X6_CONTEUD := StrZero(MONTH(dDataBase),2)+STR(YEAR(dDataBase),4)
   SX6->(MsUnlock())
   cTexto += 'Parâmetro MV_MESPEXP atualizado com Sucesso' +NL
Else
   cTexto += 'Parâmetro MV_MESPEXP não encontrado na base' +NL   
EndIf

Return cTexto

*------------------------*
Static Function UD039989()
*------------------------*
Local cTexto := ''

SX1->(DbSetOrder(1))

If SX1->(DbSeek(AvKey("EDCCE1","X1_GRUPO")+AvKey("02","X1_ORDEM")))
   RecLock("SX1", .F.)
   SX1->(DbDelete())
   SX1->(MsUnlock())
   cTexto += 'Pergunte EDCCE1 foi atualizado com sucesso.' +NL
Else
   cTexto += 'Pergunte EDCCE1 não existe na base.' +NL
EndIf

Return cTexto

*------------------------*
Static Function UD040029()
*------------------------*
Local cTexto := ''

SX3->(DbSetOrder(2))

If SX3->(DbSeek("ED0_RUD"))
   RecLock("SX3", .F.)
   SX3->X3_VALID   := 'Pertence("1,2,3")'
   SX3->X3_CBOX    := "1=Imprimir;2=Importacao;3=Nao Imprimir"
   SX3->X3_CBOXSPA := "1=Imprimir;2=Importacao;3=Nao Imprimir"
   SX3->X3_CBOXENG := "1=Imprimir;2=Importacao;3=Nao Imprimir"
   SX3->(MsUnlock())
   cTexto += 'Campo ED0_RUD foi atualizado com sucesso.' +NL
Else
   cTexto += 'Atenção: campo ED0_RUD não foi encontrado na base !!!' +NL
EndIf

Return cTexto 

*------------------------*
Static Function UE036993()
*------------------------*
Local cTexto := ''

SX3->(DbSetOrder(2))

If SX3->(DbSeek("EX6_CLIEDE"))
   RecLock("SX3", .F.)
   SX3->X3_RELACAO   := 'Posicione("SA1", 1, xFilial("SA1")+M->EX6_CLIENT+M->EX6_CLLOJA, "A1_NOME")'
   SX3->(MsUnlock())
   cTexto += 'Campo EX6_CLIEDE foi atualizado com sucesso.' +NL
Else
   cTexto += 'Atenção: campo EX6_CLIEDE não foi encontrado na base !!!'+NL
EndIf

Return cTexto 

*------------------------*
Static Function UE038941()
*------------------------*
Local cTexto := ''
Local cLoja := ''

SX3->(DbSetOrder(2))

If SX3->(DbSeek("EE8_FABR"))
   cLoja := SX3->X3_ORDEM
Else
   Return "ATENCAO: Campo EE8_FABR não foi encontrado. Base desbalanceada !!!" +NL
EndIf

If SX3->(DbSeek("EE8_FALOJA"))
   RecLock("SX3", .F.)
   SX3->X3_ORDEM   := StrZero(Val(cLoja)+1, 2)
   SX3->(MsUnlock())
   cTexto += 'Campo EE8_FALOJA foi atualizado com sucesso.'+NL
Else
   cTexto += 'Atenção: campo EE8_FALOJA não foi encontrado na base !!!'+NL
EndIf

Return cTexto 

*------------------------*
Static Function UE039199() 
*------------------------*                  

Local cTexto := ''

   SX3->(DbSetOrder(2))

   If SX3->(DbSeek("EE8_DSCQUA"))
      RecLock("SX3", .F.)
      SX3->X3_RELACAO := "EECIniPad('EE8_DSCQUA')"
      SX3->(MsUnlock())
      cTexto += 'Campo EE8_DSCQUA foi atualizado com sucesso.'+NL
   Else
      cTexto += 'Atenção: campo EE8_DSCQUA não foi encontrado na base !!!'+NL
   EndIf

   If SX3->(DbSeek("EE9_DSCQUA"))
      RecLock("SX3", .F.)
      SX3->X3_RELACAO := "EECIniPad('EE9_DSCQUA')"
      SX3->(MsUnlock())
      cTexto += 'Campo EE9_DSCQUA foi atualizado com sucesso.'+NL
   Else
      cTexto += 'Atenção: campo EE9_DSCQUA não foi encontrado na base !!!'+NL
   EndIf

Return cTexto

*------------------------*
Static Function UE039422() 
*------------------------* 

Local hFile, hFile2
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local aMenu      := {}
Local NLidos     := 0   
Local cTexto     := ''

Private aModulos := {"sigaeec","sigaeic","sigaedc","sigaeff","sigaeco"}
Private cModulo  := ""
Private cFile    := ""       

Begin Sequence
   
   /*
      Seleciona o Módulo a ser alterado 
   */
   cModulo := aModulos[1] //Exportação
   //cModulo := aModulos[2] //Importação
   //cModulo := aModulos[3] //DrawBack
   //cModulo := aModulos[4] //Financiamento
   //cModulo := aModulos[5] //Contábil
   
   /*
      Seleciona o arquivo de menu a ser alterado.
   */   
   cFile := cModulo + ".xnu"

   hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
   If fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   EndIf
    
   //VerIfica o Tamanho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   
   Do While NLidos < nSize
      
      NLidos += LerLinha(hFile,@cLine,nSize)
    
      //cLine := StrTran(cLine,CHR(9),"")
      
      //cLine := StrTran(cLine,CHR(13),"")

      If Empty(cLine)
         Loop
      EndIf
      
      aAdd(aMenu,Alltrim(cLine)) 
   EndDo
   
   //Fecha arquivo
   FClose(hFile)
   
   nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == "<FUNCTION>SI100CADAG</FUNCTION>"})
   
   If nPos > 0 
      aMenu[nPos-3] := TAB + "<Title lang=" + CHR(34) + "pt" + CHR(34)+ ">Agrup. para R E </Title>"  
      cTexto := "Menu "+Alltrim(Upper(cFile))+ " atualizado com sucesso!" +NL
   Else
      cTexto := "Menu *Agrup. para R E* não foi encontrado!" +NL
   EndIf 
   
   hFile2 := FCreate(cFile,0)
      
   //Renomeia o menu antigo
   FRename(cFile,"MENU_OLD.XNU")
   
   For nInc := 1 To Len(aMenu)
      cBuffer += aMenu[nInc] + ENTER
   Next    

   //MsgInfo("Menu Atualizado","Aviso")
   Fwrite(hFile2,cBuffer,Len(cBuffer))  

   fClose(hFile2)         
End Sequence

Return cTexto   
/*   RMD - Tratamento duplicado
*------------------------*
Static Function UE042250()
*------------------------*                   

Local cTexto := ''

   SX3->(DbSetOrder(2))

   If SX3->(DbSeek("EE7_CODBOL"))
      RecLock("SX3", .F.)
      SX3->X3_VALID  := "NaoVazio() .And. ExistCpo('SX5','ZB'+M->EE7_CODBOL)"
      SX3->X3_F3     := "ZB"  // Bolsas de Valores
      SX3->X3_FOLDER := "2"   // Financeiro
      SX3->X3_RESERV := Reservado(SX3->X3_RESERV,.T.,,,.T.,,.T.,.T.,.T.)   // Ativar : Alt.Tamanho, Alt.Ordem, Alt.Uso e Obrigatorio
      SX3->(MsUnlock())
      cTexto += 'Campo EE7_CODBOL foi atualizado com sucesso.'+NL
   Else
      cTexto += 'Atenção: campo EE7_CODBOL não foi encontrado na base !!!'+NL
   EndIf

Return cTexto  
*/
*------------------------*
Static Function UE042696()
*------------------------*
Local cTexto := 'Tabela EEA foi atualizada com sucesso.' + NL

EEA->(DbSetOrder(1))

EEA->(DbGoTop())
While .NOT. EEA->(Eof())
   If Upper(ALLTRIM(EEA->EEA_TIPDOC)) == "1-FAX"
      RecLock("EEA", .F.)
      EEA->EEA_TIPDOC := "1-Carta"
      EEA->(MsUnlock())
   EndIf
   EEA->(DbSkip())
EndDo

Return cTexto  

*------------------------*
Static Function UE047983()
*------------------------*

Local cTexto := ''

SX2->(DbSetOrder(1))

   If SX2->(DbSeek("EXB"))
      RecLock("SX2", .F.)
      SX2->X2_UNICO   := ""
      SX2->(MsUnlock())
      cTexto += 'Tabela EXB foi atualizada com sucesso.' +NL
   Else
      cTexto += 'Atenção: tabela EXB não foi encontrada na base !!!' +NL
   EndIf

Return cTexto             

*------------------------*
Static Function UF039486()
*------------------------*

Local cTexto := ''
Local cUsado := ""

Begin Sequence
   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   If SX3->(DbSeek("EFA_CLIENT"))
      cUsado := SX3->X3_USADO
      If SX3->(DbSeek("EFA_LOJCLI"))
         RecLock("SX3",.F.)
         SX3->X3_USADO := cUsado
         SX3->(MsUnlock())
         cTexto += "Campo EFA_LOJCLI foi atualizado com sucesso" +NL
      Else
         cTexto += "ATENÇÃO: O campo EFA_LOJCLI não está cadastrado no sistema" +NL
      EndIf
   Else
      cTexto += "ATENÇÃO: O campo EFA_CLIENT não está cadastrado no sistema" +NL
   EndIf
	
End Sequence

Return cTexto         

*------------------------*
Static Function UF043028()
*------------------------*
Local cTexto := ''

SX7->(DbSetOrder(1))

If SX7->(DbSeek("EF1_EXPORT")) 
   RecLock("SX7", .F.)
   SX7->X7_CHAVE := 'xFilial("SA2")+M->EF1_EXPORT'
   SX7->(MsUnlock())
   cTexto += 'Gatilho do campo EF1_EXPORT corrigido.' + NL 
Else
   cTexto += 'Gatilho do campo EF1_EXPORT não encontrado na base' +NL   
EndIf

Return cTexto
 
*------------------------*
Static Function UF043034()
*------------------------*
Local cTexto := ''

SX3->(DbSetOrder(2))
SX7->(DbSetOrder(1))

If SX3->(DbSeek("EFA_CC"))
   RecLock("SX3", .F.)
   SX3->X3_ORDEM := "12"
   SX3->(MsUnlock())
   
   cTexto += 'Campo EFA_CC atualizado.' +NL
EndIf

If SX7->(DbSeek("EF9_FINANC")) 
   RecLock("SX7", .F.)
   SX7->X7_CHAVE := 'xFilial("EF7")+M->EF9_FINANC'
   SX7->(MsUnlock())
   cTexto += 'Gatilho do campo EF9_FINANC corrigido.' +NL
Else
   cTexto += 'Nao encontrou o gatilho do campo EF9_FINANC.' +NL
EndIf
If SX7->(DbSeek("EF9_ROF_AN")) 
   RecLock("SX7", .F.)
   SX7->X7_CHAVE := 'xFilial("EF7")+M->EF9_FINANC'
   SX7->(MsUnlock())
   cTexto += 'Gatilho do campo EF9_ROF_AN corrigido.' +NL
Else
   cTexto += 'Nao encontrou o gatilho do campo EF9_ROF_AN.' +NL
EndIf
If SX7->(DbSeek("EFA_CC")) 
   RecLock("SX7", .F.)
   SX7->X7_CHAVE := 'xFilial("SY3")+M->EFA_CC'
   SX7->(MsUnlock())
   cTexto += 'Gatilho do campo EFA_CC corrigido.' +NL
Else
   cTexto += 'Nao encontrou o gatilho do campo EFA_CC.' +NL
EndIf
If SX7->(DbSeek("EFA_INSTFI")) 
   RecLock("SX7", .F.)
   SX7->X7_CHAVE := 'xFilial("SJ7")+M->EFA_INSTFI'
   SX7->(MsUnlock())
   cTexto += 'Gatilho do campo EFA_INSTFI corrigido.' +NL
Else
   cTexto += 'Nao encontrou o gatilho do campo EFA_INSTFI.' +NL
EndIf
If SX7->(DbSeek("EFA_TP_FIN")) 
   RecLock("SX7", .F.)
   SX7->X7_CHAVE := 'xFilial("EF7")+M->EFA_TP_FIN'
   SX7->(MsUnlock())
   cTexto += 'Gatilho do campo EFA_TP_FIN corrigido.' +NL
Else
   cTexto += 'Nao encontrou o gatilho do campo EFA_TP_FIN.' +NL
EndIf

Return cTexto                                       

*-----------------------------------*
Static Function UF043036()
*-----------------------------------*
Local cTexto := ''

SX1->(DBSETORDER(1))
SXB->(DBSETORDER(1))

lSX1 := SX1->(DBSEEK(AvKey("EFFPV1","X1_GRUPO")+AvKey("08","X1_ORDEM")))

IF SX1->(DBSEEK(AvKey("EFFPV1","X1_GRUPO")+AvKey("01","X1_ORDEM"))) .And. !lSX1
   RECLOCK("SX1", .F.)
   SX1->X1_VALID := "Empty(mv_par01) .OR. AvgExistCpo('EF1', 'E'+mv_par01)"
   SX1->(MSUNLOCK())
   cTexto += 'EFFPV101 alterado com sucesso' +NL
ELSE
   cTexto += 'EFFPV101 já estava atualizado na base' +NL
ENDIF

IF SX1->(DBSEEK(AvKey("EFFPV1","X1_GRUPO")+AvKey("06","X1_ORDEM"))) .And. !lSX1
   RECLOCK("SX1", .F.)
   SX1->X1_ORDEM   := "07"
   SX1->X1_VARIAVL := "MV_CH7"
   SX1->X1_VAR01   := "MV_PAR07"
   SX1->(MSUNLOCK())                            
   cTexto += 'EFFPV106 alterado com sucesso' +NL
ELSE
   cTexto += 'EFFPV106 já estava atualizado na base' +NL
ENDIF

IF SX1->(DBSEEK(AvKey("EFFPV1","X1_GRUPO")+AvKey("05","X1_ORDEM"))) .And. !lSX1
   RECLOCK("SX1", .F.)
   SX1->X1_ORDEM   := "06"
   SX1->X1_VARIAVL := "MV_CH6"
   SX1->X1_VAR01   := "MV_PAR06"
   SX1->(MSUNLOCK())     
   cTexto += 'EFFPV105 alterado com sucesso' +NL
ELSE
   cTexto += 'EFFPV105 já estava atualizado na base' +NL
ENDIF   

IF SX1->(DBSEEK(AvKey("EFFPV1","X1_GRUPO")+AvKey("07","X1_ORDEM"))) .And. !lSX1
   RECLOCK("SX1", .F.)
   SX1->X1_ORDEM   := "08"
   SX1->X1_VARIAVL := "MV_CH8"
   SX1->X1_VAR01   := "MV_PAR08"
   SX1->(MSUNLOCK())  
   cTexto += 'EFFPV107 alterado com sucesso' +NL
ELSE
   cTexto += 'EFFPV107 já estava atualizado na base' +NL
ENDIF   

IF SX1->(DBSEEK(AvKey("EFFPV1","X1_GRUPO")+AvKey("04","X1_ORDEM"))) .And. !lSX1
   RECLOCK("SX1", .F.)
   SX1->X1_ORDEM   := "05"
   SX1->X1_VARIAVL := "MV_CH5"
   SX1->X1_VAR01   := "MV_PAR05"
   SX1->X1_VALID   := 'Vazio() .or. ExistCpo("EF7", mv_par05)'
   SX1->X1_F3      := "EFA"
   SX1->(MSUNLOCK())
   cTexto += 'EFFPV104 alterado com sucesso' +NL
ENDIF

IF !lSX1    
   RECLOCK("SX1", .T.)
   SX1->X1_GRUPO   := "EFFPV1"
   SX1->X1_ORDEM   := "04"
   SX1->X1_PERGUNT := "Sequencia do Contrato"
   SX1->X1_VARIAVL := "MV_CH4"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 2
   SX1->X1_DECIMAL := 0
   SX1->X1_PRESEL  := 0
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "MV_PAR04"
   SX1->(MSUNLOCK())
   cTexto += 'EFFPV104 criado com sucesso' +NL
ELSE
   cTexto += 'EFFPV104 já consta na base e não precisa ser incluso novamente' + NL   
ENDIF   
   
IF SXB->(DBSEEK("EFA   40101"))
   RECLOCK("SXB", .F.)
   SXB->XB_CONTEM := 'IIF(Type("lEvCont")=="L" .And. lEvCont, IIF(EF7->EF7_TP_FIN=="I", "FIIM", "FIEX"), "")+EF7->EF7_FINANC'
   SXB->(MSUNLOCK())
ENDIF
IF SXB->(DBSEEK("EFA   40204"))
   RECLOCK("SXB", .F.)
   SXB->XB_CONTEM := 'IIF(Type("lEvCont")=="L" .And. lEvCont, IIF(EF7->EF7_TP_FIN=="I", "FIIM", "FIEX"), "")+EF7->EF7_FINANC'
   SXB->(MSUNLOCK())
ENDIF
IF SXB->(DBSEEK("EFA   501"))
   RECLOCK("SXB", .F.)
   SXB->XB_CONTEM := 'IIF(Type("lEvCont")=="L" .And. lEvCont, IIF(EF7->EF7_TP_FIN=="I", "FIIM", "FIEX"), "")+EF7->EF7_FINANC'
   SXB->(MSUNLOCK())
ENDIF
IF SXB->(DBSEEK("EFA   601"))
   RECLOCK("SXB", .F.)
   SXB->XB_CONTEM := 'IIF(Type("cFiltroF3Fin") == "C", EF7_TP_FIN $ cFiltroF3Fin, .T.)'
   SXB->(MSUNLOCK())
ENDIF

cTexto += "Consulta padrao EFA foi atualizada." + NL

Return cTexto
           
*------------------------*
Static Function UF043986()
*------------------------*
Local cTexto := ''

SX7->(DbSetOrder(1))

If SX7->(DbSeek("EF1_MODPAG"))
   RecLock("SX7", .F.)
   SX7->(DbDelete())
   SX7->(MsUnlock())
   cTexto += 'Gatilho do campo EF1_MODPAG foi removido com sucesso.' + NL
Else
   cTexto += 'Gatinho do campo EF1_MODPAG não encontrado para remoção.' + NL   
EndIf

SX3->(DbSetOrder(2))

If SX3->(DbSeek("EF1_MODPAG"))
   RecLock("SX3", .F.)
   SX3->X3_VALID := 'EX400VALID("EF1_MODPAG")'
   SX3->(MsUnlock())
   cTexto += 'Campo EF1_MODPAG foi atualizado com sucesso.' + NL
EndIf

Return cTexto

*------------------------*
Static Function UF044513()
*------------------------* 

Local i, j := 0
Local lOK          //Se já foi executado
Local aSXB := {}, aLinha := {}
Local cTexto := ""

SXB->(DbSetOrder(1))
SX3->(DbSetOrder(2))

lOK := SXB->(DbSeek("SWBINV"))

   If SXB->(DbSeek("SWB   "))
      //Copia para a memória a consulta SXB
      While !SXB->(Eof()) .And. Alltrim(SXB->XB_ALIAS) == "SWB"
         aLinha := {}
         
         If SXB->XB_TIPO == "5" .AND. SXB->XB_SEQ $ "01;03"
            SXB->(DbSkip())
            Loop
         EndIf
         
         For i := 1 To SXB->(FCount())
            aAdd(aLinha, SXB->(FIELDGET(I)) )
         Next
         
         aLinha[1] := "SWBINV"  //Alias da consulta nova
         
         If SXB->XB_TIPO == "5" .AND. SXB->XB_SEQ == "02"
            aLinha[SXB->( FIELDPOS("XB_SEQ") )] := "01"   //Acerto para tornar a sequencia 1
         EndIf
         
         aAdd(aSXB, aLinha)
         SXB->(DbSkip())
      EndDo   
   EndIf 
   
  //Cria a nova consulta     
   
If !SXB->(DbSeek("SWBINV"))
   For i := 1 To Len(aSXB)
      RecLock("SXB", .T.)
      For j := 1 To Len(aSXB[i])
         SXB->( FieldPut(j, aSXB[i,j]) )
      Next
      SXB->(MsUnlock())
   Next
   
   cTexto += 'Consulta SWBINV criada.' +NL
   Else
   cTexto += 'Consulta SWBINV já existe na base.' + NL
EndIf
   
   If SX3->(DbSeek("EF3_INVIMP"))
      RecLock("SX3", .F.)
      SX3->X3_F3 := "SWBINV"
      SX3->(MsUnlock())
      
      cTexto += 'Campo EF3_INVIMP atualizado.' +NL
   Else
      cTexto += 'ATENCAO: O campo EF3_INVIMP não está na base !!! Entre em contato com a Average !!!' +NL
   EndIf
   
Return cTexto

*------------------------*
Static Function UI038813()
*------------------------*
Local cTexto := ""

SY8->(DbSetOrder(1))

If SY8->(DbSeek(xFilial("SY8")+"A9"))
   RecLock("SY8",.F.)
   SY8->(DbDelete())
   SY8->(MsUnlock())
   cTexto += 'Tabela SY8 atualizada' + NL
Else
   cTexto += 'Tabela SY8 não encontrada na base' +NL  
EndIf

Return cTexto
        
*------------------------*
Static Function UI038656()
*------------------------*
Local cTexto := ''

Begin Sequence    

	DbSelectArea("SX7")
	SX7->(DbSetOrder(1))
	
	If SX7->(DbSeek("W4_REGIMP 001"))
		RecLock("SX7",.F.)
		SX7->X7_REGRA := "SY8->Y8_DES"
		SX7->(MsUnlock())
		cTexto += "Gatilho do campo W4_REGIMP atualizado."+NL
	Else
		cTexto += "O gatilho 001 do campo W4_REGIMP não está cadastrado na tabela SX7."+NL
	EndIf
	
End Sequence

Return cTexto 

*-------------------------*
Static Function UI039452()
*-------------------------*

Local cTexto := ''

SXB->( DbSetOrder(1) )

If SXB->( DbSeek("SY6   ") )
   If SXB->( DbSeek("SY6   "+"3"+"01"+"01") )
      RecLock( "SXB", .F.)
      SXB->XB_CONTEM := "01#AT130MAN('SY6',0,3)#AT130MAN('SY6',0,2)"
      SXB->( MsUnlock() )
      cTexto := "Consulta Padrao 'Condição de Pagamento Exp.' foi atualizada com sucesso."+NL
   EndIf
Else
   cTexto := "Atenção: consulta padrao 'Condição de Pagamento Exp.' não foi encontrada na base !!!"+NL
EndIf

If SXB->( DbSeek("Y6A   ") )
   If SXB->( DbSeek("Y6A   "+"3"+"01"+"01") )
      RecLock( "SXB", .F.)
      SXB->XB_CONTEM := "01#EA060MANUT('SY6',0,3)"
      SXB->( MsUnlock() )
      cTexto += "Consulta Padrao 'Condição de Pagamento Imp.' foi atualizada com sucesso."+NL
   EndIf
Else
   cTexto += "Atenção: consulta padrao 'Condição de Pagamento Imp.' não foi encontrada na base !!!"+NL
EndIf

Return cTexto                          

*------------------------*                           
Static Function UI043774()                            
*------------------------*                           
Local cTexto := ''                                   
                                                     
SXB->(DbSetOrder(1))                                 
                                                     
If SXB->(DbSeek("SWZ   3"))                          
   RecLock("SXB",.F.)                                
   SXB->(DbDelete())                                 
   SXB->(MsUnlock())                                 
   cTexto += "Dicionário SXB atualizado com sucesso." +NL
Else
   cTexto += "Dicionário SXB não existe na base." +NL  
EndIf                                                
                                                     
Return cTexto         

*------------------------*
Static Function UI043921()
*------------------------*
Local cTexto         := ''

Begin Sequence
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))

	If SX3->(DbSeek("WB_VM_OBS"))
		RecLock("SX3",.F.)
		SX3->X3_RELACAO := 'If(SELECT("TRB")>0,TRB->WB_VM_OBS,MSMM(SWB->WB_OBS,60))'
		SX3->(MsUnlock())
		cTexto := "Campo WB_VM_OBS atualizado." +NL
	Else
		cTexto := "ATENÇÃO: O campo WB_VM_OBS não está cadastrado no sistema" +NL
	EndIf

End Sequence

Return cTexto

*------------------------*
Static Function UI044496()
*------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("WN_FOB_R"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   //Criação de novo campo na tabela EES          
   
   aAdd(aSX3,{"SWN",;	                    //Arquivo
              "71",;						//Ordem
			  "WN_DESPICM",;				//Campo
			  "N",;			                //Tipo
		      15,;			                //Tamanho
			  2,;							//Decimal
			  "Vl Desp ICMS",;              //Titulo
			  "Vl Desp ICMS",;	            //Titulo SPA
			  "Vl Desp ICMS",;		        //Titulo ENG
			  "Valor da Despesa de ICMS ",;	//Descrição
			  "Valor da Despesa de ICMS ",; //Descrição SPA
			  "Valor da Despesa de ICMS ",;	//Descrição ENG
			  "@E 999,999,999,999.99",;		//Picture
			  "",;						    //Valid
			  cUsado,;					    //Usado
			  "",;						    //Relação
			  "",;						    //F3
			  1,;						    //Nível
			  cReserv,;					    //Reserv
			  "",;						    //Check
			  "",;						    //Trigger
			  "S",;						    //Proprietário
			  "N",;						    //Browse
			  "A",;						    //Visual
			  "R",;						    //Context
			  "",;						    //Obrigat
			  "",;						    //VldUser
			  "",;						    //cBox
			  "",;						    //cBox SPA
			  "",;						    //cBox ENG
			  "",;						    //PictVar
			  "",;						    //When
			  "",;						    //IniBrw
			  "",;						    //Sxg
			  "",;						    //Folder
			  "N"})						    //Pyme

   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !DbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 DbCommit()
			 MsUnlock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL 
   Else
      cTexto += 'Campo WN_DESPICM já existe na base'+NL  
   EndIf
End Sequence

Return cTexto       

*-----------------------------------*
Static Function UI045320()                  	
*-----------------------------------*

Local cTexto := ''

Begin Sequence
   DbSelectArea("SX7")
   SX7->(DbSetOrder(1))

   If SX7->(DbSeek("WB_NR_ROF "+"001"))
      RecLock("SX7",.F.)
      SX7->X7_REGRA := "IIf(Empty(M->WB_NR_ROF),CToD('  /  /  '),EF9->EF9_DT_ROF)"
      SX7->( MsUnlock() )
      cTexto := "Gatilho do Campo WB_NR_ROF foi atualizado com sucesso"+NL
   Else
      cTexto := "ATENÇÃO: O Gatilho do Campo WB_NR_ROF não está cadastrado no sistema"+NL
   EndIf
	
End Sequence

Return cTexto

*-------------------------*
Static Function UI050693()
*-------------------------*          

Local cTexto         := ''

Begin Sequence
	DbSelectArea("SX7")
	SX7->(DbSetOrder(1))
	
	If SX7->(DbSeek("A2_ID_FBFN"+"001"))
		RecLock("SX7",.F.)
		SX7->X7_REGRA := "Alltrim(M->A2_ID_FBFN)+Substr(SX5->X5_DESCRI,2)"
		SX7->(MsUnlock())
	    cTexto := "O gatilho 001 do campo A2_ID_FBFN foi atualizado com sucesso!" +NL
	Else
		cTexto := "O gatilho 001 do campo A2_ID_FBFN não está cadastrado na tabela SX7." +NL
	EndIf
	
End Sequence

Return cTexto  

*-------------------------*
Static Function UI045969()
*-------------------------*      

Local cTexto := ''

Begin Sequence
   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   If SX3->(DbSeek("W9_MOE_FOB"))
      RecLock("SX3",.F.)
      SX3->X3_F3 := "SYF"
      SX3->(MsUnlock())
      cTexto := "Campo W9_MOE_FOB foi atualizado com sucesso" +NL
   Else
      cTexto := "ATENÇÃO: O campo W9_MOE_FOB não está cadastrado no sistema" +NL
   EndIf 
   
End Sequence  
Return cTexto              

*-------------------------*
Static Function UE071974()
*-------------------------*
Local cTexto := ''

SXB->(DbSetOrder(1))    

If SXB->(DbSeek("AVE00840102"))
   RecLock("SXB", .F.)
   SXB->XB_CONTEM := "EE3_CARGO"
   SXB->(MsUnlock())
   cTexto += "Consulta padrao AVE008 foi atualizada." +NL
Else
   cTexto += "Consulta padrao AVE008 não encontrada." +NL
EndIf

Return cTexto  
*-------------------------*
Static Function UE072647()
*-------------------------*
Local nTam
Local cTexto := ""

SX3->(DbSetOrder(2))
nTam := Len(SX3->X3_CAMPO)
SX3->(DbSeek(IncSpace("EEM_TIPOCA", nTam, .F.)))
cUsado := SX3->X3_USADO
cReserv:= SX3->X3_RESERV

If SX3->(DbSeek(IncSpace("EEM_RIEXST", nTam, .F.)))
   SX3->(RecLock("SX3", .F.))
   SX3->X3_USADO := cUsado
   SX3->X3_RESERV:= cReserv
   SX3->(MsUnlock())
   cTexto += "O campo EEM_RIEXST foi atualizado com sucesso." +chr(13)+CHR(10)
Else
   cTexto += "O campo EEM_RIEXST não encontrado no dicionário de dados." +chr(13)+CHR(10)
EndIf
 

Return cTexto              
       
*-------------------------*
Static Function UI061022() 
*-------------------------*

//Campos
Local aSX3           := {}
Local aSX3Estrut     := {}
Local lSX3           := .F.

Local aSYO           := {}
Local aSYOEstrut     := {}
Local lSYO           := .F.

Local aSYN           := {}
Local aSYNEstrut     := {}
Local lSYN           := .F.

Local cReserv        := ""
Local cUsado         := ""

Local cAlias         := ""
Local cTexto         := ""

Local nI             := 0
Local i              := 0 
Local j              := 0 
//Local nPos           := 0

Begin Sequence
   
   //*** Controle interno de estrutura dos dicionários
   
   //Campos
   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
                  "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
                  "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}
   
     
   DbSelectArea("SX3") 
   SX3->(DbSetOrder(2))     
   
   //Não Obrigatorio
   If SX3->(MsSeek("EEC_PEDREF"))
      For nI := 1 To SX3->(FCount())
         If "X3_RESERV" $ SX3->(FieldName(nI))
            cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
         EndIf
         If "X3_USADO"  $ SX3->(FieldName(nI))
            cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
         EndIf
      Next
   EndIf
      
   //Estrutura SYO
   aSYOEstrut := {"YO_FILIAL", "YO_CAMPO", "YO_FASE", "YO_ORIGEM"}
   
   //Estrutura SYN
   aSYNEstrut := {"YN_FILIAL", "YN_ORIG", "YN_TITULO", "YN_PICT", "YN_SEQ", "YN_CAMPO", "YN_CTIPO", "YN_CTAMA", "YN_CTDECI", "YN_TOTAL", "YN_EDITPIC"}
      
   //***
         
   //*** Início da definição dos dados que serão incluídos

   //Criação dos Campos//
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"     ,"X3_DESCRIC"               ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE"             ,"X3_VALID"                           ,"X3_USADO"  ,"X3_RELACAO"        ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                          ,"X3_CBOXSPA"                      ,"X3_CBOXENG"                      ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   aAdd(aSX3,{ "SYL"        ,"17"       ,"YL_CAMBIO"  ,"C"       ,01           ,0            ,"Cambio"       ,"Cambio"       ,"Cambio"       ,"Mostra Parcelas de Cambio" ,"Mostra Parcelas de Cambio" ,"Mostra Parcelas de Cambio" , "@!"                    ,"Pertence("+CHR(34)+"12"+CHR(34)+")" ,cUsado      ,CHR(34)+"2"+CHR(34) ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Sim ; 2=Nao"                    ,"1=Si ; 2=No"                     ,"1=Yes ; 2=No"                    ,""           ,""        ,""          ,""          ,""          ,"N"      })
   
      
   //Tabela SYO
   //Inclusão
   //          "YO_FILIAL"   , "YO_CAMPO"   , "YO_FASE", "YO_ORIGEM"
   aAdd(aSYO, {xFilial("SYO"), "WKINVCAMB"  , "DI"     , "(SWB->WB_INVOICE)"                                                                     })
   aAdd(aSYO, {xFilial("SYO"), "WKCA_FORN"  , "DI"     , "(SWB->WB_FORN)"                                                                       })
   aAdd(aSYO, {xFilial("SYO"), "WKINCOTERM" , "DI"     , "BuscaTudo("+CHR(34)+"SW9"+CHR(34)+",SWB->WB_INVOICE," +CHR(34)+"W9_INCOTER"+CHR(34)+")"})    
   aAdd(aSYO, {xFilial("SYO"), "WKMOEDA"    , "DI"     , 'If(SYL->YL_CAMBIO == "1SY", BuscaTudo("SW9",SWB->WB_INVOICE,"W9_MOE_FOB"),SW2->W2_MOEDA)'})
   //aAdd(aSYO, {xFilial("SYO"), "WKMOEDA"    , "DI"     , "BuscaTudo("+CHR(34)+"SW9"+CHR(34)+",SWB->WB_INVOICE," +CHR(34)+"W9_MOE_FOB"+CHR(34)+")"})  

   //Alteração
   //          "YO_FILIAL" , "YO_CAMPO"  , "YO_FASE", "YO_ORIGEM"
   aAdd(aSYO, {xFilial("SYO"), "WKAPD_VEN" , "DI"       , "(SWB->WB_DT_VEN)"  })
   aAdd(aSYO, {xFilial("SYO"), "WKCA_DT"   , "DI"       , "(SWB->WB_CA_DT)"   })    
   aAdd(aSYO, {xFilial("SYO"), "WKCA_FOB"  , "DI"       , "(SWB->WB_FOBMOE)"  }) 

   //Tabela SYN
   //Inclusão
   //          "YN_FILIAL"   , "YN_ORIG"     , "YN_TITULO"          , "YN_PICT"  , "YN_SEQ"   , "YN_CAMPO"  , "YN_CTIPO", "YN_CTAMA" , "YN_CTDECI", "YN_TOTAL"  , "YN_EDITPIC"
   aAdd(aSYN, {xFilial("SYN"), "ItPendente"  , "Cambio-Fornecedor"  ,""          ,0           ,"WKCA_FORN"  ,"C"        ,6           ,0           ,.F.          ,.F.            })
   aAdd(aSYN, {xFilial("SYN"), "ItPendente"  , "Invoice Cambio"     ,""          ,0           ,"WKINVCAMB"  ,"C"        ,15          ,0           ,.F.          ,.F.            })
       
   //*** Gravação dos dados informados acima nos dicionários de dados
   
   ////////////////////////////////
   //Inicio da Gravação de Campos//
   ////////////////////////////////
   cAlias := ""
   
   ProcRegua(Len(aSX3))

   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
      If (lFound := !dbSeek(aSX3[i,3])) .Or. .T.
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         RecLock("SX3",lFound)
		 For j:=1 To Len(aSX3[i])
            If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != NIL
               FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
            EndIf
         Next j

         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i

   If lSX3
      cTexto += 'Foram incluídos campos nas seguintes tabelas: ' + cAlias + CHR(13) + CHR(10)
   EndIf
   
   ////////////////////////////////////
   //Inicio da Gravação da Tabela SYO//
   ////////////////////////////////////
   SX2->(DbSetOrder(1))
   If SX2->(DbSeek("SYO"))
      
      ChkFile("SYO")
      
      cAlias := ""   
   
      ProcRegua(Len(aSYO))
 
      DbSelectArea("SYO")
      SYO->(DbSetOrder(1))
     //CCH - 21/07/2008 - Acerta a base excluindo arquivos antigos existentes preparando para nova adição      
      For i:= 1 To Len(aSYO)
         If SYO->(DbSeek(xFilial("SYO")+aSYO[i,2]))
         RecLock("SYO",.F.)
   	     SYO->(DbDelete())
         SYO->(MsUnlock())
         EndIf      
      Next i          
      
      For i:= 1 To Len(aSYO)
         If (lFound := !dbSeek(xFilial("SYO")+aSYO[i,2])) .or. .T. 
            If !(aSYO[i,2]$cAlias)
               lSYO	:= .T.
               cAlias  += aSYO[i,2]+" / "
            EndIf
            RecLock("SYO",lFound)
		    For j:=1 To Len(aSYO[i])
               If !lFound
                  If FieldPos(aSYOEstrut[j])>0 .And. !Empty(aSYO[i,j])
                     FieldPut(FieldPos(aSYOEstrut[j]),aSYO[i,j])
                  EndIf
               Else
                  If FieldPos(aSYOEstrut[j])>0 .And. aSYO[i,j] != NIL
                     FieldPut(FieldPos(aSYOEstrut[j]),aSYO[i,j])
                  EndIf
               EndIf
            Next j

            dbCommit()
            MsUnLock()
            IncProc("Atualizando Dicionario de Dados...") 
         Endif
      Next i

      If lSYO
         cTexto += 'Foi carregado os seguinte campos para a tabela SYO: ' + cAlias + CHR(13) + CHR(10)
      EndIf
   EndIf
          
   ////////////////////////////////////
   //Inicio da Gravação da Tabela SYN//
   ////////////////////////////////////
   SX2->(DbSetOrder(1))
   If SX2->(DbSeek("SYO"))
      
      ChkFile("SYO")

      cAlias := ""   
   
      ProcRegua(Len(aSYN))

      DbSelectArea("SYN")
      SYN->(DbSetOrder(2))

      For i:= 1 To Len(aSYN)
         If (lFound := !dbSeek(aSYN[i,6])) .Or. .T.
            If !(aSYN[i,6]$cAlias)
               lSYN	:= .T.
               cAlias  += aSYN[i,6]+"/"
            EndIf
            RecLock("SYN",lFound)
		    For j:=1 To Len(aSYN[i])
               If !lFound
                  If FieldPos(aSYNEstrut[j])>0 .And. !Empty(aSYN[i,j])
                     FieldPut(FieldPos(aSYNEstrut[j]),aSYN[i,j])
                  EndIf
               Else
                  If FieldPos(aSYNEstrut[j])>0 .And. aSYN[i,j] != NIL
                     FieldPut(FieldPos(aSYNEstrut[j]),aSYN[i,j])
                  EndIf
               EndIf
            Next j

            dbCommit()
            MsUnLock()
            IncProc("Atualizando Dicionario de Dados...") //
         Endif
      Next i

      If lSYN
         cTexto += 'Foi carregado os seguinte campos para a tabela SYN: ' + cAlias + CHR(13) + CHR(10)
      EndIf
   EndIf
End Sequence

Return cTexto        

*-------------------------*
Static Function UI065929()
*-------------------------*

//Parâmetros
Local aSX6       := {}
Local aSX6Estrut := {}
Local lSX6       := .F.

Local cTexto     := ""   
Local i          := 0
Local j          := 0 

Begin Sequence
   
   //*** Controle interno de estrutura dos dicionários
   
   //Parâmetros
   aSX6Estrut:= { "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO"    ,"X6_DESCRIC" ,"X6_DSCSPA"  ,"X6_DSCENG"  ,"X6_DESC1"  ,"X6_DSCSPA1" ,"X6_DSCENG1" ,;
                  "X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"}  

   //***
         
   //*** Início da definição dos dados que serão incluídos

   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
 
   //Parametro para habilitar a integração com o Inttra
   //         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                     ,"X6_DESC1"         ,"X6_DSCSPA1"       ,"X6_DSCENG1"       ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD"        ,"X6_CONTSPA"        ,"X6_CONTENG"        ,"X6_PROPRI"   ,"X6_PYME"
   Aadd(aSX6,{ "  "       ,"MV_DTEMIS"  ,"C"       ,"Identifica qual campo ira atualizar a data de" ,"Identifica qual campo ira atualizar a data de" ,"Identifica qual campo ira atualizar a data de" ,"Variacao Cambial" ,"Variacao Cambial" ,"Variacao Cambial" ,""          ,""           ,""           ,"SW9->W9_DT_EMIS"   ,"SW9->W9_DT_EMIS"   ,"SW9->W9_DT_EMIS"   ,"S"           ,"N"      })   
   //*** Gravação dos dados informados acima nos dicionários de dados
   
  
   ////////////////////////////////////
   //Inicio da Gravação de Parâmetros//
   ////////////////////////////////////
   cAlias := ""   
   
   ProcRegua(Len(aSX6))

   DbSelectArea("SX6")
   SX6->(DbSetOrder(1))

   For i:= 1 To Len(aSX6)
      If !dbSeek(aSX6[i,1]+aSX6[i,2])
         If !(aSX6[i,2]$cAlias)
            lSX6	:= .T.
            cAlias  += aSX6[i,2]+" / "
         EndIf
         RecLock("SX6",.T.)
		 For j:=1 To Len(aSX6[i])
            If FieldPos(aSX6Estrut[j])>0 .And. aSX6[i,j] != NIL
               FieldPut(FieldPos(aSX6Estrut[j]),aSX6[i,j])
            EndIf
         Next j                                                    
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") 
      Endif
   Next i

   If lSX6
      cTexto += 'Foram incluídos os seguintes parâmetros : ' + cAlias + CHR(13) + CHR(10)
   EndIf

End Sequence

Return cTexto 

*-----------------------------------*
Static Function UF068784()
*-----------------------------------*
Local cTexto := ''
Local cUsado := ''

Begin Sequence
   DBSelectArea("SX3")
   SX3->(DBSETORDER(2))

   If SX3->( DBSeek("EEC_TOTPED") )
      cUsado  := SX3->X3_USADO
   EndIf                 
   
   If SX3->( DBSeek("EEC_DTEMBA") )
      RecLock("SX3",.F.)
      SX3->X3_USADO := cUsado
      SX3->( MSUnLock() )
      
      cTexto := "Usado do Campo EEC_DTEMBA foi atualizado com sucesso"+NL
   ELSE
      cTexto := "ATENÇÃO: O campo EEC_DTEMBA não está cadastrado no sistema"+NL
   ENDIF
	
End Sequence

Return cTexto           

*-------------------------*
Static Function UE059159()
*-------------------------*
Local aSX6           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX6	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criação de novo parâmetro no dicionário SX6
   aadd(aSX6,{	Space(2),; 			//Filial
		"MV_AVG0139",;	    //Variável
		"L",;				//Tipo
		"Define se o Valor do Desconto sera somado (.T.)",;
		"",;
		"",;
		"ou Subtraido (.F.) ao Preco",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"T",; //Valor Padrão
		"T",;
		"T",;
		"S",;
		"N"})

ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
            dbCommit()
        	MsUnLock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   Else
      cTexto += 'Parâmetros MV_AVG0139 já existe na base' + NL
   EndIf

End Sequence

Return cTexto     

*------------------------*
Static Function UE068482()
*------------------------*
//Índices
Local aSIX           := {}
Local aSIXEstrut     := {}
Local lSIX           := .F.

//Tabelas
Local aSX2           := {}
Local aSX2Estrut     := {}
Local lSX2           := .F.

//Campos
Local aSX3           := {}
Local aSX3Estrut     := {}
Local lSX3           := .F.

Local cNotReserv     := ""
Local cNotUsado      := ""
Local cFilReserv     := ""
Local cFilUsado      := ""
Local cReserv        := ""
Local cUsado         := ""

Local cAlias         := ""
Local cTexto         := ""

Local aHelp          := {}

Local nI             := 0
Local nPos           := 0
Local i              := 0
Local j              := 0

Begin Sequence
   
   //Índices
   aSIXEstrut := { "INDICE"   ,"ORDEM"     ,"CHAVE"     ,"DESCRICAO" ,"DESCSPA"   ,"DESCENG"   ,"PROPRI"    ,"F3"        ,"NICKNAME" ,;
                   "SHOWPESQ"}

   //Tabelas
   aSX2Estrut:= { "X2_CHAVE"  ,"X2_PATH"   ,"X2_ARQUIVO","X2_NOME"   ,"X2_NOMESPA","X2_NOMEENG","X2_ROTINA" ,"X2_MODO"   ,"X2_DELET" ,;
        	      "X2_TTS"    ,"X2_UNICO"  ,"X2_PYME"   ,"X2_MODULO" }
   
   //Campos
   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
                  "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
                  "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}
   
   //Utiliza o X3_RESERV e X3_USADO de campos padrão.
   DbSelectArea("SX3") 
   SX3->(DbSetOrder(2))     
   
   //Filial
   If SX3->(MsSeek("EXL_FILIAL"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cFilReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cFilUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf
   
   //Não Obrigatorio
   If SX3->(MsSeek("EEC_PEDREF"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf
   
   //Não Usado
   If SX3->(MsSeek("EXL_PREEMB"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cNotReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cNotUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf
   
aSX2 := {;
         {'EYW', '\DATA\                                  ', "EYW"+SM0->M0_CODIGO+"0" , 'CUSTO REALIZADO POR ITEM      ', 'CUSTO REALIZADO POR ITEM      ', 'CUSTO REALIZADO POR ITEM      ', '                                        ', 'E',              0, ' ', '                                                                                                                                                                                                                                                          ', ' ',              0};
}
aSIX := {;
         {'EYW', '1', 'EYW_FILIAL+EYW_PREEMB+EYW_SEQEMB+EYW_DESPES                                                                                                                     ', 'Embarque+Seq.Embarque+Despesa                                         ', 'Embarque+Seq.Embarque+Despesa                                         ', 'Embarque+Seq.Embarque+Despesa                                         ', ' ', '                                                                                                                                                                ', '          ', ' '},;
         {'EYW', '2', 'EYW_FILIAL+EYW_PREEMB+EYW_DESPES                                                                                                                                ', 'Embarque+Despesa                                                      ', 'Embarque+Despesa                                                      ', 'Embarque+Despesa                                                      ', ' ', '                                                                                                                                                                ', '          ', ' '};
}
aSX3 := {;
         {'EYW', '01', 'EYW_FILIAL', 'C',               2,              0, 'Filial      ', 'Sucursal    ', 'Branch      ', 'Filial do Sistema        ', 'Sucursal                 ', 'Branch of the System     ', '@!                                           ', '                                                                                                                                ', cFilUsado,'                                                                                                                                ', '      ',               1, cFilReserv,' ', ' ', 'U', 'N', ' ', ' ', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '02', 'EYW_PREEMB', 'C',               20,              0, 'Embarque    ', 'Embarque    ', 'Embarque    ', 'Codigo do Embarque       ', 'Codigo do Embarque       ', 'Codigo do Embarque       ', '@!                                           ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '03', 'EYW_SEQEMB', 'C',               6,              0, 'Seq.Embarque', 'Seq.Embarque', 'Seq.Embarque', 'Sequencia do Embarque    ', 'Sequencia do Embarque    ', 'Sequencia do Embarque    ', '@R !!!!!!!!!!                                ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '04', 'EYW_DESPES', 'C',               3,              0, 'Despesa     ', 'Despesa     ', 'Despesa     ', 'Codigo da despesa        ', 'Codigo da despesa        ', 'Codigo da despesa        ', '999                                          ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '05', 'EYW_DESCR ', 'C',               60,              0, 'Desc.Despesa', 'Desc.Despesa', 'Desc.Despesa', 'Descricao da Despesa     ', 'Descricao da Despesa     ', 'Descricao da Despesa     ', '                                             ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '06', 'EYW_VALOR ', 'N',               17,               4, 'Valor       ', 'Valor       ', 'Valor       ', 'Valor da Despesa         ', 'Valor da Despesa         ', 'Valor da Despesa         ', '@E 9,999,999.9999                            ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '07', 'EYW_MOEDA ', 'C',               3,              0, 'Moeda       ', 'Moeda       ', 'Moeda       ', 'Moeda                    ', 'Moeda                    ', 'Moeda                    ', '@!                                           ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '08', 'EYW_TAXA  ', 'N',               7,               4, 'Taxa        ', 'Taxa        ', 'Taxa        ', 'Taxa                     ', 'Taxa                     ', 'Taxa                     ', '@E 99,9999                                   ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '09', 'EYW_DTTAXA', 'D',               8,              0, 'Data da Taxa', 'Data da Taxa', 'Data da Taxa', 'Data da Taxa             ', 'Data da Taxa             ', 'Data da Taxa             ', '@D                                           ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '};
}

   /////////////////////////////////
   //Inicio da Gravação de Indices//
   /////////////////////////////////
   cAlias := ""

   ProcRegua(Len(aSIX))

   DbSelectArea("SIX")
   SIX->(DbSetOrder(1))

   For i:= 1 To Len(aSIX)
      If !dbSeek(aSIX[i,1]+aSIX[i,2])
         If !(aSIX[i,1]$cAlias)
            lSIX	:= .T.
            cAlias  += aSIX[i,1]+"/"
         EndIf
         RecLock("SIX",.T.)
		 For j:=1 To Len(aSIX[i])
            If FieldPos(aSIXEstrut[j])>0 .And. aSIX[i,j] != NIL
               FieldPut(FieldPos(aSIXEstrut[j]),aSIX[i,j])
            EndIf
         Next j
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...")
      Endif
   Next i

   If lSIX
      cTexto += "Foram incluídos índices para as seguintes tabelas: " + cAlias + CHR(13) + CHR(10)
   Else
      ctexto += "Índices EYW já constam na base" + NL   
   EndIf


   /////////////////////////////////
   //Inicio da Gravação de Tabelas//
   /////////////////////////////////
   cAlias := ""   

   ProcRegua(Len(aSX2))

   DbSelectArea("SX2")
   SX2->(DbSetOrder(1))

   For i:= 1 To Len(aSX2)
      If !dbSeek(aSX2[i,1])
         If !(aSX2[i,1]$cAlias)
            lSX2	:= .T.
            cAlias  += aSX2[i,1]+"/"
         EndIf
         RecLock("SX2",.T.)
		 For j:=1 To Len(aSX2[i])
            If FieldPos(aSX2Estrut[j])>0 .And. aSX2[i,j] != NIL
               FieldPut(FieldPos(aSX2Estrut[j]),aSX2[i,j])
            EndIf
         Next j
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i

   If lSX2
      cTexto += "Foram incluídas as seguintes tabelas : " + cAlias + CHR(13) + CHR(10)
   Else
      cTexto += "Tabelas já existem na base e não precisam de nova atualização" + NL   
   EndIf

   ////////////////////////////////
   //Inicio da Gravação de Campos//
   ////////////////////////////////
   cAlias := ""   
   
   ProcRegua(Len(aSX3))

   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
      If !dbSeek(aSX3[i,3])
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         RecLock("SX3",.T.)
		 For j:=1 To Len(aSX3[i])
            If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != NIL
              
               FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
            EndIf
         Next j
         
         nPos := aScan(aHelp,{|e| e[1] == aSX3[i,3]})
         If nPos > 0
            PutHelp("P"+aHelp[nPos][1],aHelp[nPos][2],aHelp[nPos][2],aHelp[nPos][2],.T.)
         EndIf
         
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") 
      Endif
   Next i

   If lSX3
      cTexto += "Foram incluídos campos nas seguintes tabelas: " + cAlias + CHR(13) + CHR(10)
   Else
      cTexto += "Campos já existem na base" + NL   
   EndIf

End Sequence

Return cTexto   

*-------------------------*
Static Function UE074628()
*-------------------------*
Local cTexto         := ''     
Local lOk := .T.

SXB->(dbSetOrder(1))
SX3->(DBSETORDER(2))

Begin Sequence
  
   If lOk
      IF !SXB->(DBSEEK("YD1"+Space(3)+"1"+"01"+"DB"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "YD1" 
         SXB->XB_TIPO    := "1" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "DB"
         SXB->XB_DESCRI  := "NCM" 
         SXB->XB_DESCSPA := "NCM"
         SXB->XB_DESCENG := "NCM"
         SXB->XB_CONTEM  := "SYD"         
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
         Break
      ENDIF
   
      IF !SXB->(DBSEEK("YD1"+Space(3)+"2"+"01"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "YD1"
         SXB->XB_TIPO    := "2" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "01"   
         SXB->XB_DESCRI  := "Codigo" 
         SXB->XB_DESCSPA := "Codigo"
         SXB->XB_DESCENG := "Codigo"
         SXB->XB_CONTEM  := ""
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
         Break
      ENDIF
      
      IF !SXB->(DBSEEK("YD1"+Space(3)+"2"+"02"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "YD1"
         SXB->XB_TIPO    := "2" 
         SXB->XB_SEQ     := "02"
         SXB->XB_COLUNA  := "02"  
         SXB->XB_DESCRI  := "Descricao" 
         SXB->XB_DESCSPA := "Descricao"
         SXB->XB_DESCENG := "Descricao"
         SXB->XB_CONTEM  := ""
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
         Break
      ENDIF
      
      IF !SXB->(DBSEEK("YD1"+Space(3)+"4"+"01"+"01"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "YD1"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "01"     
         SXB->XB_DESCRI  := "Codigo" 
         SXB->XB_DESCSPA := "Codigo"
         SXB->XB_DESCENG := "Codigo"
         SXB->XB_CONTEM  := "YD_TEC"
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
         Break
      ENDIF                       
      
      IF !SXB->(DBSEEK("YD1"+Space(3)+"4"+"01"+"02"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "YD1"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "02"        
         SXB->XB_DESCRI  := "Descricao" 
         SXB->XB_DESCSPA := "Descricao"
         SXB->XB_DESCENG := "Descricao"
         SXB->XB_CONTEM  := "YD_DESC_P"
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
         Break
      ENDIF                       
      
      IF !SXB->(DBSEEK("YD1"+Space(3)+"4"+"01"+"03"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "YD1"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "03"       
         SXB->XB_DESCRI  := "EX-NCM" 
         SXB->XB_DESCSPA := "EX-NCM" 
         SXB->XB_DESCENG := "EX-NCM" 
         SXB->XB_CONTEM  := "YD_EX_NCM"
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
         Break
      ENDIF                       
      
      IF !SXB->(DBSEEK("YD1"+Space(3)+"4"+"01"+"04"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "YD1"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := "04"     
         SXB->XB_DESCRI  := "EX-NBM" 
         SXB->XB_DESCSPA := "EX-NBM" 
         SXB->XB_DESCENG := "EX-NBM" 
         SXB->XB_CONTEM  := "YD_EX_NBM"
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
         Break
      ENDIF
      
      IF !SXB->(DBSEEK("YD1"+Space(3)+"4"+"02"+"01"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "YD1"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "02"
         SXB->XB_COLUNA  := "01"       
         SXB->XB_DESCRI  := "Descricao" 
         SXB->XB_DESCSPA := "Descricao"
         SXB->XB_DESCENG := "Descricao"
         SXB->XB_CONTEM  := "YD_DESC_P"
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
         Break
      ENDIF                       
      
      IF !SXB->(DBSEEK("YD1"+Space(3)+"4"+"02"+"02"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "YD1"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "02"
         SXB->XB_COLUNA  := "02"       
         SXB->XB_DESCRI  := "Codigo" 
         SXB->XB_DESCSPA := "Codigo" 
         SXB->XB_DESCENG := "Codigo" 
         SXB->XB_CONTEM  := "YD_TEC"
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
         Break
      ENDIF                       
      
      IF !SXB->(DBSEEK("YD1"+Space(3)+"4"+"02"+"03"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "YD1"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "02"
         SXB->XB_COLUNA  := "03"     
         SXB->XB_DESCRI  := "EX-NCM" 
         SXB->XB_DESCSPA := "EX-NCM" 
         SXB->XB_DESCENG := "EX-NCM" 
         SXB->XB_CONTEM  := "YD_EX_NCM"
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
         Break
      ENDIF                       
      
      IF !SXB->(DBSEEK("YD1"+Space(3)+"4"+"02"+"04"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "YD1"
         SXB->XB_TIPO    := "4" 
         SXB->XB_SEQ     := "02"
         SXB->XB_COLUNA  := "04"
         SXB->XB_DESCRI  := "EX-NBM" 
         SXB->XB_DESCSPA := "EX-NBM" 
         SXB->XB_DESCENG := "EX-NBM" 
         SXB->XB_CONTEM  := "YD_EX_NBM"
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
         Break
      ENDIF
   
      IF !SXB->(DBSEEK("YD1"+Space(3)+"5"+"01"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "YD1"
         SXB->XB_TIPO    := "5" 
         SXB->XB_SEQ     := "01"
         SXB->XB_CONTEM  := "SYD->YD_TEC" 
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
         Break
      ENDIF
   EndIf
   
   If lOk
      cTexto += "A Consulta padrao YD1 foi gravada com sucesso!"  + CHR(13)+CHR(10)
   Else
      cTexto += "A Consulta padrao YD1 não foi gravada!" + CHR(13)+CHR(10)
   EndIf          

   IF SX3->(DBSEEK("EE8_POSIPI")) .AND. SXB->(DBSEEK("YD1"))
      RecLock("SX3", .F.)
      SX3->X3_F3 := "YD1"
      SX3->(MSUNLOCK())
      
      cTexto += 'Campo EE8_POSIPI atualizado.' + CHR(13)+CHR(10)
   ELSE
      cTexto += 'ATENCAO: O campo EE8_POSIPI não está na base !!! Entre em contato com a Average !!!' + CHR(13)+CHR(10)
   ENDIF
   
End Sequence

Return cTexto      
*-------------------------*              
Static Function UI700033()
*-------------------------*
Local cTexto := ''

SX7->(DBSETORDER(1))

IF SX7->(DBSEEK("W2_COND_PA"))
   RECLOCK("SX7", .F.)
   SX7->(DBDELETE())
   SX7->(MSUNLOCK())
   cTexto := 'Gatilho do campo W2_COND_PA foi removido com sucesso.' +NL
ENDIF

Return cTexto  
*-------------------------*
Static Function UI073783()
*-------------------------*

Local cTexto := ''

SX6->(DbSetOrder(1))

If !SX6->( DbSeek(xFilial()+"MV_AVG0152") )
   RecLock("SX6",.T.)
   SX6->X6_FIL     := "  "
   SX6->X6_VAR     := "MV_AVG0152"
   SX6->X6_TIPO    := "N"
   SX6->X6_DESCRIC := "Tamanho da altura do .JPG gerado função AVPRINTE "
   SX6->X6_DSCSPA  := "Tamanho da altura do .JPG gerado função AVPRINTE "
   SX6->X6_DSCENG  := "Tamanho da altura do .JPG gerado função AVPRINTE "
   SX6->X6_DESC1   := ""
   SX6->X6_DSCSPA1 := ""
   SX6->X6_DSCENG1 := ""
   SX6->X6_DESC2   := ""
   SX6->X6_DSCSPA2 := ""
   SX6->X6_DSCENG2 := ""
   SX6->X6_CONTEUD := "0"
   SX6->X6_CONTSPA := "0"
   SX6->X6_CONTENG := "0"
   SX6->X6_PROPRI  := "S"
   SX6->X6_PYME    := "N"
   cTexto += "Parâmetro MV_AVG0152 adicionado." + CHR(13)+CHR(10)
Else
   cTexto += "Parâmetro MV_AVG0152 já existe." + CHR(13)+CHR(10)
EndIf 

If !SX6->( DbSeek(xFilial()+"MV_AVG0153") )
   RecLock("SX6",.T.)
   SX6->X6_FIL     := "  "
   SX6->X6_VAR     := "MV_AVG0153"
   SX6->X6_TIPO    := "N"
   SX6->X6_DESCRIC := "Tamanho da altura do .JPG gerado função AVPRINTE "
   SX6->X6_DSCSPA  := "Tamanho da altura do .JPG gerado função AVPRINTE "
   SX6->X6_DSCENG  := "Tamanho da altura do .JPG gerado função AVPRINTE "
   SX6->X6_DESC1   := ""
   SX6->X6_DSCSPA1 := ""
   SX6->X6_DSCENG1 := ""
   SX6->X6_DESC2   := ""
   SX6->X6_DSCSPA2 := ""
   SX6->X6_DSCENG2 := ""
   SX6->X6_CONTEUD := "0"
   SX6->X6_CONTSPA := "0"
   SX6->X6_CONTENG := "0"
   SX6->X6_PROPRI  := "S"
   SX6->X6_PYME    := "N"
   cTexto += "Parâmetro MV_AVG0153 adicionado." + CHR(13)+CHR(10)
Else
   cTexto += "Parâmetro MV_AVG0153 já existe." + CHR(13)+CHR(10)
EndIf

Return cTexto       

*-----------------------------------*
Static Function UC074398()
*-----------------------------------*
Local cTexto := ''

   SX1->(DbSetOrder(1))
   lSX1:= SX1->(DbSeek(IncSpace("ECOMV1", Len(X1_GRUPO),.F.)+"05"))
   IF lSX1
      RecLock("SX1",.F.)
      X1_DEF04:="4 - Financ. Exp."	
      X1_DEFSPA4:="4 - Financ. Exp."	
      X1_DEFENG4:="4 - Exp. Financ."	
      SX1->( MsUnlock() )
      cTexto += "Dicionário SX1, Grupo ECOMV1, Ordem 05, foi atualizado com sucesso" +chr(13)+CHR(10)
   EndIf  
   
Return cTexto          

*-----------------------------------*
Static Function UF071111()
*-----------------------------------*
Local i,j        := 0    
Local aSX7       := {}
Local aSX7Estrut := {}                      
Local cTexto     := ''  
Local lSX7		 := .F.

Begin Sequence

SX3->(DbSetOrder(2))
//Alteração dos campos EF1_EXPORT e EF1_LOJA no SX3
   If SX3->(DBSeek("EF1_EXPORT"))  
      RecLock("SX3",.F.)
      SX3->X3_VALID := 'ExistCpo("SA2",M->EF1_EXPORT)'
      SX3->(MSUnLock())
      cTexto += "Campo EF1_EXPORT foi atualizado com sucesso."+CHR(13)+CHR(10)
   EndIf
                             
   If SX3->(DBSeek("EF1_LOJA"))  
      RecLock("SX3",.F.)
      SX3->X3_RELACAO := ""
      SX3->(MSUnLock())
      cTexto += "Campo EF1_LOJA foi atualizado com sucesso."+CHR(13)+CHR(10)
   EndIf                                          
   
//Inclusão de novo gatilho para o campo EF1_EXPORT   
   aSX7Estrut:= { "X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE",;
         	      "X7_CONDIC","X7_PROPRI"} 
         	      
   SX7->(DbSetOrder(1))      	      
         	      
   If !SX7->(DbSeek("EF1_EXPORT"+"002"))         	      

   Aadd(aSX7,{"EF1_EXPORT",;                               //CAMPO
              "002",;		            			       //SEQUENCIA
			  'IF(EMPTY(M->EF1_EXPORT),"",SA2->A2_LOJA)',; //REGRA
			  "EF1_LOJA",;   		                       //CONTRA-DOMINIO
		      "P",;			                               //TIPO
			  "S",;							               //SEEK
			  "SA2",;                                      //ALIAS
			  1,;	                                       //ORDEM
			  'xFilial("SA2")+M->EF1_EXPORT',;             //CHAVE
			  "",;                                         //CONDIÇÂO
			  "S"})                                        //PROPRI                    
         
   ProcRegua(Len(aSX7))

   SX7->(DbSetOrder(1))	

   For i:= 1 To Len(aSX7)
       If !Empty(aSX7[i][1])
		  If SX7->(dbSeek(aSX7[i,1]))
		     lSX7	:= .T.
			 RecLock("SX7",.T.)
			 For j:=1 To Len(aSX7[i])
				 If FieldPos(aSX7Estrut[j])>0 .And. aSX7[i,j] != NIL
					FieldPut(FieldPos(aSX7Estrut[j]),aSX7[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Gatilhos...") //
		  Endif
	   EndIf
   Next i
      
      cTexto += "Gatilho sequência 002 do campo EF1_EXPORT criado com sucesso."+CHR(13)+CHR(10)
   Else 
      cTexto += "Gatilho sequência 002 do campo EF1_EXPORT já existe na base."+CHR(13)+CHR(10)			  
   EndIf   

End Sequence

Return cTexto

*--------------------------------*
Static Function UI700152()
*--------------------------------*
Local cTexto         := ''     

SXB->(dbSetOrder(1))

If SXB->(DbSeek("EDP   501"))
   RECLOCK("SXB", .F.)
   SXB->XB_CONTEM := "cProcSXB"
   SXB->(MSUNLOCK())
EndIf

cTexto += "Consulta padrao EDP foi atualizada."+NL

Return cTexto                     

*--------------------------------*
Static Function UF700819()
*--------------------------------*
Local cTexto := ''
Local lOk    := .T.

SXB->(dbSetOrder(1))

Begin Sequence

   If lOk
      IF !SXB->(DBSEEK("EF2"+Space(3)+"6"))
         RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := "EF2"
         SXB->XB_TIPO    := "6"
         SXB->XB_SEQ     := "01"
         SXB->XB_COLUNA  := ""
         SXB->XB_DESCRI  := ""
         SXB->XB_DESCSPA := ""
         SXB->XB_DESCENG := ""
         SXB->XB_CONTEM  := 'Empty(EF1->EF1_DT_ENC) .And. EF1->EF1_TPMODU=="E"'
         SXB->(MSUNLOCK())
         lOk := .T.
      Else
         lOk := .F.
      EndIf           
   EndIf   
      
   If lOk
      cTexto := "Filtro da Consulta Padrão EF2 criado com Sucesso"+CHR(13)+CHR(10) 
   Else
      cTexto := "Filtro da Consulta Padrão EF2 já existe na base"+CHR(13)+CHR(10)    
   EndIf
   
End Sequence

Return cTexto             
*--------------------------*
Static Function UI700931()       
*--------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))
   If SX3->(MsSeek("WP_RET_ORI"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
	        cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next  
   EndIf
   
   //Criacao de novo campo na tabela SW3
   Aadd(aSX3,{"SWP",;	                                                //Arquivo
              "47",;					                                //Ordem
			  "WP_PAISORI",;                                            //Campo
			  "C",;			                                            //Tipo
		      3,;			                                            //Tamanho
			  0,;							                            //Decimal
			  "País Origem",;                                           //Titulo
			  "País Origem",;	                                        //Titulo SPA
			  "País Origem",;		                                    //Titulo ENG
			  "País Origem",;     	                                    //Descricao
			  "País Origem",;                                           //Descricao SPA
			  "País Origem",;     	                                    //Descricao ENG
			  "@!",;					                                //Picture
              "",; 	                                                    //VALID
			  cUsado,;					                                //USADO
			  "",;						                                //RELACAO
			  "SYA",;				                                        //F3
			  1,;						                                //NIVEL
			  cReserv,;					                                //RESERV
			  "",;						                                //CHECK
			  "",;						                                //TRIGGER
			  "S",;						                                //PROPRI
			  "S",;						                                //BROWSE
			  "A",;						                                //VISUAL
			  "R",;					                                	//CONTEXT
			  "",;						                                //OBRIGAT
			  "",;					                                	//VLDUSER
			  "",;					                                	//CBOX
			  "",;					                                	//CBOX SPA
			  "",;					                                	//CBOX ENG
			  "",;					                                	//PICTVAR
			  "",;                   	                                //WHEN
			  "",;					                                	//INIBRW
			  "",;					                                	//SXG
			  "",;					                                	//FOLDER			
			  "N"})					                                	//PYME

   ProcRegua(Len(aSX3))                    
   
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !SX3->(DbSeek(IncSpace(aSX3[i][3], 10, .F.)))
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If !Empty(cAlias)
      cTexto += 'Campo WP_PAISORI criado com Sucesso'+CHR(13)+CHR(10)
   Else
      cTexto += 'Campo WP_PAISORI já existe na base'+CHR(13)+CHR(10)   
   EndIf
     
End Sequence

Return cTexto  

*------------------------*
Static Function UE701607()
*------------------------*
Local cAlias         := ""
Local cTexto         := ""

Local aSXBEstrut     := {}
Local aSXB           := {}

Local lSXB           := .F.

Local i              := 0
Local j              := 0

Begin Sequence

   //Consulta Padrão.
   aSXBEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

   aAdd(aSXB,{"EECNF",;           //XB_ALIAS                       
              "1",;               //XB_TIPO                   
              "01",;              //XB_SEQ
              "DB",;              //XB_COLUNA                  
              "NF do Embarque",;  //XB_DESCRI                                       
              "NF do Embarque",;  //XB_DESCSPA                                       
              "NF do Embarque",;  //XB_DESCENG                                     
              "EEM"})             //XB_CONTEM                            

   aAdd(aSXB,{"EECNF",;                 //XB_ALIAS                       
              "2",;                     //XB_TIPO                   
              "01",;                    //XB_SEQ
              "01",;                    //XB_COLUNA                  
              "Embarque + Tipo Cada",;  //XB_DESCRI                                       
              "Embarque + Tipo Regi",;  //XB_DESCSPA                                       
              "Shipment + Register",;   //XB_DESCENG                                     
              ""})                      //XB_CONTEM                            

   aAdd(aSXB,{"EECNF",;                 //XB_ALIAS                       
              "4",;                     //XB_TIPO                   
              "01",;                    //XB_SEQ
              "01",;                    //XB_COLUNA                  
              "Nota Fiscal",;           //XB_DESCRI                                       
              "Factura",;               //XB_DESCSPA                                       
              "Invoice",;               //XB_DESCENG                                     
              "EEM_NRNF"})              //XB_CONTEM                            

   aAdd(aSXB,{"EECNF",;                 //XB_ALIAS                       
              "4",;                     //XB_TIPO                   
              "01",;                    //XB_SEQ
              "02",;                    //XB_COLUNA                  
              "Serie",;                 //XB_DESCRI                                       
              "Serie",;                 //XB_DESCSPA                                       
              "Series",;                //XB_DESCENG                                     
              "EEM_SERIE"})             //XB_CONTEM                            

   aAdd(aSXB,{"EECNF",;                 //XB_ALIAS                       
              "4",;                     //XB_TIPO                   
              "01",;                    //XB_SEQ
              "03",;                    //XB_COLUNA                  
              "Data da N.F.",;          //XB_DESCRI                                       
              "Fecha Fact.",;           //XB_DESCSPA                                       
              "Invoice Date",;          //XB_DESCENG                                     
              "EEM_DTNF"})              //XB_CONTEM                            

   aAdd(aSXB,{"EECNF",;                 //XB_ALIAS                       
              "5",;                     //XB_TIPO                   
              "01",;                    //XB_SEQ
              "",;                      //XB_COLUNA                  
              "",;                      //XB_DESCRI                                       
              "",;                      //XB_DESCSPA                                       
              "",;                      //XB_DESCENG                                     
              "EEM->EEM_NRNF"})         //XB_CONTEM                            

   aAdd(aSXB,{"EECNF",;                             //XB_ALIAS                       
              "6",;                                 //XB_TIPO                   
              "01",;                                //XB_SEQ
              "",;                                  //XB_COLUNA                  
              "",;                                  //XB_DESCRI                                       
              "",;                                  //XB_DESCSPA                                       
              "",;                                  //XB_DESCENG                                     
              "EEM->EEM_PREEMB == M->EEC_PREEMB"})  //XB_CONTEM                            
   
   //////////////////////////////////////////
   //Inicio da Gravação de Consultas Padrão//
   //////////////////////////////////////////
   cAlias := ""

   ProcRegua(Len(aSXB))

   DbSelectArea("SXB")
   SXB->(DbSetOrder(1))

   For i:= 1 To Len(aSXB)
      If !dbSeek(IncSpace(aSXB[i,1],6,.F.)+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
         If !(aSXB[i,1]$cAlias)
            lSXB	:= .T.
            cAlias  += aSXB[i,1]+"/"
         EndIf
         RecLock("SXB",.T.)
		 For j:=1 To Len(aSXB[i])
            If FieldPos(aSXBEstrut[j])>0 .And. aSXB[i,j] != NIL
               FieldPut(FieldPos(aSXBEstrut[j]),aSXB[i,j])
            EndIf
         Next j
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...")
      Endif
   Next i

   If lSXB
      cTexto += "Foram incluídos gatilhos para os campos: " + cAlias + CHR(13) + CHR(10)
   EndIf

End Sequence

Return cTexto

*------------------------*
Static Function UE701163()
*------------------------*
//Parâmetros
Local aSX6           := {}
Local aSX6Estrut     := {}
Local lSX6           := .F.

Local cAlias         := ""
Local cTexto         := ""

Local i              := 0
Local j              := 0

Begin Sequence
   
   //Parâmetros
   aSX6Estrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
                  "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criacao de novo parâmetro no dicionário SX6
   aAdd(aSX6,{Space(2),; 			//Filial
	         "MV_AVG0140",;  	    //Variavel
    		 "C",;			    	//Tipo
		     "Imprime o Importador (I) ou o Consignatario (C) ",;
		     "",;
        	 "",;
		     "no R.E.(Registro de Exportacao)",;
		     "",;
		     "",;
		     "",;
		     "",;
		     "",;
		     "I",; //Valor Padrão
	 	     "I",;
		     "I",;
		     "S",;
		     "N"})
    
   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
		  Else        
		    lSX6	:= .F.
		  Endif  
		  If !(aSX6[i,2]$cAlias)
			cAlias += aSX6[i,2]+"/"
		  EndIf
		  RecLock("SX6",lSX6)
		  For j:=1 To Len(aSX6[i])
		     If !Empty(FieldName(FieldPos(aSX6Estrut[j])))
			    FieldPut(FieldPos(aSX6Estrut[j]),aSX6[i,j])
			 EndIf
		  Next j
          dbCommit()
          MsUnLock()
		  IncProc("Atualizando Parametros...")
	  EndIf
   Next i

   If lSX6
      cTexto += 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   Else
      cTexto += 'Parâmetro MV_AVG0140 já existem na base: ' +NL   
   EndIf
    
End Sequence

Return cTexto   

*---------------------------*
Static Function UI701683()
*---------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI
Local lSix           := .F.
Local aSix           := {}
Local lDelInd        := .F.

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))
   If SX3->(MsSeek("Y7_REG_TOT"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
	        cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next  
   EndIf
   
   //Criacao de novo campo na tabela SW3
   Aadd(aSX3,{"SY7",;	                                                //Arquivo
              "09",;					                                //Ordem
			  "Y7_PO_NUM",;                                            //Campo
			  "C",;			                                            //Tipo
		      15,;			                                            //Tamanho
			  0,;							                            //Decimal
			  "No. P.O",;                                               //Titulo
			  "Num. P.O",;	                                            //Titulo SPA
			  "P.O Number",;		                                    //Titulo ENG
			  "No. P.O",;     	                                        //Descricao
			  "Num. P.O",;                                              //Descricao SPA
			  "Purchase Order",;     	                                //Descricao ENG
			  "@!",;					                                //Picture
              "",; 	                                                    //VALID
			  cUsado,;					                                //USADO
			  "",;						                                //RELACAO
			  "",;				                                        //F3
			  1,;						                                //NIVEL
			  cReserv,;					                                //RESERV
			  "",;						                                //CHECK
			  "",;						                                //TRIGGER
			  "",;						                                //PROPRI
			  "N",;						                                //BROWSE
			  "",;						                                //VISUAL
			  "",;					                                	//CONTEXT
			  "",;						                                //OBRIGAT
			  "",;					                                	//VLDUSER
			  "",;					                                	//CBOX
			  "",;					                                	//CBOX SPA
			  "",;					                                	//CBOX ENG
			  "",;					                                	//PICTVAR
			  "",;                   	                                //WHEN
			  "",;					                                	//INIBRW
			  "",;					                                	//SXG
			  "",;					                                	//FOLDER			
			  "N"})					                                	//PYME

   ProcRegua(Len(aSX3))                    
   
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !SX3->(DbSeek(IncSpace(aSX3[i][3], 10, .F.)))
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If !Empty(cAlias)
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
   EndIf
     
   aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

   aadd(aSIX,{"SY7",;                     //Indice
		"4",;                             //Ordem
		"Y7_FILIAL+Y7_POGI+Y7_PO_NUM",;  //Chave
		"Tipo Mensag. + PO",;            //Descicao Port.
		"Tipo Mensaje + PO",;			 //Descicao Spa.
		"Message Type + PO",;			 //Descicao Eng.
		"S",; 					         //Proprietario
		"",;  					         //F3
		"",;  					        //NickName
		"S"}) 					        //ShowPesq

   ProcRegua(Len(aSIX))

   DbSelectArea("SIX")
   SIX->(DbSetOrder(1))	

   For i:= 1 To Len(aSIX)
	   If !Empty(aSIX[i,1])
		   If !MsSeek(aSIX[i,1]+aSIX[i,2])
			   RecLock("SIX",.T.)
			   lDelInd := .F.
		   Else
			   RecLock("SIX",.F.)
			   lDelInd := .T. //Se For alteracao precisa apagar o indice do banco
		   EndIf
		
		   If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			   aAdd(aArqUpd,aSIX[i,1])
			   lSix := .T.
			   If !(aSIX[i,1]$cAlias)
				   cAlias += aSIX[i,1]+"/"
			   EndIf
			   For j:=1 To Len(aSIX[i])
				   If FieldPos(aEstrut[j])>0
					   FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				   EndIf
			   Next j
			   dbCommit()        
			   MsUnLock()
			   cTexto  += (aSix[i][1] + " - " + aSix[i][3] +CHR(13)+CHR(10) )
			   If lDelInd
                  #IFDEF TOP
		             TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			      #ENDIF
			   EndIf	
		   EndIf
		   IncProc("Atualizando índices...")
	   EndIf
   Next i

   If lSix
	   cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
   EndIf

End Sequence

Return cTexto  

**************************
Static Function UF701725()
**************************
Local cTexto := ''

SX1->(DBSETORDER(1))

If SX1->(DbSeek("VE150"+Space(1)+"01"))
   If Empty(SX1->X1_DEF02)
      SX1->(RecLock("SX1",.F.))      
      SX1->X1_DEF02 := "Gráfico"
      SX1->(msUnlock())       
   Endif
   cTexto := 'Pergunte VE150 atualizado com Sucesso'+chr(13)+CHR(10)
Else
   cTexto := 'Pergunte VE150 não encontrado na base'+chr(13)+CHR(10)
EndIf

Return cTexto  

**************************
Static Function UF701709()
**************************
Local cTexto := ''

SX1->(DBSETORDER(1))

IF SX1->(DbSeek("EFFPC1"+"05")) 
   IF EMPTY(SX1->X1_F3) .or. SX1->X1_F3 != "CLI"
      RECLOCK("SX1",.F.)
      SX1->X1_F3   := "CLI"
      SX1->(MSUNLOCK())
      cTexto := 'Pergunte EFFPC1 atualizado com Sucesso'+chr(13)+CHR(10)
   ENDIF   
ELSE
   cTexto := 'Pergunte EFFPC1 não encontrado na base'+chr(13)+CHR(10)
ENDIF

Return cTexto             
           
**************************
Static Function UF701265()
**************************
Local cTexto := ''

SX1->(DBSETORDER(1))

If SX1->(DbSeek("EFFSA1"+"12"))
   If Empty(SX1->X1_F3) .or.  SX1->X1_F3 != "SYT"
      SX1->(RecLock("SX1",.F.))      
      SX1->X1_F3    := "SYT"     
      SX1->X1_VALID := "VAZIO() .or. AvgExistCpo('SYT','mv_par12')"
      SX1->(msUnlock())       
   Endif
   cTexto := 'Pergunte EFFSA1 atualizado com Sucesso'+chr(13)+CHR(10)
Else
   cTexto := 'Pergunte EFFSA1 não encontrado na base'+chr(13)+CHR(10)
EndIf

Return cTexto
                       
*-------------------------*
Static Function UF701786()
*-------------------------*

Local cTexto := ''            
Local cUsado := ''

DbSelectArea("SX3")
SX3->(DBSETORDER(2))

If SX3->(DbSeek(AvKey("W9_COND_PA","X3_CAMPO")))
   cUsado := Alltrim(X3_USADO)
EndIf   

If SX3->(DbSeek(AvKey("W9_DIAS_PA","X3_CAMPO")))   
   SX3->(RecLock("SX3",.F.))      
   SX3->X3_USADO := cUsado
   SX3->(msUnlock())       
   cTexto := 'Campo W9_DIAS_PA atualizado com Sucesso'+chr(13)+CHR(10)
Else
   cTexto := 'Campo W9_DIAS_PA não encontrado na base'+chr(13)+CHR(10)   
Endif   

Return cTexto              

*-------------------------*
Static Function UF701269()
*-------------------------*

Local cTexto := ''                
Local cValid := "If(!Empty(mv_par01),AvgExistCpo('EF1','E'+mv_par01),.T.)"

SX1->(DBSETORDER(1))

If SX1->(DbSeek("EFFBA1"+"01"))
   If SX1->X1_VALID != Alltrim(cValid)
      SX1->(RecLock("SX1",.F.))      
      SX1->X1_VALID := Alltrim(cValid)
      SX1->(msUnlock())       
      cTexto += 'Pergunte EFFBA1,ordem 01,atualizado com Sucesso'+chr(13)+CHR(10)
   Else
      cTexto += 'Pergunte EFFBA1,ordem 01,já estava atualizado, não foi necessário alteração'+chr(13)+CHR(10)   
   Endif
Else
   cTexto += 'Pergunte EFFBA1,ordem 01,não encontrado na base'+chr(13)+CHR(10)
EndIf   

If SX1->(DbSeek("EFFBA1"+"10"))
   If Empty(SX1->X1_F3) .or. SX1->X1_F3 != 'SYT'
      SX1->(RecLock("SX1",.F.))
      SX1->X1_F3 := 'SYT'
      SX1->(msUnlock())
      cTexto += 'Pergunte EFFBA1,ordem 10,atualizado com Sucesso'+chr(13)+CHR(10) 
    Else
      cTexto += 'Pergunte EFFBA1,ordem 10,já estava atualizado, não foi necessário alteração'+chr(13)+CHR(10)   
   Endif
Else
   cTexto += 'Pergunte EFFBA1,ordem 10,não encontrado na base'+chr(13)+CHR(10)
EndIf
   
Return cTexto     

*------------------------*
Static Function UI703871()
*------------------------*
Local cTexto := ''                          

Begin Sequence         

SX3->(DbSetOrder(2))

IF SX3->(DbSeek(AvKey("Y7_POGI","X3_CAMPO")))
   RECLOCK("SX3", .F.)
   SX3->X3_VALID := 'Pertence("123467890AB") .AND. EICY7_DESC()'
   SX3->(MSUNLOCK())
   cTexto += "O campo Y7_POGI foi atualizado" + NL   
Else
   cTexto += "O campo Y7_POGI não foi encontrado" + NL
EndIf             
        
End Sequence

Return cTexto     

*------------------------*
Static Function UI703918()
*------------------------*
Local cTexto := ''                          

Begin Sequence         

SX3->(DbSetOrder(2))

IF SX3->(DbSeek(AvKey("EIE_DESCNT","X3_CAMPO")))
   RECLOCK("SX3", .F.)
   SX3->X3_RELACAO := 'IF(!EMPTY(M->EIE_TIPCNT),FDESC("SX5","C3"+M->EIE_TIPCNT,"X5_DESCRI"),"")'
   SX3->(MSUNLOCK())
   cTexto += "O campo EIE_DESCNT foi atualizado" + NL   
Else
   cTexto += "O campo EIE_DESCNT não foi encontrado" + NL
EndIf             
        
End Sequence

Return cTexto             

*------------------------*
Static Function UE703935()
*------------------------*
Local cTexto := ''                              
Local cUsado := ''     
Local nI     := 0

Begin Sequence         

SX3->(DbSetOrder(2))

DbSelectArea("SX3") //Pega o X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EEC_PEDREF"))
      For nI := 1 To SX3->(FCount())
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf                                        
   
If SX3->(DbSeek(AvKey("EE9_DESCON","X3_CAMPO")))
   If SX3->X3_USADO <> cUsado
      Reclock("SX3",.F.)
      SX3->X3_USADO := cUsado
      SX3->(MsUnlock())
      cTexto += "O campo EE9_DESCON foi atualizado" + NL   
   Else
      cTexto += "O campo EE9_DESCON já estava atualizado" + NL   
   EndIf   
Else
   cTexto += "O campo EE9_DESCON não foi encontrado" + NL
EndIf                  

End Sequence
   
Return cTexto             

*------------------------*
Static Function UI704109() 
*------------------------*

Local cTexto := ''                

SX1->(DBSETORDER(1))

If SX1->(DbSeek("AVGPF"+Space(5)+"06"))
   If SX1->X1_F3 <> "EIA"
      SX1->(RecLock("SX1",.F.))      
      SX1->X1_F3 := "EIA"
      SX1->(msUnlock())       
      cTexto += 'Pergunte AVGPF,ordem 06,atualizado com Sucesso'+chr(13)+CHR(10)
   Else
      cTexto += 'Pergunte AVGPF,ordem 06,já estava atualizado, não foi necessário alteração'+chr(13)+CHR(10)   
   Endif
Else
   cTexto += 'Pergunte AVGPF,ordem 06,não encontrado na base'+chr(13)+CHR(10)
EndIf                     
             
Return cTexto
*------------------------*
Static Function UI704079() 
*------------------------*

Local cTexto := ''                              
Local cUsado := ''     
Local nI     := 0

Begin Sequence         

SX3->(DbSetOrder(2))

DbSelectArea("SX3") //Pega o X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EEC_PEDREF"))
      For nI := 1 To SX3->(FCount())
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf                                        
   
If SX3->(DbSeek(AvKey("EG2_TP_LD","X3_CAMPO")))
   If SX3->X3_USADO <> cUsado
      Reclock("SX3",.F.)
      SX3->X3_USADO := cUsado
      SX3->(MsUnlock())
      cTexto += "O campo EG2_TP_LD foi atualizado" + NL   
   Else
      cTexto += "O campo EG2_TP_LD já estava atualizado" + NL   
   EndIf   
Else
   cTexto += "O campo EG2_TP_LD não foi encontrado" + NL
EndIf                  

End Sequence
   
Return cTexto             

*------------------------*
Static Function UE703799() 
*------------------------*
Local cTexto := ''                              

Begin Sequence         

SX3->(DbSetOrder(2))                           

If SX3->(DbSeek(AvKey("EEQ_CONTMV","X3_CAMPO")))
   If SX3->X3_RELACAO <> '"1"'
      Reclock("SX3",.F.)
      SX3->X3_RELACAO := '"1"'
      SX3->(MsUnlock())
      cTexto += "O campo EEQ_CONTMV foi atualizado" + NL   
   Else
      cTexto += "O campo EEQ_CONTMV já estava atualizado" + NL   
   EndIf   
Else
   cTexto += "O campo EEQ_CONTMV não foi encontrado" + NL
EndIf                  

End Sequence   

Return cTexto             

*------------------------*
Static Function UE704294() 
*------------------------*                      
Local cTexto := ''       
Local cValid := "ExistCpo("+CHR(34)+"EEH"+CHR(34)+",M->EE7_IDIOMA+M->EE8_GPCOD)"                       

Begin Sequence         

SX3->(DbSetOrder(2))                           

If SX3->(DbSeek(AvKey("EE8_GPCOD","X3_CAMPO")))
   If Alltrim(SX3->X3_VALID) <> cValid
      Reclock("SX3",.F.)
      SX3->X3_VALID := Alltrim(cValid)
      SX3->(MsUnlock())
      cTexto += "O campo EE8_GPCOD foi atualizado" + NL   
   Else
      cTexto += "O campo EE8_GPCOD já estava atualizado" + NL   
   EndIf   
Else
   cTexto += "O campo EE8_GPCOD não foi encontrado" + NL
EndIf                  

End Sequence   

Return cTexto             
                          
*------------------------*
Static Function UE703797() 
*------------------------*                      
Local cTexto   := ''       
Local cRelacao := 'If(!Empty(M->EX7_CODBOL),Tabela("YP",M->EX7_CODBOL),"")'
Local cIniBrw  := 'If(!Empty(EX7->EX7_CODBOL),Tabela("YP",EX7->EX7_CODBOL),"")'
Local nTamanho := 7

Begin Sequence         

SX3->(DbSetOrder(2))                           

If SX3->(DbSeek(AvKey("EX7_DSCBOL","X3_CAMPO")))
   If Alltrim(SX3->X3_RELACAO) <> cRelacao
      Reclock("SX3",.F.)
      SX3->X3_RELACAO := Alltrim(cRelacao)
      SX3->(MsUnlock())
      cTexto += 'Inicializador Padrão do Campo EX7_DSCBOL alterado com Sucesso' +NL
   Else
      cTexto += 'Inicializador Padrão do Campo EX7_DSCBOL já estava atualizado' +NL   
   EndIf   
   If Alltrim(SX3->X3_INIBRW) <> cIniBrw   
      Reclock("SX3",.F.)
      SX3->X3_INIBRW := Alltrim(cIniBrw)
      SX3->(MsUnlock())
      cTexto += 'Inicializador de Browse do Campo EX7_DSCBOL alterado com Sucesso' +NL
   Else
      cTexto += 'Inicializador de Browse do Campo EX7_DSCBOL já estava atualizado ' +NL
   EndIf                                        
Else
   cTexto += 'Campo EX7_DSCBOL não foi encontrado na Base!!!' +NL
EndIf 
  
If SX3->(DbSeek(AvKey("EX7_MESANO","X3_CAMPO")))
   If SX3->X3_TAMANHO <> nTamanho
      Reclock("SX3",.F.)
      SX3->X3_TAMANHO := nTamanho
      SX3->(MsUnlock())   
      aAdd(aArqUpd,"EX7")
      cTexto += 'Tamanho do campo EX7_MESANO alterado com Sucesso' +NL
   Else
      cTexto += 'Tamanho do campo EX7_MESANO já estava atualizado' +NL
   EndIf                                                       
Else  
   cTexto += 'Campo EX7_MESANO não foi encontrado na Base!!!' +NL
EndIf 
     
End Sequence   

Return cTexto             

*-------------------------*
Static Function UE066878()  
*-------------------------* 

Local cTexto         := ''

Begin Sequence

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))
   If SX3->(MsSeek("EX9_FILIAL"))
      cReserv := SX3->X3_RESERV
      cUsado  := SX3->X3_USADO
   EndIf

   If SX3->(MsSeek("EX9_PALETI"))         
      If !Empty(cReserv) .and. !Empty(cUsado) 
         RecLock("SX3",.F.)      
         SX3->X3_RESERV  := cReserv 
         SX3->X3_USADO   := cUsado      
         MsUnLock()           
         cTexto := "O Campo EX9_PALETI foi atualizado." + CHR(13)+CHR(10)
      EndIf
   Else
	   cTexto := "ATENÇÃO: O campo EX9_PALETI não está cadastrado no sistema!" + CHR(13)+CHR(10)     
   EndIf
   
   If SX3->(MsSeek("EX9_DSCAGE"))         
      If !Empty(cReserv) .and. !Empty(cUsado) 
         RecLock("SX3",.F.)      
         SX3->X3_RESERV := cReserv 
         SX3->X3_USADO  := cUsado   
         SX3->X3_RELACAO := "" 
         MsUnLock()           
         cTexto += "O Campo EX9_DSCAGE foi atualizado."+ CHR(13)+CHR(10)
      EndIf
   Else
	   cTexto += "ATENÇÃO: O campo EX9_DSCAGE não está cadastrado no sistema!"+ CHR(13)+CHR(10)      
   EndIf         
          
End Sequence
   
Return cTexto  

*------------------------*
Static Function UI704112() 
*------------------------*
Local cTexto := ""       
             
SX3->(DbSetOrder(2))

IF SX3->(DbSeek("EE4_VM_TEX")) 
   If AllTrim(SX3->X3_RELACAO) == 'EE4->EE4_VM_TEX'  //By JPP - 28/06/2008 - 10:34                                            
      RecLock("SX3", .F.)
      SX3->X3_RELACAO := 'E_MSMM(EE4->EE4_TEXTO,75)'
      SX3->(MsUnlock())
      cTexto += "O inicializador padrão do campo EE4_VM_TEX foi alterado." + NL     
   Else
      cTexto += "O inicializador padrão do campo EE4_VM_TEX já estava atualizado." + NL     
   EndIf   
Else
   cTexto += "O campo EE4_VM_TEX não foi encontrado" + NL
EndIf

Return cTexto

Static function UB149110()  //By JPP - 28/06/2008 - 16:05 - Bops para modulo Exportação
Local cTexto := ""  

SX3->(DbSetOrder(2))

IF SX3->(DbSeek("EXS_VALOR")) 
   If SX3->X3_TAMANHO < 8                                               
      RecLock("SX3", .F.)
      SX3->X3_TAMANHO := 15
      SX3->X3_DECIMAL := 2
      SX3->(MsUnlock())
      aAdd(aArqUpd,"EXS")
      
      cTexto += "O Tamanho e numero de decimais do campo EXS_VALOR foram alterados." + NL     
   Else
      cTexto += "O Tamanho e numero de decimais do campo EXS_VALOR já estavam atualizados." + NL     
   EndIf   
Else
   cTexto += "O campo EXS_VALOR não foi encontrado" + NL
EndIf

Return cTexto

*-----------------------*
Static Function UB147728
*-----------------------*
Local cTexto  := ""
Local cIndice := "Y9_FILIAL+Y9_COD"

Begin Sequence

   SIX->(DbSetOrder(1))
   If SIX->(DbSeek("SY91")) //Seek na tabela SY9, indice 1.
   
      If Alltrim(SIX->CHAVE) <> cIndice
         SIX->(RecLock("SIX",.F.))
         SIX->CHAVE     := cIndice
         SIX->DESCRICAO := AVSX3("Y9_COD",AV_TITULO)
         SIX->DESCSPA   := AVSX3("Y9_COD",AV_TITULO)
         SIX->DESCENG   := AVSX3("Y9_COD",AV_TITULO)         
         SIX->(MsUnlock())
         
         cTexto += "O índice de ordem 1 da tabela EY9 foi atualizado." + NL     
      Else
         cTexto += "O índice de ordem 1 da tabela EY9 já estava atualizado." + NL     
      EndIf   

      aAdd(aArqUpd,"SY9")

   Else
      cTexto += "O índice de ordem 1 da tabela EY9 não foi encontrado" + NL
   EndIf
   
   SX2->(DbSetOrder(1))
   If SX2->(DbSeek("EYA"))
   
      If Alltrim(SX2->X2_UNICO) == "EYA_FILIAL"
         SX2->(RecLock("SX2",.F.))
         SX2->X2_UNICO := "EYA_FILIAL+EYA_CODINT"
         SX2->(MsUnlock())
      
         cTexto += "O X2_UNICO da tabela EYA foi atualizado corretamente." + NL     
      Else
         cTexto += "O X2_UNICO da tabela EYA já estava atualizado." + NL     
      EndIf
   Else
      cTexto += "A tabela EYA não foi encontrada." + NL     
   EndIf

End Sequence

Return cTexto

*----------------------*
Static Function UB149206
*----------------------*
Local cTexto := ""

Begin Sequence

   SX7->(DbSetOrder(1))
   If SX7->(DbSeek("WB_DT_DESE"))
      
      While SX7->(!EOF()) .and. Alltrim(SX7->X7_CAMPO) == "WB_DT_DESE"
         
         If "AP100GATDT" $ Upper(SX7->X7_REGRA)
            SX7->(RecLock("SX7",.F.))
            SX7->(DbDelete())
            SX7->(MsUnlock())
         EndIf

         SX7->(DbSkip())
      
      EndDo
      
      cTexto := "Os gatilhos do campo WB_DT_DESE foram atualizados."  +NL
   
   Else
      cTexto := "Os gatilhos do campo WB_DT_DESE não foram encontrados." +NL
   
   EndIf

End Sequence

Return cTexto

*----------------------*
Static Function UB149284
*----------------------*
Local cTexto :=""

Begin Sequence

   SX1->(dbSetOrder(1))
   If SX1->(dbSeek(IncSpace("EDCSA1",Len(SX1->X1_GRUPO),.F.)+"03"))   
      SX1->(RecLock("SX1",.F.))
      SX1->X1_PRESEL := 1
      SX1->(MsUnlock())
      cTexto += "Pergunta EDCSA1 ordem 03 atualizado corretamente." +NL
   Else
      cTexto += "Pergunta EDCSA1 ordem 03 não encontrado." +NL     
   Endif   

End Sequence

Return cTexto
 

//Grava Função no X3_VALID do Y9_SIGLA para não duplicar SIGLA 
*--------------------------------------------
Static Function UI704246()
*--------------------------------------------
Local cTexto     := ""

SX3->(DbSetOrder(2))

If SX3->(DBSeek("Y9_SIGLA"))  
   RecLock("SX3",.F.)
   SX3->X3_VALID := 'A090VALID("SIGLA")'
   SX3->(MSUnLock())
   cTexto += "Campo Y9_SIGLA foi atualizado com sucesso."+CHR(13)+CHR(10)
Else
   cTexto += 'ATENCAO: O campo Y9_SIGLA não está na base !!! Entre em contato com a Average !!!' + CHR(13)+CHR(10) 
EndIf


Return cTexto  


*-------------------------------
Static Function UE704311()
*-------------------------------
Local cTexto     := ""  

SIX->(DbSetOrder(1))

If SIX->(DBSeek("EECD"))
         RecLock("SIX",.F.)
         SIX->PROPRI := "S"
         SIX->(MSUnLock())
         cTexto += "O indice da tabela de ordem 13 foi alterado com sucesso."+CHR(13)+CHR(10)
Else
   cTexto += 'ATENCAO: O indice de ordem 13 não se encontra na tabela de indices ! ' + CHR(13)+CHR(10) 
EndIf

Return cTexto       

*-------------------------------
Static Function UE703191()
*-------------------------------
Local cTexto     := ""  

SIX->(DbSetOrder(1))

If SIX->(DBSeek("EE74"))
         RecLock("SIX",.F.)
         SIX->F3 := "SA1"   // BHF - 14/07/2008 - Consulta de clientes
         SIX->(MSUnLock())
         cTexto += "O indice da tabela EE7 de ordem 4 foi alterado com sucesso."+CHR(13)+CHR(10)
Else
   cTexto += 'ATENCAO: O indice EE7 de ordem 4 não se encontra na tabela de indices ! ' + CHR(13)+CHR(10) 
EndIf

Return cTexto     

*-------------------------------
Static Function UI705117()
*-------------------------------
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI
Local cCpoErro       := ''                            

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   dbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))
   If SX3->(DbSeek("W3_REG_MIN"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
	        cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next  
   EndIF
   /*
   If SX3->(DbSeek("W3_PART_N"))  
      RecLock("SX3",.F.)
      SX3->(DbDelete())
      MsUnLock()
   Else
      cTexto := "ATENÇÃO: O campo W3_PART_N não está cadastrado no sistema!"      
   EndIf

   If SX3->(DbSeek("EI5_PART_N"))  
      RecLock("SX3",.F.)
      SX3->(DbDelete())
      MsUnLock()
   Else
      cTexto += "ATENÇÃO: O campo EI5_PART_N não está cadastrado no sistema!"      
   EndIf
   */
   //Criacao de novo campo na tabela SW3
   Aadd(aSX3,{"SW3",;	                                                //Arquivo
              "06",;					                                //Ordem
			  "W3_PART_N",;				                                //Campo
			  "C",;			                                            //Tipo
		      20,;			                                            //Tamanho
			  0,;							                            //Decimal
			  "Part-Number",;                                           //Titulo
			  "Part-Number",;	                                        //Titulo SPA
			  "Part-Number",;		                                    //Titulo ENG
			  "Part-Number",;     	                                    //Descricao
			  "Part-Number",;                                           //Descricao SPA
			  "Part-Number",;     	                                    //Descricao ENG
			  "@!",;					                                //Picture
              "",; 	                                                    //VALID
			  cUsado,;					                                //USADO
			  "",;						                                //RELACAO
			  "",;				                                        //F3
			  1,;						                                //NIVEL
			  cReserv,;					                                //RESERV
			  "",;						                                //CHECK
			  "",;						                                //TRIGGER
			  "S",;						                                //PROPRI
			  "S",;						                                //BROWSE
			  "A",;						                                //VISUAL
			  "R",;					                                	//CONTEXT
			  "",;						                                //OBRIGAT
			  "",;					                                	//VLDUSER
			  "",;					                                	//CBOX
			  "",;					                                	//CBOX SPA
			  "",;					                                	//CBOX ENG
			  "",;					                                	//PICTVAR
			  "",;                   	                                //WHEN
			  "",;					                                	//INIBRW
			  "",;					                                	//SXG
			  "",;					                                	//FOLDER			
			  "N"})					                                	//PYME
   
   
   Aadd(aSX3,{"EI5",;	                                                //Arquivo
              "28",;					                                //Ordem
			  "EI5_PART_N",;				                            //Campo
			  "C",;			                                            //Tipo
		      20,;			                                            //Tamanho
			  0,;							                            //Decimal
			  "Part-Number",;                                           //Titulo
			  "Part-Number",;	                                        //Titulo SPA
			  "Part-Number",;		                                    //Titulo ENG
			  "Part-Number",;     	                                    //Descricao
			  "Part-Number",;                                           //Descricao SPA
			  "Part-Number",;     	                                    //Descricao ENG
			  "@!",;					                                //Picture
              "",; 	                                                    //VALID
			  cUsado,;					                                //USADO
			  "",;						                                //RELACAO
			  "",;				                                        //F3
			  1,;						                                //NIVEL
			  cReserv,;					                                //RESERV
			  "",;						                                //CHECK
			  "",;						                                //TRIGGER
			  "S",;						                                //PROPRI
			  "S",;						                                //BROWSE
			  "A",;						                                //VISUAL
			  "R",;					                                	//CONTEXT
			  "",;						                                //OBRIGAT
			  "",;					                                	//VLDUSER
			  "",;					                                	//CBOX
			  "",;					                                	//CBOX SPA
			  "",;					                                	//CBOX ENG
			  "",;					                                	//PICTVAR
			  "",;                   	                                //WHEN
			  "",;					                                	//INIBRW
			  "",;					                                	//SXG
			  "",;					                                	//FOLDER			
			  "N"})					                                	//PYME

   ProcRegua(Len(aSX3))                    
   
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
      If SX3->(dbSeek(IncSpace(aSX3[i][3], 10, .F.)))
	     If !(SX3->X3_ARQUIVO $ cAlias)
		    cAlias += SX3->X3_ARQUIVO + "/"
			aAdd(aArqUpd, SX3->X3_ARQUIVO)
		 EndIf

		 RecLock("SX3",.F.)
         For j:=1 To Len(aSX3[i])
            /*
            cCpoSx3 := aSx3[i][2][j][1]
            cCont   := aSx3[i][2][j][2]
            If FieldPos(cCpoSx3) > 0 .And. cCont <> NIL
               FieldPut(FieldPos(cCpoSx3), cCont)
            EndIf
            */
            If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
               FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
            EndIf
         Next
		 
		 dbCommit()
		 MsUnLock()
         IncProc("Atualizando Dicionario de Dados...")
 	  Else
	     cCpoErro += aSx3[i][1] + "/"
	  Endif
   Next i

   If !Empty(cAlias)
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
   EndIf
   If !Empty(cCpoErro)
      cTexto += "Os seguintes campos não foram encontrados: " + cCpoErro
   EndIf
End Sequence

Return cTexto              

*------------------------------*
Static Function UE705413A()
*------------------------------*
Local aSX3           := {}
Local aSX3Estrut     := {}
Local i              := 0
Local j              := 0
Local nI             := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 

Begin Sequence
   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
         	      "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	      "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   dbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EEU_DESPES"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   Aadd(aSX3,{"EEU",;	                               //ARQUIVO
              "20",;                  	               //ORDEM
			  "EEU_CODAGE",;			               //CAMPO
			  "C",;			                           //TIPO
		      3,;			                           //TAMANHO
			  0,;							           //DECIMAL
			  "Codigo",;                               //TITULO
			  "Codigo",;	                           //TITULO SPA
			  "Codigo",;		                       //TITULO ENG
			  "Codigo Agente",;                        //DESCRICAO
			  "Codigo Agente",;                        //DESCRICAO SPA
			  "Codigo Agente",;	                       //DESCRICAO ENG
			  "@!",; 					               //PICTURE
			  "NaoVazio() .And. ExistCpo("+CHR(34)+"SY5"+CHR(34)+") .And. NU400CpoValid("+CHR(34)+"EEU_CODAGE"+CHR(34)+")",;//VALID
			  cUsado,;					               //USADO
			  "",;						               //RELACAO
			  "Y5B",;	 				               //F3
			  1,;						               //NIVEL
			  cReserv,;					        	   //RESERV
			  "",;						               //CHECK
			  "S",;						               //TRIGGER
			  "",;					 	               //PROPRI
			  "N",;						               //BROWSE
			  "A",;						               //VISUAL
			  "R",;						               //CONTEXT
			  "S",;					 	               //OBRIGAT
			  "",;						               //VLDUSER
			  "",;						               //CBOX
			  "",;						               //CBOX SPA
			  "",;						               //CBOX ENG
			  "",;						               //PICTVAR
			  "",;									   //WHEN
			  "",;						               //INIBRW
			  "",;	                				   //SXG
			  "",;						               //FOLDER			
			  "N"})					 	               //PYME


   dbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EEU_DOCTO"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   Aadd(aSX3,{"EEU",;	                               //ARQUIVO
              "21",;                  	               //ORDEM
			  "EEU_TIPOAG",;			               //CAMPO
			  "C",;			                           //TIPO
		      25,;			                           //TAMANHO
			  0,;							           //DECIMAL
			  "Classif.",;                             //TITULO
			  "Classif.",;	                           //TITULO SPA
			  "Classif.",;		                       //TITULO ENG
			  "Relacao com Pedido",;                   //DESCRICAO
			  "Relacao com Pedido",;                   //DESCRICAO SPA
			  "Relacao com Pedido",;                   //DESCRICAO ENG
			  "@!",; 					               //PICTURE
			  "NaoVazio()",;                           //VALID
			  cUsado,;					               //USADO
			  "",;						               //RELACAO
			  "",;      				               //F3
			  1,;						               //NIVEL
			  cReserv,;					               //RESERV
			  "",;						               //CHECK
			  "",;						               //TRIGGER
			  "",;					 	               //PROPRI
			  "N",;						               //BROWSE
			  "A",;						               //VISUAL
			  "R",;						               //CONTEXT
			  "",;					 	               //OBRIGAT
			  "",;						               //VLDUSER
			  "",;						               //CBOX
			  "",;						               //CBOX SPA
			  "",;						               //CBOX ENG
			  "",;						               //PICTVAR
			  "",;									   //WHEN
			  "",;						               //INIBRW
			  "",;	                				   //SXG
			  "",;						               //FOLDER			
			  "N"})					 	               //PYME

   Aadd(aSX3,{"EEU",;	                               //ARQUIVO
              "22",;                  	               //ORDEM
			  "EEU_NOME",;				               //CAMPO
			  "C",;			                           //TIPO
		      40,;			                           //TAMANHO
			  0,;							           //DECIMAL
			  "Descricao",;                            //TITULO
			  "Descricao",;	                           //TITULO SPA
			  "Descricao",;		                       //TITULO ENG
			  "Descricao",;			                   //DESCRICAO
			  "Descricao",;			                   //DESCRICAO SPA
			  "Descricao",;			                   //DESCRICAO ENG
			  "@!",; 					               //PICTURE
			  "NaoVazio()",;                           //VALID
			  cUsado,;					               //USADO
			  "Posicione("+CHR(34)+"SY5"+CHR(34)+",1,xFilial("+CHR(34)+"SY5"+CHR(34)+")+M->EEU_CODAGE,"+CHR(34)+"Y5_NOME"+CHR(34)+")",;	//RELACAO
			  "",;      				               //F3
			  1,;						               //NIVEL
			  cReserv,;					               //RESERV
			  "",;						               //CHECK
			  "",;						               //TRIGGER
			  "",;					 	               //PROPRI
			  "N",;						               //BROWSE
			  "V",;						               //VISUAL
			  "V",;						               //CONTEXT
			  "",;					 	               //OBRIGAT
			  "",;						               //VLDUSER
			  "",;						               //CBOX
			  "",;						               //CBOX SPA
			  "",;						               //CBOX ENG
			  "",;						               //PICTVAR
			  "",;									   //WHEN
			  "",;						               //INIBRW
			  "",;	                				   //SXG
			  "",;						               //FOLDER			
			  "N"})					 	               //PYME
   
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !dbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  Endif
	   EndIf
   Next i
   
   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf

End Sequence

Return cTexto

*----------------------------*
Static Function UE705413B()
*----------------------------*
Local cTexto         := ''

Begin Sequence                  

   SX7->( DBSetOrder(1) )

   If !SX7->( DBSeek("EEU_CODAGE"+"001") )
      RecLock("SX7",.T.)
      SX7->X7_CAMPO   := "EEU_CODAGE"
      SX7->X7_SEQUENC := "001"
      SX7->X7_REGRA   := "SY5->Y5_TIPOAGE"
      SX7->X7_CDOMIN  := "EEU_TIPOAG"
      SX7->X7_TIPO    := "P"
      SX7->X7_SEEK    := "S"
      SX7->X7_ALIAS   := "SY5"
      SX7->X7_ORDEM   := 1
      SX7->X7_CHAVE   := "xFilial('SY5')+M->EEU_CODAGE"
      SX7->X7_CONDIC  := ""
      SX7->X7_PROPRI  := "S"
      SX7->( MSUnLock() )
      cTexto += "Gatilho do campo EEU_CODAGE sequência 001 foi incluído com sucesso."+NL
   EndIf

   If !SX7->( DBSeek("EEU_CODAGE"+"002") )
      RecLock("SX7",.T.)
      SX7->X7_CAMPO   := "EEU_CODAGE"
      SX7->X7_SEQUENC := "002"
      SX7->X7_REGRA   := "SY5->Y5_NOME"
      SX7->X7_CDOMIN  := "EEU_NOME"
      SX7->X7_TIPO    := "P"
      SX7->X7_SEEK    := "S"
      SX7->X7_ALIAS   := "SY5"
      SX7->X7_ORDEM   := 1
      SX7->X7_CHAVE   := "xFilial('SY5')+M->EEU_CODAGE"
      SX7->X7_CONDIC  := ""
      SX7->X7_PROPRI  := "S"
      SX7->( MSUnLock() )
      cTexto += "Gatilho do campo EEU_CODAGE sequência 002 foi incluído com sucesso."+NL
   EndIf

End Sequence


Return cTexto

*----------------------------*
Static Function UE705420()    
*----------------------------*
Local hFile, hFile2                                                
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local nLidos     := 0   
Local cTexto     := ''
Local aMenu      := {}

Private cFile    := "sigaeec.xnu"       

Begin Sequence
   
   hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif
    
   //Verifica o Tamaqnho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   
   Do While nLidos < nSize
      
      nLidos += LerLinha(hFile,@cLine,nSize)

      IF Empty(cLine)
         Loop
      Endif
      
      aAdd(aMenu,Alltrim(cLine)) 
   EndDo
   
   //Fecha arquivo
   FClose(hFile)
   
   nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == "<FUNCTION>AVGFRM101</FUNCTION>"})
   
   If nPos > 0 
      aMenu[nPos] := "<FUNCTION>AVFRM101</FUNCTION>"
      cTexto := "Menu atualizado com sucesso!"
   Else
      cTexto := "Não foi necessária a alteração!"
   EndIf 
   
   hFile2 := FCreate(cFile,0)
      
   //Renomeia o menu antigo
   FRename(cFile,"MENU_OLD.XNU")
   
   For nInc := 1 to Len(aMenu)
      cBuffer += aMenu[nInc] + ENTER
   Next    

   //MsgInfo("Menu Atualizado","Aviso")
   Fwrite(hFile2,cBuffer,Len(cBuffer))  

   fClose(hFile2)         
End Sequence

Return cTexto           

*----------------------------*
Static Function UI705183()
*----------------------------*
Local cTexto := ''


Begin Sequence

   DBSelectArea("SX1")
   SX1->( DBSetOrder(1) )

   if SX1->( DBSeek("EIC350    "+"11") )
      RecLock("SX1",.F.)
      SX1->(dbDelete())
      SX1->( MSUnLock() )
      cTexto := 'Pergunte EIC350 foi atualizado com sucesso.'
   Else
      cTexto := 'Pergunte EIC350 já estava atualizado.'
   EndIf
	
End Sequence

Return cTexto

*------------------------*
Static Function UI704996() 
*------------------------*
Local cTexto := ''
Local cUsado := ""

Begin Sequence
   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   If SX3->(DbSeek("W4_FILIAL"))
      cUsado := SX3->X3_USADO
      If SX3->(DbSeek("W4_FORN"))
         If SX3->X3_PROPRI <> "U"
            RecLock("SX3",.F.)
            SX3->X3_USADO := cUsado
            SX3->(MsUnlock())
            cTexto += "Campo W4_FORN foi atualizado com sucesso" +NL
         Endif
      Else
         cTexto += "ATENÇÃO: O campo W4_FORN não está cadastrado no sistema" +NL
      EndIf
   
      If SX3->(DbSeek("W4_LOJA"))
         If SX3->X3_PROPRI <> "U"
            RecLock("SX3",.F.)
            SX3->X3_USADO := cUsado
            SX3->(MsUnlock())
            cTexto += "Campo W4_LOJA foi atualizado com sucesso" +NL
         Endif
      Else
         cTexto += "ATENÇÃO: O campo W4_LOJA não está cadastrado no sistema" +NL
      EndIf
   
   Else
      cTexto += "ATENÇÃO: O campo W4_FILIAL não está cadastrado no sistema" +NL
   Endif
	
End Sequence

Return cTexto

*--------------------------*
Static Function UE705487()
*--------------------------*
Local cTexto         := ''
Local cReserv        := ''
Local cUsado         := '' 
Local nI
                        

Begin Sequence
  
   dbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))
   If SX3->(DbSeek("EET_REFREC"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
	        cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next  
   EndIF
   
   If SX3->(DbSeek("EET_DTDEMB")) 
      RecLock("SX3", .F.)
      SX3->X3_USADO := cUsado
      SX3->X3_RESERV := cReserv
      SX3->(MSUNLOCK())
      
      cTexto += 'Campo EET_DTDEMB atualizado.' + CHR(13)+CHR(10)
    Else
      cTexto += 'ATENCAO: O campo EET_DTDEMB não está na base !!! Entre em contato com a Average !!!' + CHR(13)+CHR(10)
    Endif

End Sequence

Return cTexto

/*
Funcao      : UI706161
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx3 - Campos
Autor       : Thiago Rinaldi Pinto	
Data/Hora   : 29/07/2008 - 17:42
Revisao     :
Obs.        :
*/

Static Function UI706161()
Local i
Local aCampos  :=  {  {"W1_PRECO"  ,"C7_PRECO"},;
                      {"W3_PRECO"  ,"C7_PRECO"},;
                      {"W5_PRECO"  ,"C7_PRECO"},;
                      {"W7_PRECO"  ,"C7_PRECO"},;
                      {"WE_PRECO"  ,"C7_PRECO"},;
                      {"W8_PRECO"  ,"C7_PRECO"},;
                      {"EIS_PRECO" ,"C7_PRECO"},;
                      {"EI5_PRECO" ,"C7_PRECO"},;
                      {"EI2_PRECO" ,"C7_PRECO"},;
                      {"WN_PRECO"  ,"C7_PRECO"},;
                      {"ED1_PRCUNI","C7_PRECO"},;
                      {"ED2_PRCUNI","C7_PRECO"}  }
                      
Private cTexto := ""               

SX3->(DbSetOrder(2))      
For i:= 1 to Len(aCampos)
   If DecimalDif(aCampos[i][1], aCampos[i][2])
      cTexto += "O campo " + aCampos[i][1] + " foi atualizado com sucesso." + CHR(10) + CHR(13)
   Else
      cTexto += "O campo " + aCampos[i][1] + " não foi alterado." + CHR(10) + CHR(13)
   EndIf   
Next

Return cTexto                               

/*
Funcao      : DecimalDif
Parametros  : cCpo1, cCpo2 
Retorno     : lSx3 = se .T., significa que são diferentes e que foi regravado com o tamanho/decimal/picture do SC7 correspondente
Objetivos   : Verifica se os tamanhos dos campos passados nos parâmetros são diferentes
Autor       : Thiago Rinaldi Pinto
Data/Hora   : 29/07/2008 - 17:41
Revisao     :
Obs.        :
*/
Static Function DecimalDif(cCampo1,cCampo2)
Local nDecEIC   := 0
Local nDecFIN   := 0   
Local nTamEIC   := 0
Local nTamFIN   := 0
Local cPict1  
Local cPict2
Local aSX3      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lSX3      := .F.
     

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME" ,"X3_CONDSQL","X3_CHKSQL" }


SX3->(DbSetOrder(2))             
If SX3->(DbSeek(cCampo1))
   nTamEIC := SX3->X3_TAMANHO
   nDecEIC := SX3->X3_DECIMAL
   cPict1  := SX3->X3_PICTURE
EndIf

If SX3->(DbSeek(cCampo2))
   nTamFIN := SX3->X3_TAMANHO
   nDecFIN := SX3->X3_DECIMAL
   cPict2  := SX3->X3_PICTURE
EndIf   

If nDecEIC > 0 .And. nDecFIN > 0 .And. (nDecEIC <> nDecFIN) .And. (nDecFIN > nDecEIC)
   If SX3->(MsSeek(cCampo1))         
      Aadd(aSX3,{ SX3->X3_ARQUIVO ,;
                  SX3->X3_ORDEM,;
                  SX3->X3_CAMPO,;
                  SX3->X3_TIPO,;
                  nTamFIN,;
                  nDecFIN,;
                  SX3->X3_TITULO,;
                  SX3->X3_TITSPA,;
                  SX3->X3_TITENG,;
                  SX3->X3_DESCRIC,;
                  SX3->X3_DESCSPA,;
                  SX3->X3_DESCENG,;
                  cPict2,;
                  SX3->X3_VALID,;
                  SX3->X3_USADO,;
                  SX3->X3_RELACAO,;
                  SX3->X3_F3,; 
                  SX3->X3_NIVEL,;
                  SX3->X3_RESERV,;
                  SX3->X3_CHECK,;
                  SX3->X3_TRIGGER,;
                  SX3->X3_PROPRI,;
                  SX3->X3_BROWSE,;
                  SX3->X3_VISUAL,;
                  SX3->X3_CONTEXT,;
                  SX3->X3_OBRIGAT,;
                  SX3->X3_VLDUSER,;
                  SX3->X3_CBOX,;
                  SX3->X3_CBOXSPA,;
                  SX3->X3_CBOXENG,;
                  SX3->X3_PICTVAR,;
                  SX3->X3_WHEN,;
                  SX3->X3_INIBRW,;
                  SX3->X3_GRPSXG,;
                  SX3->X3_FOLDER,;
                  SX3->X3_PYME,;
                  SX3->X3_CONDSQL,;
                  SX3->X3_CHKSQL  })
   Else
      cTexto += "ATENÇÃO: O campo " + cCampo1 + " não está cadastrado no sistema!"      
   EndIf
EndIf
   
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If SX3->(dbSeek(aSX3[i,3]))
		     lSX3	:= .T.
			 If SX3->(RecLock("SX3",.F.))
   			    For j:=1 To Len(aSX3[i])
				    If SX3->(FieldPos(aEstrut[j]))>0 .And. aSX3[i,j] != NIL
				      	SX3->(FieldPut(SX3->(FieldPos(aEstrut[j])),aSX3[i,j]))
   				    EndIf
			    Next j
			    SX3->(dbCommit())
			    SX3->(MsUnLock())
   			    If !(aSX3[i,1]$cAlias)
				   cAlias += aSX3[i,1]+"/"
				   aAdd(aArqUpd,aSX3[i,1])
			    EndIf
			 EndIf
		 	 IncProc("Atualizando Dicionario de Dados...") 
		  Endif
	   EndIf
   Next i
   

Return lSX3


*--------------------------*
Static Function UI076127()
*--------------------------*
Local cTexto         := ''

Begin Sequence

dbSelectArea("SX6") 
SX6->(DbSetOrder(1))     

IF !SX6->(DBSEEK(xFilial()+"MV_AVG0160"))
   RecLock("SX6",.T.)
   SX6->X6_FIL     := "  "
   SX6->X6_VAR     := "MV_AVG0160"
   SX6->X6_TIPO    := "L"
   SX6->X6_DESCRIC := "Controla geração da Nota Complementar"
   SX6->X6_DSCSPA  := "Controla geração da Nota Complementar"
   SX6->X6_DSCENG  := "Controla geração da Nota Complementar"
   SX6->X6_DESC1   := "caso a Nota Única já tenha sido gerada."
   SX6->X6_DSCSPA1 := "caso a Nota Única já tenha sido gerada."
   SX6->X6_DSCENG1 := "caso a Nota Única já tenha sido gerada."
   SX6->X6_CONTEUD := "F"
   SX6->X6_CONTSPA := "F"
   SX6->X6_CONTENG := "F"
   SX6->X6_PROPRI  := "S"
   SX6->X6_PYME    := "N"
   cTexto += "MV_AVG0160 adicionado." + CHR(13)+CHR(10)
ELSE
   cTexto += "O parâmetro MV_AVG0160 não foi alterado"  
ENDIF

End Sequence

Return cTexto

*------------------------*
Static Function UE070771()
*------------------------*
//Campos
Local aSX3           := {}
Local aSX3Estrut     := {}
Local lSX3           := .F.

//Parâmetros
Local aSX6           := {}
Local aSX6Estrut     := {}
Local lSX6           := .F.

Local cReserv        := ""
Local cUsado         := ""

Local cAlias         := ""
Local cTexto         := ""

Local aHelpPor       := {}
Local aHelpSpa       := {}
Local aHelpEng       := {}

Local aSoluPor       := {}
Local aSoluSpa       := {}
Local aSoluEng       := {}

Local nI             := 0
Local i              := 0
Local j              := 0

Begin Sequence
   
   //Campos
   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
                  "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
                  "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}

   //Parâmetros
   aSX6Estrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
                  "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   
   //Utiliza o X3_RESERV e X3_USADO de campos padrão.
   DbSelectArea("SX3") 
   SX3->(DbSetOrder(2))     
   
   //Não Obrigatorio
   If SX3->(MsSeek("EEC_PEDREF"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf
   
   /////////////////////////////////////////////////////////
   //Dados para inclusão de novos campos no dicionário SX3//
   /////////////////////////////////////////////////////////
   Aadd(aSX3,{"EEC",;	                    //Arquivo
              "J1",;			            //Ordem
              "EEC_PEDFAT",;	            //Campo    
			  "C",;	                        //Tipo
		      6,; 	                        //Tamanho
			  0,;                           //Decimal
			  "Ped. de Venda",;             //Titulo
			  "Ped. de Venda",;	            //Titulo SPA
			  "Ped. de Venda",;	            //Titulo ENG
			  "Numero do Pedido SigaFAT",;  //Descricao
			  "Numero do Pedido SigaFAT",;  //Descricao SPA
			  "Numero do Pedido SigaFAT",;  //Descricao ENG
			  "@X",;					    //Picture
			  ""  ,;   	                    //Valid
			  cUsado,;				    	//Usado
			  "" ,;			               	//Relacao
			  "" ,;						    //F3
			  1 ,;					        //NIVEL
			  cReserv,;		    	        //RESERV
			  "" ,;						    //CHECK
			  "" ,;						    //TRIGGER
			  "S",;					        //PROPRI
			  "N",;					        //BROWSE
			  "V",;					        //VISUAL
			  "R",;				         	//CONTEXT
			  "" ,;					        //OBRIGAT
			  "" ,;						    //VLDUSER
			  "" ,;		                    //CBOX
			  "" ,;	                      	//CBOX SPA
			  "" ,;		                    //CBOX ENG
			  "" ,;						    //PICTVAR
			  "" ,;		                   	//WHEN
			  "" ,;					     	//INIBRW
			  "" ,;						    //SXG
			  "1",;				        	//FOLDER			
			  "N"})					        //PYME


   Aadd(aSX3,{"EE9",;	                    //Arquivo
              "A2",;			            //Ordem
              "EE9_FATIT",; 	            //Campo    
			  "C",;	                        //Tipo
		      2,; 	                        //Tamanho
			  0,;                           //Decimal
			  "Item do PV",;                //Titulo
			  "Item do PV",;	            //Titulo SPA
			  "Item do PV",;	            //Titulo ENG
			  "Item do Pedido de Venda",;   //Descricao
			  "Item do Pedido de Venda",;   //Descricao SPA
			  "Item do Pedido de Venda",;   //Descricao ENG
			  "",;   					    //Picture
			  ""  ,;   	                    //Valid
			  cUsado,;				    	//Usado
			  "" ,;			               	//Relacao
			  "" ,;						    //F3
			  1 ,;					        //NIVEL
			  cReserv,;		    	        //RESERV
			  "" ,;						    //CHECK
			  "" ,;						    //TRIGGER
			  "S",;					        //PROPRI
			  "N",;					        //BROWSE
			  "V",;					        //VISUAL
			  "R",;				         	//CONTEXT
			  "" ,;					        //OBRIGAT
			  "" ,;						    //VLDUSER
			  "" ,;		                    //CBOX
			  "" ,;	                      	//CBOX SPA
			  "" ,;		                    //CBOX ENG
			  "" ,;						    //PICTVAR
			  "" ,;		                   	//WHEN
			  "" ,;					     	//INIBRW
			  "" ,;						    //SXG
			  "" ,;				        	//FOLDER			
			  "N"})					        //PYME
   

   //Criacao de novo parâmetro no dicionário SX6
   aAdd(aSX6,{Space(2),; 			//Filial
	         "MV_AVG0141",;  	    //Variavel
    		 "L",;			    	//Tipo
		     "Habilita o novo fluxo de integração entre o",;
		     "",;
        	 "",;
		     "SigaEEC e o SigaFAT.",;
		     "",;
		     "",;
		     "",;
		     "",;
		     "",;
		     "F",; //Valor Padrão
	 	     "F",;
		     "F",;
		     "S",;
		     "N"})
   
   ////////////////////////////////
   //Inicio da Gravação de Campos//
   ////////////////////////////////
   cAlias := ""   
   
   ProcRegua(Len(aSX3))

   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
      If !dbSeek(aSX3[i,3])
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         RecLock("SX3",.T.)
		 For j:=1 To Len(aSX3[i])
            If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != NIL
              
               FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
            EndIf
         Next j
         
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i

   If lSX3
      cTexto += "Foram incluídos campos nas seguintes tabelas: " + cAlias + CHR(13) + CHR(10)
   EndIf
   
   cAlias := ""
    
   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aSX6Estrut[j])))
					FieldPut(FieldPos(aSX6Estrut[j]),aSX6[i,j])
				EndIf
			Next j
            dbCommit()
        	MsUnLock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto += 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   Else
      cTexto += 'Parâmetro MV_AVG0141 já existem na base: ' +NL   
   EndIf
   
   ///////////////////////
   //Atualização de Help//
   ///////////////////////

   ////////////
   //Problema//
   ////////////

   // Portugues
   Aadd(aHelpPor,"O Pedido de Venda não poderá ser ")
   Aadd(aHelpPor,"liberado porque está sendo utilizado ")
   Aadd(aHelpPor,"apenas para controle de saldo " )
   Aadd(aHelpPor,"(relacionado ao pedido de exportação).")   
   
   // Espanhol
   Aadd(aHelpSpa,"O Pedido de Venda não poderá ser ")
   Aadd(aHelpSpa,"liberado porque está sendo utilizado ")
   Aadd(aHelpSpa,"apenas para controle de saldo " )
   Aadd(aHelpSpa,"(relacionado ao pedido de exportação).")   

   // Ingles
   Aadd(aHelpEng,"O Pedido de Venda não poderá ser ")
   Aadd(aHelpEng,"liberado porque está sendo utilizado ")
   Aadd(aHelpEng,"apenas para controle de saldo " )
   Aadd(aHelpEng,"(relacionado ao pedido de exportação).")   

   ///////////
   //Solução//
   ///////////

   // Portugues
   Aadd(aSoluPor,"Apenas os Pedidos de Venda relacionados  " )
   Aadd(aSoluPor,"a Embarques poderão ser liberados quando " )
   Aadd(aSoluPor,"o fluxo alternativo de integração entre  " )
   Aadd(aSoluPor,"o SigaEEC e SigaFAT (MV_AVG0141) estiver " )
   Aadd(aSoluPor,"habilitado." )

   // Espanhol
   Aadd(aSoluSpa,"Apenas os Pedidos de Venda relacionados  " )
   Aadd(aSoluSpa,"a Embarques poderão ser liberados quando " )
   Aadd(aSoluSpa,"o fluxo alternativo de integração entre  " )
   Aadd(aSoluSpa,"o SigaEEC e SigaFAT (MV_AVG0141) estiver " )
   Aadd(aSoluSpa,"habilitado." )

   // Ingles
   Aadd(aSoluEng,"Apenas os Pedidos de Venda relacionados  " )
   Aadd(aSoluEng,"a Embarques poderão ser liberados quando " )
   Aadd(aSoluEng,"o fluxo alternativo de integração entre  " )
   Aadd(aSoluEng,"o SigaEEC e SigaFAT (MV_AVG0141) estiver " )
   Aadd(aSoluEng,"habilitado." )
	
   PutHelp("PAVG0005372",aHelpPor,aHelpEng,aHelpSpa,.T.)
   PutHelp("SAVG0005372",aSoluPor,aSoluEng,aSoluSpa,.T.)
    
End Sequence

Return cTexto 

*------------------------*
Static Function UE706753()
*------------------------* 

Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ""
Local cAlias         := "" 
Local cReserv        := ""
Local cUsado         := "" 
Local nI

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))
   If SX3->(MsSeek("Y7_REG_TOT"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
	        cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next  
   EndIf
   
   //Criacao de novo campo na tabela EEC 
   Aadd(aSX3,{"EEC",;	                                                //Arquivo
              "K0",;					                                //Ordem
			  "EEC_PTINT",;                                             //Campo
			  "C",;			                                            //Tipo
		      3,;			                                            //Tamanho
			  0,;							                            //Decimal
			  "Porto Interm.",;                                         //Titulo
			  "Porto Interm.",;                                         //Titulo SPA
			  "Port Interm.",;		                                    //Titulo ENG
			  "Porto Interm.",;	                                        //Descricao
			  "Porto Interm.",;                                         //Descricao SPA
			  "Port Interm.",;      	                                //Descricao ENG
			  "@!",;					                                //Picture
              'Vazio() .OR. ExistCpo("SY9",M->EEC_PTINT,2)',;           //VALID
			  cUsado,;					                                //USADO
			  "",;						                                //RELACAO
			  "EY9",;   		                                        //F3
			  1,;						                                //NIVEL
			  cReserv,;					                                //RESERV
			  "",;						                                //CHECK
			  "",;						                                //TRIGGER
			  "",;						                                //PROPRI
			  "N",;						                                //BROWSE
			  "",;						                                //VISUAL
			  "",;					                                	//CONTEXT
			  "",;						                                //OBRIGAT
			  "",;					                                	//VLDUSER
			  "",;					                                	//CBOX
			  "",;					                                	//CBOX SPA
			  "",;					                                	//CBOX ENG
			  "",;					                                	//PICTVAR
			  "",;                   	                                //WHEN
			  "",;					                                	//INIBRW
			  "",;					                                	//SXG
			  "4",;					                                	//FOLDER			
			  "N"})					                                	//PYME

   ProcRegua(Len(aSX3))                    
   
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !SX3->(DbSeek(IncSpace(aSX3[i][3], 10, .F.)))
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If !Empty(cAlias)
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
   EndIf
     
End Sequence

Return cTexto  





/*
Funcao      : EECAtuSx3
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do sx6 - Parâmetros
Autor       : Igor de Araújo Chiba 
Data/Hora   : 15/08/2008 - 09:00
Revisao     :
Obs.        :
*/

*------------------------* 
Static Function UE706816()
*------------------------* 

Local cTexto := ''

Begin Sequence

   dbSelectArea("SX6") 
   SX6->(DbSetOrder(1))     
   IF !SX6->(DBSEEK(xFilial()+"MV_AVG0161"))
      RecLock("SX6",.T.)
      SX6->X6_FIL     := "  "
      SX6->X6_VAR     := "MV_AVG0161"
      SX6->X6_TIPO    := "L"
      SX6->X6_DESCRIC := "Parâmetro que decide se irá ser impres"
      SX6->X6_DESC1   := "na Commercial Invoice"
      SX6->X6_CONTEUD := "0"
      SX6->X6_CONTSPA := "0"
      SX6->X6_CONTENG := "0"
      SX6->X6_PROPRI  := "S"
      SX6->X6_PYME    := "N"
      cTexto += "O parâmetro MV_AVG0161 foi adicionado." + CHR(13)+CHR(10)
   Else
      cTexto += "O parâmetro MV_AVG0161 não foi alterado"  
   ENDIF

End Sequence

Return cTexto

*-----------------------------------------------------------------------------------*
Static Function UI076013()
*-----------------------------------------------------------------------------------*
Local cTexto    := ''
Local aSIXEstrut:= {}
Local aSIX      := {}
Local lSIX      := .F.
Local i         := 0
Local j         := 0
Local cAlias    := '' 
Local aSX2Estrut:= {}
Local aSX2      := {}
Local lSX2      := .F.
Local aSX3Estrut:= {} 
Local aSX3      := {}
Local lSX3      := .F.
Local cReserv1  := ''
Local cUsado1   := '' 
Local cReserv2  := ''
Local cUsado2   := ''
Local cReserv3  := ''
Local cUsado3   := ''
Local cReserv4  := ''
Local cUsado4   := ''
Local nI
Local hFile, hFile2                                                
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local aMenu      := {}
Local nLidos     := 0 

Private cFile    := "SIGAEIC.xnu"  

Begin Sequence       

// Atualização dos indices na tabela SIX
   aSIXEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

   aadd(aSIX,{"EYZ",;           //Indice
		"1",;                    //Ordem
		"EYZ_FILIAL+EYZ_PO_NUM+EYZ_NR_PRO",;    //Chave
		"PO+No. Proforma",;                     //Descicao Port.
		"PO+No. Proforma",;			            //Descicao Spa.
		"PO+No. Proforma",;			            //Descicao Eng.
		"S",; 					 //Proprietario
		"",;  					 //F3
		"",;  					 //NickName
		"S"}) 					 //ShowPesq

  aadd(aSIX,{"EYZ",;           //Indice
		"2",;                    //Ordem
		"EYZ_FILIAL+EYZ_PO_NUM",;    //Chave
		"PO",;                     //Descicao Port.
		"PO",;			            //Descicao Spa.
		"PO",;			            //Descicao Eng.
		"S",; 					 //Proprietario
		"",;  					 //F3
		"",;  					 //NickName
		"S"}) 					 //ShowPesq
   
   
   aadd(aSIX,{"EW0",;           //Indice
		"1",;                   //Ordem
		"EW0_FILIAL+EW0_PO_NUM+EW0_NR_PRO+EW0_POSICA",;    //Chave
		"PO+No. Proforma+Posicao",;                        //Descicao Port.
		"PO+No. Proforma+Posicao",;			               //Descicao Spa.
		"PO+No. Proforma+Posicao",;			               //Descicao Eng.
		"S",; 					 //Proprietario
		"",;  					 //F3
		"",;  					 //NickName
		"S"}) 					 //ShowPesq
   
   
   aadd(aSIX,{"EW0",;           //Indice
		"2",;                   //Ordem
		"EW0_FILIAL+EW0_PO_NUM+EW0_POSICA",;              //Chave
		"PO+Posica",;                                     //Descicao Port.
		"PO+Posica",;			                          //Descicao Spa.
		"PO+Posica",;			                          //Descicao Eng.
		"S",; 					 //Proprietario
		"",;  					 //F3
		"",;  					 //NickName
		"S"}) 					 //ShowPesq
   
   ProcRegua(Len(aSIX))

   dbSelectArea("SIX")
   SIX->(DbSetOrder(1))	

   For i:= 1 To Len(aSIX)
       If !Empty(aSIX[i,1])
	       If !MsSeek(aSIX[i,1]+aSIX[i,2])
		      RecLock("SIX",.T.)
			  lDelInd := .F.
		   Else
			  RecLock("SIX",.F.)
			  lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		   EndIf
		
		   If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aSIXEstrut[j])>0
					FieldPut(FieldPos(aSIXEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] +CHR(13)+CHR(10) )
            If lDelInd
			   #IFDEF TOP
			      TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
               #ENDIF
		    Endif	
		 EndIf
	 	 IncProc("Atualizando índices...")
	   EndIf
	   If lSix
	      cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
       EndIf
   Next i
//////////////////////      
//Criação de Tabelas// 
//////////////////////

// Atualiza SX2 
   aSX2Estrut:= { "X2_CHAVE","X2_PATH"  ,"X2_ARQUIVO"  ,"X2_NOME" ,"X2_NOMESPA","X2_NOMEENG","X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,;
        	   "X2_TTS","X2_UNICO","X2_PYME"}

   //Criacao de novo campo na tabela EES
   Aadd(aSX2,{"EYZ",;    //Chave
              "\DATA\",; //Pasta
	          "EYZ010",; //Arquivo
              "CAPA PROFORMA",; //Descrição
              "CAPA PROFORMA",; //Descricao SPA
              "CAPA PROFORMA",; //Descricao ENG
                   ,; //Rotina
              "E"  ,; //Modo
                   ,; //Deletado
                   ,; //TTS
                   ,; //Unico
                   }) //PYME

   Aadd(aSX2,{"EW0",;    //Chave
              "\DATA\",; //Pasta
	          "EW0010",; //Arquivo
              "ITENS PROFORMA",; //Descrição
              "ITENS PROFORMA",; //Descricao SPA
              "ITENS PROFORMA",; //Descricao ENG
                   ,; //Rotina
              "E"  ,; //Modo
                   ,; //Deletado
                   ,; //TTS
                   ,; //Unico
                   }) //PYME
   
   
   ProcRegua(Len(aSX2))

   SX2->(DbSetOrder(1))

   For i:= 1 To Len(aSX2)
       If !Empty(aSX2[i][1])
		  If !SX2->(dbSeek(aSX2[i,1]))
		     lSX2	:= .T.
			 If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
				aAdd(aArqUpd,aSX2[i,1])
			 EndIf
			 RecLock("SX2",.T.)
			 For j:=1 To Len(aSX2[i])
				 If FieldPos(aSX2Estrut[j])>0 .And. aSX2[i,j] != NIL
					FieldPut(FieldPos(aSX2Estrut[j]),aSX2[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  Endif
	   EndIf
   Next i

   If lSX2
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
   EndIf
   
/////////////////////      
//Criação de Campos// 
///////////////////// 

aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
               "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
               "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
               "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME" }


DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo Usado
SX3->(DbSetOrder(2))     
If SX3->(MsSeek("W3_FABR"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv1 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado1  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("W3_REG_TRI"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv2 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado2  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf
     
If SX3->(MsSeek("WD_DTLANC"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv3 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado3  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("W3_QTD_LI"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv4 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado4  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

cAlias := ""
 
     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "01",;					   //Ordem
			  "EYZ_FILIAL",;	           //Campo    
			  "C",;			               //Tipo
		       2,;			               //Tamanho
			   0,;						   //Decimal
			  "Filial",;                   //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Filial",;                   //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;           			   //VALID
			  "",;   	   				   //USADO
			  "",;					       //RELACAO
			  ,;						   //F3
			   1,;						   //NIVEL
			  "",;			    	       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "S"})						   //PYME  

     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "02",;					   //Ordem
			  "EYZ_PO_NUM",;	           //Campo    
			  "C",;			               //Tipo
		       15,;			               //Tamanho
			   0,;						   //Decimal
			  "No. P.O.",;                 //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "No. P.O.",;                 //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "PO570Valid('EYZ_PO_NUM')",;//VALID
			  cUsado1,;   	               //USADO
			  "",;   					   //RELACAO
			  "SW2",;					   //F3
			   1,;						   //NIVEL
			  cReserv1,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  "lIncluir",;				   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "03",;					   //Ordem
			  "EYZ_NR_PRO",;	           //Campo    
			  "C",;			               //Tipo
		       15,;			               //Tamanho
			   0,;						   //Decimal
			  "No.Proforma",;              //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "No.Proforma",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "PO570Valid('EYZ_NR_PRO')",;//VALID
			  cUsado1,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv1,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  "lIncluir",;				   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  


     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "04",;					   //Ordem
			  "EYZ_DT_PRO",;	           //Campo    
			  "D",;			               //Tipo
		       8,;			               //Tamanho
			   0,;						   //Decimal
			  "Dt Proforma",;              //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Dt Proforma",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@D",;    			       //Picture
			  "",;                         //VALID
			  cUsado4,;   	               //USADO
			  "CTOD('')",;   			   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv4,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  


    
     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "05",;					   //Ordem
			  "EYZ_DT_EMB",;	           //Campo    
			  "D",;			               //Tipo
		       8,;			               //Tamanho
			   0,;						   //Decimal
			  "Dt Embarque",;              //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Dt Embarque",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@D",;    			       //Picture
			  "",;                         //VALID
			  cUsado4,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv4,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "06",;					   //Ordem
			  "EYZ_OBS1",;	               //Campo    
			  "C",;			               //Tipo
		      45,;			               //Tamanho
			   0,;						   //Decimal
			  "Obs1",;                     //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Observação1",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "07",;					   //Ordem
			  "EYZ_OBS2",;	               //Campo    
			  "C",;			               //Tipo
		      45,;			               //Tamanho
			   0,;						   //Decimal
			  "Obs2",;                     //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Observação2",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "08",;					   //Ordem
			  "EYZ_OBS3",;	               //Campo    
			  "C",;			               //Tipo
		      45,;			               //Tamanho
			   0,;						   //Decimal
			  "Obs3",;                     //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Observação3",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "09",;					   //Ordem
			  "EYZ_OBS4",;	               //Campo    
			  "C",;			               //Tipo
		      45,;			               //Tamanho
			   0,;						   //Decimal
			  "Obs4",;                     //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Observação4",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "10",;					   //Ordem
			  "EYZ_OBS5",;	               //Campo    
			  "C",;			               //Tipo
		      45,;			               //Tamanho
			   0,;						   //Decimal
			  "Obs5",;                     //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Observação5",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "01",;					   //Ordem
			  "EW0_FILIAL",;	           //Campo    
			  "C",;			               //Tipo
		       2,;			               //Tamanho
			   0,;						   //Decimal
			  "Filial",;                   //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Filial",;                   //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;           			   //VALID
			  "",;   	   				   //USADO
			  "",;					       //RELACAO
			  ,;						   //F3
			   1,;						   //NIVEL
			  "",;			    	       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "S"})						   //PYME  

     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "02",;					   //Ordem
			  "EW0_PO_NUM",;	           //Campo    
			  "C",;			               //Tipo
		       15,;			               //Tamanho
			   0,;						   //Decimal
			  "No. P.O.",;                 //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "No. P.O.",;                 //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  ,;					       //F3
			   1,;						   //NIVEL
			  cReserv2,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ".F.",;					   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "03",;					   //Ordem
			  "EW0_NR_PRO",;	           //Campo    
			  "C",;			               //Tipo
		       15,;			               //Tamanho
			   0,;						   //Decimal
			  "No.Proforma",;              //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "No.Proforma",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  


     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "04",;					   //Ordem
			  "EW0_POSICA",;	           //Campo    
			  "C",;			               //Tipo
		       4,;			               //Tamanho
			   0,;						   //Decimal
			  "Posicao",;                  //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Posicao",;                  //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "9999",;    			       //Picture
			  "",;                         //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv2,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ".F.",;					   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "05",;					   //Ordem
			  "EW0_COD_I",;	               //Campo    
			  "C",;			               //Tipo
		       15,;			               //Tamanho
			   0,;						   //Decimal
			  "Codigo Item",;              //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Codigo Item",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  ,;					       //F3
			   1,;						   //NIVEL
			  cReserv2,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ".F.",;					   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "06",;					   //Ordem
			  "EW0_QTDE",;	               //Campo    
			  "N",;			               //Tipo
		       13,;			               //Tamanho
			   5,;						   //Decimal
			  "Quantidade",;               //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Quantidade",;               //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 9,999,999.99999",;       //Picture
			  "PO570Valid('EW0_QTDE')",;  //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  ,;					       //F3
			   1,;						   //NIVEL
			  cReserv2,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;					       //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "07",;					   //Ordem
			  "EW0_SALDO",;	               //Campo    
			  "N",;			               //Tipo
		       13,;			               //Tamanho
			   5,;						   //Decimal
			  "Saldo",;                    //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Saldo",;                    //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 9,999,999.99999",;       //Picture
			  "",;                         //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  ,;					       //F3
			   1,;						   //NIVEL
			  cReserv2,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "V",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ".F.",;					   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  


DbSelectArea("SX3")
SX3->(DbSetOrder(2))

//Para inclusão   
For i:= 1 To Len(aSX3)
   If !DbSeek(aSX3[i,3]) 
      If !(aSX3[i,1]$cAlias) 
         lSX3	:= .T.
         cAlias  += aSX3[i,1]+"/"
         aAdd(aArqUpd,aSX3[i,1])
      EndIf
      RecLock("SX3",.T.)
      For j:=1 To Len(aSX3[i])
         If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != Nil              
            FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
         EndIf   
      Next j                      
      dbCommit()
      MsUnLock()
      IncProc("Atualizando Dicionario de Dados...")                     
      cTexto += "Campo "+ Alltrim(aSX3[i,3])+ " incluso com Sucesso" +CHR(13)+CHR(10)  
   EndIf  
Next i   


hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
IF fError() <> 0
   MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
   lRet := .F.
   Break
Endif
    
//Verifica o Tamaqnho total do arquivo
nSize := fSeek(hFile,0,2)
   
//Posiciona no Inicio do Arquivo
FSeek(hFile,0)      
   
Do While nLidos < nSize
      
   nLidos += LerLinha(hFile,@cLine,nSize)

   IF Empty(cLine)
      Loop
   Endif
      
   aAdd(aMenu,Alltrim(cLine)) 
EndDo
   
//Fecha arquivo
FClose(hFile)
   
nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == "<FUNCTION>EICPO557</FUNCTION>"})
   
If nPos > 0 
   aMenu[nPos] := "<FUNCTION>EICPO570</FUNCTION>"
   cTexto += "Menu atualizado com sucesso!"
   If AT("3",aMenu[nPos + 1]) > 0
      aMenu[nPos + 1] := "<Type>1</Type>" 
   Endif
Else
   cTexto += "Não foi necessária a alteração!"
EndIf 
   
hFile2 := FCreate(cFile,0)
      
//Renomeia o menu antigo
FRename(cFile,"MENU_OLD.XNU")
   
For nInc := 1 to Len(aMenu)
   cBuffer += aMenu[nInc] + CHR(13)+CHR(10)
Next    

//MsgInfo("Menu Atualizado","Aviso")
Fwrite(hFile2,cBuffer,Len(cBuffer))  

fClose(hFile2)         

End Sequence

Return cTexto              

*-------------------------*
Static Function UI707412()
*-------------------------*
Local cTexto := ""
Local cCampo := {"EIJ_ALUPIS","EIJ_ALUCOF"}
Local i
    
for i:=1 to Len(cCampo)
   SX3->(DbSetOrder(2))
   If SX3->(DBSeek(cCampo[i]))  
      RecLock("SX3",.F.)
      SX3->X3_TAMANHO := 10
      SX3->X3_DECIMAL := 5
      SX3->(MSUnLock())
      cTexto += "O campo X3_TAMANHO e X3_DECIMAL de "+cCampo[i]+" foram atualizados com sucesso."+CHR(13)+CHR(10)
   Else
      cTexto += "ATENCAO: Os campos não foram encontrados no SX3." + CHR(13)+CHR(10) 
   EndIf
Next

Return cTexto

*------------------------*
Static Function UI707734()
*------------------------*
Local cTexto         := ''

Begin Sequence                  

   SX3->(DbSetOrder(2))
   If SX3->(DbSeek(AvKey("WB_EVENT","X3_CAMPO")))
      RecLock("SX3",.F.)   
      SX3->X3_VALID := "ExistCpo('EC6',(Alltrim('IMPORT'+M->WB_EVENT+'    '))) .or. ExistCpo('EC6',(Alltrim('IMPORT'+M->WB_EVENT+'1000')))"
      SX3->(MsUnlock())
      cTexto += 'Valid do campo WB_EVENT atualizado com Sucesso' +CHR(13)+CHR(10)
   Else
      cTexto += 'Campo WB_EVENT não encontrado na Base de Dados' +CHR(13)+CHR(10)         
   EndIf                                  
   
   SXB->(DbSetOrder(1))
   If SXB->(DbSeek("EFE"+Space(3)+"6"))
      RecLock("SXB",.F.)
      SXB->XB_CONTEM := "(Alltrim(EC6_IDENTC)=='1000' .Or. Empty(EC6_IDENTC) ) .And. EC6_TPMODU=='IMPORT'"     
      SXB->(MsUnlock())      
      cTexto += 'Verificação da Consulta EFE utilizada no campo WB_EVENT concluída com Sucesso'+CHR(13)+CHR(10)
   Else
      cTexto += 'Filtro da Consulta Padrão EFE não existe na Base. Entre em contato com o Suporte Average!'+CHR(13)+CHR(10)
   EndIf
      
End Sequence

Return cTexto  


/*
Funcao      : UE706463
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx6 - Parametros
Autor       : Saimon Vinicius Gava
Data/Hora   : 25/08/08
Revisao     :
Obs.        :
*/
*-----------------------------*
Static Function UE706463()
*-----------------------------*
Local aSX6           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX6	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criacao de novo parâmetro no dicionário SX6
      aadd(aSX6,{	Space(2),; 			//Filial
		"MV_AVG0169",;	    //Variavel
		"C",;				//Tipo
		"Define se sera habilitado  mensagem de liquidar sa",;
		"",;
		"",;
		"ldo ao ser realizada alguma alteracao no pedido.",;
		"",;
		"",;
		"1=Sim,2=Nao e elimina residuos,3=Nao e nao elimina",;
		"",;
		"",;
		"1",;
		"1",;
		"1",;
		"S",;
		"N"})

   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
            dbCommit()
        	MsUnLock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   EndIf

End Sequence

Return cTexto

/*
Funcao      : UI076100
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Funcao de processamento da gravacao do SIX - Indices
Autor       : SVG - Saimon Vinicius Gava
Data/Hora   : 26/08/08
Revisao     :
Obs.        :
*/
*----------------------------------*
Static Function UI076100()
*----------------------------------*
Local cTexto    := ''
Local lSix      := .F.



dbSelectArea("SIX")
SIX->(DbSetOrder(1))	
If SIX->(DBSEEK("SWH"+"1"))
   RecLock("SIX",.F.)
   CHAVE:="WH_FILIAL+WH_PO_NUM+STR(WH_NR_CONT,4,0)+WH_DESPESA"
   SIX->(MSUNLOCK())
   lSix      := .T.   
EndIf

DBSelectArea("SX3")
SX3->(DBSETORDER(2))
If SX3->(DBSEEK("WH_NR_CONT"))
   If AVSX3("WH_NR_CONT",3) <> 4
      RecLock("SX3",.F.)
      X3_TAMANHO := 4
      SX3->(MSUNLOCK())
      aAdd(aArqUpd,"SWH")
      cTexto += "Campo atualizado com sucesso  : WH_NR_CONT "+CHR(10)
   EndIf
EndIf

If lSix
	cTexto += "Índices atualizados  : SWH "+CHR(13)+CHR(10)
EndIf

Return cTexto
/*
Funcao      : UI707139
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização do campo X3_INIBRW da tabela SX3  do Campo YU_DESC	
Autor       : SVG - Saimon Vinicius Gava
Data/Hora   : 26/08/08
Revisao     :
Obs.        :
*/
*-----------------------------------*
Static Function UI707139()
*-----------------------------------*
 
Local cTexto := ''

Begin Sequence

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If SX3->(DbSeek("YU_DESC"))
   RecLock("SX3", .F.)
   SX3->X3_INIBRW   := 'EICTE110DESCR(SYU->YU_TIP_CAD)'
   SX3->X3_RELACAO  := 'EICTE110DESCR(SYU->YU_TIP_CAD)'
   SX3->(MsUnlock())
   cTexto := "Campo YU_DESC atualizado com sucesso." 
EndIf

End Sequence

Return cTexto

*-------------------------*
Static Function UI047187()
*-------------------------* 

Local aSX3           := {}
Local aSX7           := {}
Local aSX3Estrut     := {}
Local aSX7Estrut     := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local lSX7	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI
Local cOrdemSAK
Local cOrdemSC7
Local cOrdemSW2
Local cOrdemSY1
Local nOrdem

Begin Sequence
   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
         	      "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	      "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EE1_TIPREL")) //Este é um campo não usado
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf
   
   SX3->(DbSetOrder(1))     
   If SX3->(AvSeekLast("SAK"))
      cOrdemSAK := SX3->X3_ORDEM
   EndIf

   If SX3->(AvSeekLast("SC7"))
      cOrdemSC7 := SX3->X3_ORDEM
   EndIf

   If SX3->(AvSeekLast("SW2"))
      cOrdemSW2 := SX3->X3_ORDEM
   EndIf

   If SX3->(AvSeekLast("SY1"))
      cOrdemSY1 := SX3->X3_ORDEM
   EndIf
   

   nOrdem := Hex2Dec(cOrdemSAK)
   nOrdem += 1
   nOrdem := Dec2Hex(nOrdem)
   Aadd(aSX3,{"SAK",;	                               //ARQUIVO
              Alltrim(nOrdem),;        	               //ORDEM
			  "AK_MOEDA",;				               //CAMPO
			  "N",;			                           //TIPO
		      1,;			                           //TAMANHO
			  0,;							           //DECIMAL
			  "Moeda",;                                //TITULO
			  "Moeda",;	                               //TITULO SPA
			  "Moeda",;		                           //TITULO ENG
			  "Moeda do Limite",;                      //DESCRICAO
			  "Moeda do Limite",;                      //DESCRICAO SPA
			  "Moeda do Limite",;	                   //DESCRICAO ENG
			  "@E 9",;					               //PICTURE
			  "M->AK_MOEDA < 6",;					   //VALID
			  cUsado,;					               //USADO
			  "1",;						               //RELACAO
			  "",;						               //F3
			  1,;						               //NIVEL
			  cReserv,;					               //RESERV
			  "",;						               //CHECK
			  "S",;						               //TRIGGER
			  "S",;					 	               //PROPRI
			  "N",;						               //BROWSE
			  "",;						               //VISUAL
			  "",;						               //CONTEXT
			  "",;					 	               //OBRIGAT
			  "",;						               //VLDUSER
			  "",;						               //CBOX
			  "",;						               //CBOX SPA
			  "",;						               //CBOX ENG
			  "",;						               //PICTVAR
			  "cModulo <> "+CHR(34)+"EIC"+CHR(34) ,;   //WHEN
			  "",;						               //INIBRW
			  "",;	                				   //SXG
			  "",;						               //FOLDER			
			  "N"})					 	               //PYME

   nOrdem := Hex2Dec(cOrdemSW2)
   nOrdem += 2
   nOrdem := Dec2Hex(nOrdem)  
   Aadd(aSX3,{"SAK",;	                               //ARQUIVO
              Alltrim(nOrdem),;                        //ORDEM
			  "AK_MOE_EIC",;				           //CAMPO
			  "C",;			                           //TIPO
		      3,;			                           //TAMANHO
			  0,;							           //DECIMAL
			  "Moeda",;                                //TITULO
			  "Moeda",;	                               //TITULO SPA
			  "Moeda",;		                           //TITULO ENG
			  "Moeda",;                                //DESCRICAO
			  "Moeda",;                                //DESCRICAO SPA
			  "Moeda",;	                               //DESCRICAO ENG
			  "@!",;	 				               //PICTURE
			  "ExistCpo("+CHR(34)+"SYF"+CHR(34)+",M->AK_MOE_EIC)",;  //VALID
			  cUsado,;					               //USADO
			  "",;              			           //RELACAO
			  "SYF",;    				               //F3
			  1,;						               //NIVEL
			  cReserv,;					               //RESERV
			  "",;						               //CHECK
			  "S",;						               //TRIGGER
			  "S",;					 	               //PROPRI
			  "N",;						               //BROWSE
			  "",;						               //VISUAL
			  "",;						               //CONTEXT
			  "",;					 	               //OBRIGAT
			  "",;						               //VLDUSER
			  "",;						               //CBOX
			  "",;						               //CBOX SPA
			  "",;						               //CBOX ENG
			  "",;						               //PICTVAR
			  "",;                                     //WHEN
			  "",;						               //INIBRW
			  "",;	                				   //SXG
			  "",;						               //FOLDER			
			  "N"})					 	               //PYME
   
   nOrdem := Hex2Dec(cOrdemSC7)
   nOrdem += 1
   nOrdem := Dec2Hex(nOrdem)
   Aadd(aSX3,{"SC7",;	                                            //ARQUIVO
              Alltrim(nOrdem),;        	                //ORDEM
			  "C7_PO_EIC",;				                            //CAMPO
			  "C",;			                                        //TIPO
		      15,;			                                        //TAMANHO
			  0,;							                        //DECIMAL
			  "Num. PO",;                                           //TITULO
			  "Num. PO",;	                                        //TITULO SPA
			  "Num. PO",;		                                    //TITULO ENG
			  "Num. PO EIC",;                                       //DESCRICAO
			  "Num. PO EIC",;                                       //DESCRICAO SPA
			  "Num. PO EIC",;	                                    //DESCRICAO ENG
			  "@!",;	 				                            //PICTURE
			  "",;                                                  //VALID
			  cUsado,;					                            //USADO
			  "",;                 		                            //RELACAO
			  "",;    				                                //F3
			  1,;						                            //NIVEL
			  cReserv,;					                            //RESERV
			  "",;						                            //CHECK
			  "",;						                            //TRIGGER
			  "S",;					 	                            //PROPRI
			  "N",;						                            //BROWSE
			  "",;						                            //VISUAL
			  "",;						                            //CONTEXT
			  "",;					 	                            //OBRIGAT
			  "",;						                            //VLDUSER
			  "",;						                            //CBOX
			  "",;						                            //CBOX SPA
			  "",;						                            //CBOX ENG
			  "",;						                            //PICTVAR
			  "",;                                                  //WHEN
			  "",;						                            //INIBRW
			  "",;	                				                //SXG
			  "",;						                            //FOLDER			
			  "N"})					 	                            //PYME

   nOrdem := Hex2Dec(cOrdemSW2)
   nOrdem += 1
   nOrdem := Dec2Hex(nOrdem)
   Aadd(aSX3,{"SW2",;	                                            //ARQUIVO
              Alltrim(nOrdem),;	                                    //ORDEM
			  "W2_CONAPRO",;				                        //CAMPO
			  "C",;			                                        //TIPO
		      1,;			                                        //TAMANHO
			  0,;							                        //DECIMAL
			  "Controle Ap.",;                                      //TITULO
			  "Controle Ap.",;	                                    //TITULO SPA
			  "Controle Ap.",;		                                //TITULO ENG
			  "Controle de Aprovação.",;                            //DESCRICAO
			  "Controle de Aprovação",;                             //DESCRICAO SPA
			  "Controle de Aprovação",;	                            //DESCRICAO ENG
			  "!",;	 				                                //PICTURE
			  "",;                                                  //VALID
			  cUsado,;					                            //USADO
			  "",;		                            //RELACAO
			  "",;    				                                //F3
			  1,;						                            //NIVEL
			  cReserv,;					                            //RESERV
			  "",;						                            //CHECK
			  "",;						                            //TRIGGER
			  "S",;					 	                            //PROPRI
			  "N",;						                            //BROWSE
			  "V",;						                            //VISUAL
			  "",;						                            //CONTEXT
			  "",;					 	                            //OBRIGAT
			  "",;						                            //VLDUSER
			  "",;						                            //CBOX
			  "",;						                            //CBOX SPA
			  "",;						                            //CBOX ENG
			  "",;						                            //PICTVAR
			  "",;                                                  //WHEN
			  "",;						                            //INIBRW
			  "",;	                				                //SXG
			  "",;						                            //FOLDER			
			  "N"})					 	                            //PYME

   nOrdem := Hex2Dec(cOrdemSY1)
   nOrdem += 1
   nOrdem := Dec2Hex(nOrdem)
   Aadd(aSX3,{"SY1",;	                                            //ARQUIVO
              Alltrim(nOrdem),;                                     //ORDEM
			  "Y1_GRAPROV",;				                        //CAMPO
			  "C",;			                                        //TIPO
		      6,;			                                        //TAMANHO
			  0,;							                        //DECIMAL
			  "Grupo Aprov.",;                                      //TITULO
			  "Grupo Aprov.",;	                                    //TITULO SPA
			  "Grupo Aprov.",;		                                //TITULO ENG
			  "Grupo de Aprovação.",;                               //DESCRICAO
			  "Grupo de Aprovação",;                                //DESCRICAO SPA
			  "Grupo de Aprovação",;	                            //DESCRICAO ENG
			  "@!",;	 				                            //PICTURE
			  "ExistCpo("+CHR(34)+"SAL"+CHR(34)+",M->Y1_GRAPROV)",;  //VALID
			  cUsado,;					                            //USADO
			  "",;						                            //RELACAO
			  "SAL",;    				                            //F3
			  1,;						                            //NIVEL
			  cReserv,;					                            //RESERV
			  "",;						                            //CHECK
			  "",;						                            //TRIGGER
			  "S",;					 	                            //PROPRI
			  "N",;						                            //BROWSE
			  "",;						                            //VISUAL
			  "",;						                            //CONTEXT
			  "",;					 	                            //OBRIGAT
			  "",;						                            //VLDUSER
			  "",;						                            //CBOX
			  "",;						                            //CBOX SPA
			  "",;						                            //CBOX ENG
			  "",;						                            //PICTVAR
			  "",;                                                  //WHEN
			  "",;						                            //INIBRW
			  "",;	                				                //SXG
			  "",;						                            //FOLDER			
			  "N"})					 	                            //PYME
   
   
   aSX7Estrut:= { "X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE",;
         	      "X7_CONDIC","X7_PROPRI"}


   Aadd(aSX7,{"AK_MOEDA",;                             //CAMPO
              "001",;		            			   //SEQUENCIA
			  "M->AK_MOE_EIC:=If(M->AK_MOEDA>0,SYF->YF_MOEDA, SPACE(LEN(SYF->YF_MOEDA)))",; //REGRA
			  "AK_MOE_EIC",;		                   //CONTRA-DOMINIO
		      "P",;			                           //TIPO
			  "S",;							           //SEEK
			  "SYF",;                                  //ALIAS
			  1,;	                                   //ORDEM
			  "xFilial("+CHR(34)+"SYF"+CHR(34)+")+&("+CHR(34)+"MV_SIMB"+CHR(34)+"STR(M->AK_MOEDA,1))",; //CHAVE
			  "M->AK_MOEDA > 0",;                      //CONDIÇÂO
			  "S"})                                    //PROPRI
              
   Aadd(aSX7,{"AK_MOE_EIC",;                           //CAMPO
              "001",;		            			   //SEQUENCIA
			  "M->AK_MOEDA:=SYF->YF_MOEFAT",;          //REGRA
			  "AK_MOEDA",;		                       //CONTRA-DOMINIO
		      "P",;			                           //TIPO
			  "N",;							           //SEEK
			  "",;                                     //ALIAS
			  0,;	                                   //ORDEM
			  "",;                                     //CHAVE
			  "",;                                     //CONDIÇÂO
			  "S"})                                     //PROPRI
   
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !DbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i
   
   ProcRegua(Len(aSX7))

   SX7->(DbSetOrder(1))	

   For i:= 1 To Len(aSX7)
       If !Empty(aSX7[i][1])
		  If !SX7->(DbSeek(aSX7[i,1]))
		     lSX7	:= .T.
			 RecLock("SX7",.T.)
			 For j:=1 To Len(aSX7[i])
				 If FieldPos(aSX7Estrut[j])>0 .And. aSX7[i,j] != Nil
					FieldPut(FieldPos(aSX7Estrut[j]),aSX7[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Gatilhos...") //
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)       
   Else
      cTexto := 'As atualizações já ocorreram neste ambiente' +cAlias+CHR(13)+CHR(10)       
   EndIf

End Sequence

Return cTexto

*-------------------------*
Static Function UI707857()
*-------------------------*
Local cTexto := ''


SX6->(DBSETORDER(1))

IF !SX6->(DBSEEK(xFilial()+"MV_AVG0170"))
   RecLock("SX6",.T.)
   SX6->X6_FIL     := "  "
   SX6->X6_VAR     := "MV_AVG0170"
   SX6->X6_TIPO    := "L"
   SX6->X6_DESCRIC := "Define se habilita Controle de Alcadas no EIC"
   SX6->X6_DSCSPA  := "Define se habilita Controle de Alcadas no EIC"
   SX6->X6_DSCENG  := "Define se habilita Controle de Alcadas no EIC"
   SX6->X6_CONTEUD := "F"
   SX6->X6_CONTSPA := "F"
   SX6->X6_CONTENG := "F"
   SX6->X6_PROPRI  := "S"
   SX6->X6_PYME    := "N"
   cTexto += "MV_AVG0170 adicionado." + CHR(13)+CHR(10)
ENDIF

cTexto := IF(!Empty(cTexto), cTexto, 'Este update já foi executado neste ambiente.')

Return cTexto

/*
Funcao      : UI707758
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Funcao de processamento da atualização da tabela SYA - Paises
Autor       : Saimon Vinicius Gava
Data/Hora   : 29/08/08
Revisao     :
Obs.        :
*/
*----------------------------------*
Static Function UI707758()
*----------------------------------*

Local cTexto    := '' , i
Local lSya      := .F.
Local aSYA      := {}
     //        CODGI / SISEXP
	aadd(aSYA,{"072","0728"})
	aadd(aSYA,{"111","1112"})
	aadd(aSYA,{"310","0310"})
	aadd(aSYA,{"163","1635"})
	aadd(aSYA,{"239","2399"})
	aadd(aSYA,{"285","2852"})
	aadd(aSYA,{"345","3450"})
	aadd(aSYA,{"358","3573"})
	aadd(aSYA,{"399","3999"})
	aadd(aSYA,{"497","4979"})
	aadd(aSYA,{"548","5487"})
	aadd(aSYA,{"583","5452"})
	aadd(aSYA,{"697","6971"})
	aadd(aSYA,{"764","7641"})
	aadd(aSYA,{"823","8230"})
	aadd(aSYA,{"890","8907"})
	aadd(aSYA,{"625","6254"})
	aadd(aSYA,{"452","4525"})
		
ProcRegua(Len(aSYA))
If CHKFILE("SYA")
   dbSelectArea("SYA")
   SYA->(DbSetOrder(1))	

   For i:= 1 To Len(aSYA)
      If !Empty(aSYA[i,1])
	     If SYA->(dbseek(xfilial("SYA")+aSYA[i,1])) .And. Empty(SYA->YA_SISEXP)
		    RecLock("SYA",.f.)
			SYA->YA_SISEXP := aSYA[i,2]      
			MsUnLock()
			lSya:= .T.
		 EndIf
	  EndIf
   Next i

   If lSya
      cTexto += "Tabela SYA Atualizada com sucesso."
   EndIf
Else
   cTexto += "Não foi possivel atualizar a tabela SYA, pois a mesma não existe." 
EndIf
  
Return cTexto

*------------------------*
Static Function UF706735()
*------------------------*

//Parâmetros
Local aSX6       := {}
Local aSX6Estrut := {}
Local lSX6       := .F.

Local cTexto     := ""   
Local i          := 0
Local j          := 0                                                       

Begin Sequence

   DbSelectArea("SX6")
   SX6->(DbSetOrder(1))
   If SX6->(DbSeek(xFilial("SX6")+"MV_EFF0006"))
      cTexto+= "Parâmetro MV_EFF0006 já está criado no dicionário."
   Else   

      aSX6Estrut:= { "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO"    ,"X6_DESCRIC" ,"X6_DSCSPA"  ,"X6_DSCENG"  ,"X6_DESC1"  ,"X6_DSCSPA1" ,"X6_DSCENG1" ,;
                     "X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"}  
      
      //         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                       ,"X6_DSCSPA"                                        ,"X6_DSCENG"                                        ,"X6_DESC1"                           ,"X6_DSCSPA1"                         ,"X6_DSCENG1"                         ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI"   ,"X6_PYME"
      Aadd(aSX6,{ "  "       ,"MV_EFF0006" ,"L"       ,"Define se o contrato de Pre-Pagamento de Cliente" ,"Define se o contrato de Pre-Pagamento de Cliente" ,"Define se o contrato de Pre-Pagamento de Cliente" ,"ira gerar adiantamento no SigaEEC." ,"ira gerar adiantamento no SigaEEC." ,"ira gerar adiantamento no SigaEEC." ,""          ,""           ,""           ,".F."        ,".F."        ,".F."        ,"S"           ,"N"      })   
  
      cAlias := ""   
   
      ProcRegua(Len(aSX6))

      DbSelectArea("SX6")
      SX6->(DbSetOrder(1))

      For i:= 1 To Len(aSX6)
         If !dbSeek(aSX6[i,1]+aSX6[i,2])
            If !(aSX6[i,2]$cAlias)
               lSX6	:= .T.
               cAlias  += aSX6[i,2]+"/"
            EndIf
            RecLock("SX6",.T.)
         For j:=1 To Len(aSX6[i])
               If FieldPos(aSX6Estrut[j])>0 .And. aSX6[i,j] != NIL
                  FieldPut(FieldPos(aSX6Estrut[j]),aSX6[i,j])
               EndIf
            Next j                                                    
            dbCommit()
            MsUnLock()
            IncProc("Atualizando Dicionario de Dados...") //
         Endif
         Next i
      
       If lSX6
         cTexto += 'Foram incluídos os seguintes parâmetros : ' + cAlias + CHR(13) + CHR(10)
       EndIf
    EndIf
End Sequence

Return cTexto

*------------------------*
Static Function UE076219()
*------------------------*
//Campos
Local aSX3           := {}
Local aSX3Estrut     := {}
Local lSX3           := .F.

Local cTESReserv     := ""
Local cTESUsado      := ""
Local cCFReserv      := ""
Local cCFUsado       := ""

Local cAlias         := ""
Local cTexto         := ""

Local nI             := 0
Local i              := 0
Local j              := 0

Begin Sequence
   
   //Campos
   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
                  "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
                  "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}


   
   //Utiliza o X3_RESERV e X3_USADO de campos padrão.
   DbSelectArea("SX3") 
   SX3->(DbSetOrder(2))     
   
   //Reserv e Usado do campo Tipo de Entrada e Saída (TES).
   If SX3->(DbSeek("EE8_TES"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cTESReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cTESUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf

   //Reserv e Usado do campo Cod. Fiscal (CF).
   If SX3->(DbSeek("EE8_CF"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cCFReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cCFUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf
   
   /////////////////////////////////////////////////////////
   //Dados para inclusão de novos campos no dicionário SX3//
   /////////////////////////////////////////////////////////
   Aadd(aSX3,{"EE9",;	                    		//Arquivo
              "A3",;			            		//Ordem
              "EE9_TES",;   	            		//Campo    
			  "C",;	                        		//Tipo
		      3,; 	                        		//Tamanho
			  0,;                           		//Decimal
			  "Tipo Saida",;    	        		//Titulo
			  "Tipo Salida",;	            		//Titulo SPA
			  "Outflow Type",;	           		    //Titulo ENG
			  "Tipo de Saida do Item",;        	    //Descricao
			  "Tipo de Salida del Item",;   		//Descricao SPA
			  "Item Outflow Type",; 	      		//Descricao ENG
			  "@9",;					       		//Picture
			  "NaoVazio() .And. ExistCpo('SF4')",;  //Valid
			  cTESUsado,;					    	//Usado
			  "" ,;					               	//Relacao
			  "SF4" ,;							    //F3
			  1 ,;	  						        //NIVEL
			  cTESReserv,;			    	        //RESERV
			  "" ,;								    //CHECK
			  "" ,;								    //TRIGGER
			  "S",;							        //PROPRI
			  "N",;					        		//BROWSE
			  "A",;							        //VISUAL
			  "R",;						         	//CONTEXT
			  "" ,;							        //OBRIGAT
			  "" ,;								    //VLDUSER
			  "" ,;				                    //CBOX
			  "" ,;	            		          	//CBOX SPA
			  "" ,;		                		    //CBOX ENG
			  "" ,;								    //PICTVAR
			  "" ,;				                   	//WHEN
			  "" ,;							     	//INIBRW
			  "" ,;								    //SXG
			  "1",;				      			  	//FOLDER			
			  "N"})					       			//PYME


   Aadd(aSX3,{"EE9",;	                    //Arquivo
              "A4",;			            //Ordem
              "EE9_CF",; 	      		    //Campo    
			  "C",;	                        //Tipo
		      5,; 	                        //Tamanho
			  0,;                           //Decimal
			  "Cod. Fiscal",;               //Titulo
			  "Cod. Fiscal",;	            //Titulo SPA
			  "Fiscal Code",;	            //Titulo ENG
			  "Codigo Fiscal da Operacao",; //Descricao
			  "Cod. Fiscal de Operacion",;  //Descricao SPA
			  "Transaction Fiscal Code",;   //Descricao ENG
			  "@9",;   					    //Picture
			  "NaoVazio()",;                //Valid
			  cCFUsado,;			    	//Usado
			  "" ,;			               	//Relacao
			  "13",;					    //F3
			  1 ,;					        //NIVEL
			  cCFReserv,;	    	        //RESERV
			  "" ,;						    //CHECK
			  "" ,;						    //TRIGGER
			  "S",;					        //PROPRI
			  "N",;					        //BROWSE
			  "A",;					        //VISUAL
			  "R",;				         	//CONTEXT
			  "" ,;					        //OBRIGAT
			  "" ,;						    //VLDUSER
			  "" ,;		                    //CBOX
			  "" ,;	                      	//CBOX SPA
			  "" ,;		                    //CBOX ENG
			  "" ,;						    //PICTVAR
			  "" ,;		                   	//WHEN
			  "" ,;					     	//INIBRW
			  "" ,;						    //SXG
			  "1",;				        	//FOLDER			
			  "N"})					        //PYME
   
   ////////////////////////////////
   //Inicio da Gravação de Campos//
   ////////////////////////////////
   cAlias := ""   
   
   ProcRegua(Len(aSX3))

   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
      If !dbSeek(aSX3[i,3])
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         RecLock("SX3",.T.)
		 
		 For j:=1 To Len(aSX3[i])
            If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != NIL
               FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
            EndIf
         Next j
         
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i

   If lSX3
      cTexto += "Foram incluídos campos nas seguintes tabelas: " + cAlias + CHR(13) + CHR(10)
   EndIf
    
End Sequence

Return cTexto   



Static Function UE705849()
Local aSX6           := {}
Local aSX6Estrut     := {}
Local lSX6           := .F.

Local cAlias         := ""
Local cTexto         := ""

Local i              := 0
Local j              := 0

Begin Sequence

   //Parâmetros
   aSX6Estrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
                  "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criacao de novo parâmetro no dicionário SX6
   aAdd(aSX6,{Space(2),; 			//Filial
	         "MV_AVG0162",;  	    //Variavel
    		 "L",;			    	//Tipo
		     "Exibe mensagem alertando a existencia",;
		     "",;
        	 "",;
		     "de itens sem norma no Certificado de Origem",;
		     "",;
		     "",;
		     "",;
		     "",;
		     "",;
		     ".F.",; //Valor Padrão
	 	     ".F.",;
		     ".F.",;
		     "S",;
		     "N"})
    
   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
		  Else        
		    lSX6	:= .F.
		  Endif  
		  If !(aSX6[i,2]$cAlias)
			cAlias += aSX6[i,2]+"/"
		  EndIf
		  RecLock("SX6",lSX6)
		  For j:=1 To Len(aSX6[i])
		     If !Empty(FieldName(FieldPos(aSX6Estrut[j])))
			    FieldPut(FieldPos(aSX6Estrut[j]),aSX6[i,j])
			 EndIf
		  Next j
          dbCommit()
          MsUnLock()
		  IncProc("Atualizando Parametros...")
	  EndIf
   Next i

   If lSX6
      cTexto += 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   Else
      cTexto += 'Parâmetro MV_AVG0162 já existem na base: ' +NL   
   EndIf
    
End Sequence

Return cTexto   

Static Function UE076088()
Local cTexto := ""      


SXB->(dbSetOrder(1))
IF !SXB->(DBSEEK("FABLOJ"))

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "1"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "DB"	
      SXB->XB_DESCRI  := "Fornecedor"	
      SXB->XB_DESCSPA := "Fornecedor"
      SXB->XB_DESCENG := "Fornecedor"		
      SXB->XB_CONTEM  := "SA2" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "2"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "01"	
      SXB->XB_DESCRI  := "Código"	
      SXB->XB_DESCSPA := "Código"
      SXB->XB_DESCENG := "Código"		
      SXB->XB_CONTEM  := "" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "2"
      SXB->XB_SEQ	  := "02"
      SXB->XB_COLUNA  := "02"	
      SXB->XB_DESCRI  := "Loja"	
      SXB->XB_DESCSPA := "Loja"
      SXB->XB_DESCENG := "Loja"		
      SXB->XB_CONTEM  := "" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "2"
      SXB->XB_SEQ	  := "03"
      SXB->XB_COLUNA  := "03"	
      SXB->XB_DESCRI  := "Nome"	
      SXB->XB_DESCSPA := "Nome"
      SXB->XB_DESCENG := "Nome"		
      SXB->XB_CONTEM  := "" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "4"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "01"	
      SXB->XB_DESCRI  := "Código"	
      SXB->XB_DESCSPA := "Código"
      SXB->XB_DESCENG := "Código"		
      SXB->XB_CONTEM  := "A2_COD" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "4"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "02"	
      SXB->XB_DESCRI  := "Loja"	
      SXB->XB_DESCSPA := "Loja"
      SXB->XB_DESCENG := "Loja"		
      SXB->XB_CONTEM  := "A2_LOJA" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "4"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "03"	
      SXB->XB_DESCRI  := "Nome"	
      SXB->XB_DESCSPA := "Nome"
      SXB->XB_DESCENG := "Nome"		
      SXB->XB_CONTEM  := "Substr(A2_NOME,1,30)" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "4"
      SXB->XB_SEQ	  := "02"
      SXB->XB_COLUNA  := "01"	
      SXB->XB_DESCRI  := "Código"	
      SXB->XB_DESCSPA := "Código"
      SXB->XB_DESCENG := "Código"		
      SXB->XB_CONTEM  := "A2_COD" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "4"
      SXB->XB_SEQ	  := "02"
      SXB->XB_COLUNA  := "02"	
      SXB->XB_DESCRI  := "Loja"	
      SXB->XB_DESCSPA := "Loja"
      SXB->XB_DESCENG := "Loja"		
      SXB->XB_CONTEM  := "A2_LOJA" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "4"
      SXB->XB_SEQ	  := "02"
      SXB->XB_COLUNA  := "03"	
      SXB->XB_DESCRI  := "Nome"	
      SXB->XB_DESCSPA := "Nome"
      SXB->XB_DESCENG := "Nome"		
      SXB->XB_CONTEM  := "Substr(A2_NOME,1,30)" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "5"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "01"	
      SXB->XB_DESCRI  := ""	
      SXB->XB_DESCSPA := ""
      SXB->XB_DESCENG := ""		
      SXB->XB_CONTEM  := "SA2->A2_COD" 
   MsUnlock("SXB")   
   
   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "5"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "02"	
      SXB->XB_DESCRI  := ""	
      SXB->XB_DESCSPA := ""
      SXB->XB_DESCENG := ""		
      SXB->XB_CONTEM  := "SA2->A2_LOJA" 
   MsUnlock("SXB")

   cTexto += "Consulta padrao FABLOJ foi criada com sucesso." +ENTER
Else
   cTexto += "Consulta padrao FABLOJ já existe." +ENTER
ENDIF

Return cTexto             

*------------------------*
Static Function UI711684()
*------------------------*                          

Local cUsado  := ""
Local nI      := 0
Local cTexto  := ""

DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
SX3->(DbSetOrder(2))     

If SX3->(DbSeek(AvKey("W2_COMIS","X3_CAMPO")))
   For nI := 1 To SX3->(FCount())
      If "X3_USADO"  $ SX3->(FieldName(nI))
         cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf      

If SX3->(DbSeek(AvKey("W2_COD_MSG","X3_CAMPO")))
   RecLock("SX3",.F.)
   SX3->X3_USADO := cUsado
   SX3->(MsUnlock())  
   cTexto += 'Campo W2_COD_MSG atualizado com Sucesso' +ENTER  
Else
   cTexto += 'Campo W2_COD_MSG não existe na Base!!' +ENTER     
EndIf   
  
Return cTexto                                       

*------------------------*
Static Function UI711885()
*------------------------*  

Local cUsado  := ""
Local nI      := 0 
Local i       := 0       
Local aCampos := {"Y5_CODIN","Y9_UNCODE"}
Local cTexto  := ""

DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
SX3->(DbSetOrder(2))     

If SX3->(DbSeek(AvKey("W2_FILIAL","X3_CAMPO")))
   For nI := 1 To SX3->(FCount())
      If "X3_USADO"  $ SX3->(FieldName(nI))
         cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf  

For i := 1 To Len(aCampos)
   If SX3->(DbSeek(Avkey(aCampos[i],"X3_CAMPO")))
      RecLock("SX3",.F.)
      SX3->X3_USADO  := cUsado
      SX3->(MsUnlock())
      cTexto += "Campo "+aCampos[i]+" atualizado com Sucesso" +ENTER   
   Else 
      cTexto += "Campo "+aCampos[i]+" não existe!!!" +ENTER         
   EndIf
Next i

Return cTexto 

*------------------------*
Static Function UE076529()
*------------------------*
Local aSX6           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX6	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
   
   aAdd(aSX6,{ Space(2),;                                           //Filial
               "MV_AVG0173",;	                                    //Parametro
               "L",;				                                //Tipo
               "Define se as despesas nacionais serao replicadas",; //Desc. Port.
               "",;                                                 //Desc. Esp.
               "",;                                                 //Desc. Ingles.
               "da Filial Brasil para a Filial Off-Shore.",;        //Desc. Port. 2
               "",;                                                 //Desc. Esp. 2
               "",;                                                 //Desc. Ingles. 2
               "",;                                                 //Desc. Port. 3
               "",;                                                 //Desc. Esp. 3
               "",;                                                 //Desc. Ingles. 2
               ".T.",;                                              //Conteudo Port.
               ".T.",;                                              //Conteudo Esp.
               ".T.",;                                              //Conteudo Ingles
               "S",;                                                //Proprietário
               "N"})                                                //Pyme

   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
            dbCommit()
        	MsUnLock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   EndIf

End Sequence

Return cTexto  
*------------------------*
Static Function UI711919()
*------------------------*
Local cTexto  := ""
Local cUsado  := ""
Local nI      := 0
Local i       := 0
Local aCampos := {"WB_PARCELA","WB_NUMDUP"}

DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
SX3->(DbSetOrder(2))

If SX3->(DbSeek(AvKey("W2_FILIAL","X3_CAMPO")))
   For nI := 1 To SX3->(FCount())
      If "X3_USADO"  $ SX3->(FieldName(nI))
         cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
   Next
EndIf

For i := 1 To Len(aCampos)
   If SX3->(DbSeek(Avkey(aCampos[i],"X3_CAMPO")))
      RecLock("SX3",.F.)
      SX3->X3_USADO  := cUsado
      SX3->(MsUnlock())
      cTexto += "Campo "+aCampos[i]+" atualizado com Sucesso" +ENTER
   Else
      cTexto += "Campo "+aCampos[i]+" não existe!!!" +ENTER
   EndIf
Next i

Return cTexto

*-----------------------------*
Static Function UI711450()
*-----------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI
Local aCont          := {"WN_DESPICM","F1_DESPICM"} 
Local nCont          := 0

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
               "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
               "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	   "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))
   If SX3->(MsSeek("Y7_REG_TOT"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
	        cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next  
   EndIf
   
   //Criacao de novo campo na tabela SWN
   Aadd(aSX3,{"SWN",;	                                                //Arquivo
              "71",;					                                //Ordem
			  "WN_DESPICM",;                                            //Campo
			  "N",;			                                            //Tipo
		      15,;			                                            //Tamanho
			  2,;							                            //Decimal
			  "Vl Desp ICMS",;                                          //Titulo
			  "Vl Desp ICMS",;	                                            //Titulo SPA
			  "Vl Desp ICMS",;		                                    //Titulo ENG
			  "Valor da Despesa de ICMS",;                              //Descricao
			  "Valor da Despesa de ICMS",;                              //Descricao SPA
			  "Valor da Despesa de ICMS",;     	                        //Descricao ENG
			  "@E 999,999,999,999.99",;					                //Picture
              "",; 	                                                    //VALID
			  cUsado,;					                                //USADO
			  "",;						                                //RELACAO
			  "",;				                                        //F3
			  1,;						                                //NIVEL
			  cReserv,;					                                //RESERV
			  "",;						                                //CHECK
			  "",;						                                //TRIGGER
			  "S",;						                                //PROPRI
			  "N",;						                                //BROWSE
			  "A",;						                                //VISUAL
			  "",;					                                	//CONTEXT
			  "",;						                                //OBRIGAT
			  "",;					                                	//VLDUSER
			  "",;					                                	//CBOX
			  "",;					                                	//CBOX SPA
			  "",;					                                	//CBOX ENG
			  "",;					                                	//PICTVAR
			  "",;                   	                                //WHEN
			  "",;					                                	//INIBRW
			  "",;					                                	//SXG
			  "",;					                                	//FOLDER			
			  "N"})					                                	//PYME


   //Criacao de novo campo na tabela SF1
   Aadd(aSX3,{"SF1",;	                                                //Arquivo
              "87",;					                                //Ordem
			  "F1_DESPICM",;                                            //Campo
			  "N",;			                                            //Tipo
		      15,;			                                            //Tamanho
			  2,;							                            //Decimal
			  "Vl Desp ICMS",;                                          //Titulo
			  "Vl Desp ICMS",;	                                            //Titulo SPA
			  "Vl Desp ICMS",;		                                    //Titulo ENG
			  "Valor da Despesa de ICMS",;                              //Descricao
			  "Valor da Despesa de ICMS",;                              //Descricao SPA
			  "Valor da Despesa de ICMS",;     	                        //Descricao ENG
			  "@E 999,999,999,999.99",;					                //Picture
              "",; 	                                                    //VALID
			  cUsado,;					                                //USADO
			  "",;						                                //RELACAO
			  "",;				                                        //F3
			  1,;						                                //NIVEL
			  cReserv,;					                                //RESERV
			  "",;						                                //CHECK
			  "",;						                                //TRIGGER
			  "S",;						                                //PROPRI
			  "N",;						                                //BROWSE
			  "A",;						                                //VISUAL
			  "",;					                                	//CONTEXT
			  "",;						                                //OBRIGAT
			  "",;					                                	//VLDUSER
			  "",;					                                	//CBOX
			  "",;					                                	//CBOX SPA
			  "",;					                                	//CBOX ENG
			  "",;					                                	//PICTVAR
			  "",;                   	                                //WHEN
			  "",;					                                	//INIBRW
			  "",;					                                	//SXG
			  "",;					                                	//FOLDER			
			  "N"})					                                	//PYME



   SX3->(DbSetOrder(2))
   For nCont := 1 to Len(aCont) 
      If !SX3->(DbSeek(aCont[nCont]))   
         ProcRegua(Len(aSX3))                    
         SX3->(DbSetOrder(2))
         For i:= 1 To Len(aSX3)
            If !Empty(aSX3[i][1])
		       If !SX3->(DbSeek(IncSpace(aSX3[i][3], 10, .F.)))
		          lSX3	:= .T.
			      If !(aSX3[i,1]$cAlias)
				     cAlias += aSX3[i,1]+"/"
				     aAdd(aArqUpd,aSX3[i,1])
			      EndIf
			      RecLock("SX3",.T.)
			      For j:=1 To Len(aSX3[i])
			         If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
			            FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				     EndIf
			      Next j
			      dbCommit()
			      MsUnLock()
		  	      IncProc("Atualizando Dicionario de Dados...") //
		       EndIf
	        EndIf
         Next i
         If !Empty(cAlias)
            cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
         EndIf
      Else
         cTexto += 'A tabela '+cAlias+' já está atualizada no sistema'+CHR(13)+CHR(10)
      EndIf
   Next
End Sequence

Return cTexto

*------------------------*
Static Function UE707326()
*------------------------*

///////////
//Indices//
///////////
Local aSIX       := {}
Local aSIXEstrut := {}
Local lSIX       := .F.

///////////
//Tabelas//
///////////
Local aSX2       := {}
Local aSX2Estrut := {}
Local lSX2	     := .F.

//////////
//Campos//
//////////
Local aSX3       := {}
Local aSX3Estrut := {}
Local lSX3       := .F.

//////////////
//Parametros//
//////////////
Local aSX6       := {}
Local aSX6Estrut := {}
Local lSX6       := .F.

///////////////////
//Consulta Padrão//
///////////////////
Local aSXB       := {}
Local aSXBEstrut := {}
Local lSXB       := .F.

Local i          := 0
Local j          := 0
Local nI         := 0

Local cTexto     := ""
Local cAlias     := ""

Local cFilUsado  := ""
Local cFilReserv := ""
Local cUsado     := ""
Local cReserv    := ""
Local cVirUsado  := ""
Local cVirReserv := ""

Begin Sequence

   //////////////////////
   //Criação de Índíces//
   //////////////////////

   aSIXEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

   DbSelectArea("SIX")

   aAdd(aSIX,{"EYY",;                                    //Indice
              "1",;                                      //Ordem
     	      "EYY_FILIAL+EYY_PREEMB",;                  //Chave
	          "Embarque",;                               //Descrição Port.
         	  "Embarque",;                               //Descrição Spa.
	          "Embarque",;                               //Descrição Eng.
         	  "",; 					                     //Proprietario
          	  "",;  				                     //F3
          	  "",;  				                     //NickName
          	  "S"})  					                 //ShowPesq

   ProcRegua(Len(aSIX))

   DbSelectArea("SIX")
   SIX->(DbSetOrder(1))

   For i:= 1 To Len(aSIX)
      If !DbSeek(aSIX[i,1]+aSIX[i,2])
         If !(aSIX[i,1]$cAlias)
            lSIX	:= .T.
            cAlias  += aSIX[i,1]+"/"
         EndIf
         RecLock("SIX",.T.)
		 For j:=1 To Len(aSIX[i])
            If FieldPos(aSIXEstrut[j])>0 .And. aSIX[i,j] != Nil
               FieldPut(FieldPos(aSIXEstrut[j]),aSIX[i,j])
            EndIf
         Next j
         DbCommit()
         MsUnlock()
         IncProc("Atualizando Dicionario de Dados...")
      EndIf
   Next i

   If lSIX
      cTexto += 'Foram incluídos índices para as seguintes tabelas: ' + cAlias + NL
   EndIf

   //////////////////////
   //Criação de Tabelas//
   //////////////////////
   cAlias := ""

   aSX2Estrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO",;
                 "X2_TTS","X2_UNICO","X2_PYME","X2_MODULO"}



   aAdd(aSX2,{"EYY" ,;                                   //Chave
              "\DATA\" ,;                                //Nome
              "EYY" + SM0->M0_CODIGO + "0",;             //Arquivo
              "NOTAS FISCAIS DE REMESSA",;               //Descrição
              ,;                                         //Nome Espanhol
              ,;                                         //Nome Inglês
              ,;                                         //Rotina
              "E",;                                      //Modo
              ,;                                         //TTS
              "",;                                       //Único
              ,;                                         //Pyme
              })                                         //Módulo

   SX2->(DbSetOrder(1))

   For i:= 1 To Len(aSX2)
      If !Empty(aSX2[i][1])
	     If !SX2->(DbSeek(aSX2[i,1]))
		    lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
			   cAlias += aSX2[i,1]+"/"
		    EndIf
		    RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
			   If FieldPos(aSX2Estrut[j])>0 .And. aSX2[i,j] != Nil
			      FieldPut(FieldPos(aSX2Estrut[j]),aSX2[i,j])
			   EndIf
		    Next j
		    DbCommit()
		    MsUnlock()
         EndIf
      EndIf
   Next i

   If lSX2
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+ cAlias + NL
   EndIf

   /////////////////////
   //Criação de Campos//
   /////////////////////

   cAlias := ""

   //Usado e Reserv do campo Filial
   SX3->(DbSetOrder(2))
   If SX3->(DbSeek("EEC_FILIAL"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cFilReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cFilUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf

   //Usado e Reserv dos campos virtuais
   SX3->(DbSetOrder(2))
   If SX3->(DbSeek("EEC_FORNDE"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cVirReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cVirUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf

   //Usado e Reserv dos demais campos
   SX3->(DbSetOrder(2))
   If SX3->(DbSeek("EEC_INTERM"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf

   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
                  "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
                  "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME" }

   aAdd(aSX3,{"EYY",;	                   //Arquivo
              "01",;					   //Ordem
			  "EYY_FILIAL",;	           //Campo
			  "C",;			               //Tipo
		       2,;			               //Tamanho
			   0,;						   //Decimal
			  "Filial",;                   //Titulo
			  "Sucursal",;                 //Titulo SPA
			  "Branch",;	               //Titulo ENG
			  "Filial do Sistema",;        //Descrição
			  "Sucursal",;                 //Descrição SPA
			  "Branch of the System",;     //Descrição ENG
			  "",;       			       //Picture
			  "",;                         //Valid
			  cFilUsado,;            	   //Usado
			  "",;					       //Relação
			  "",;						   //F3
			  1 ,;						   //Nível
			  cFilReserv,;		    	   //Reserv
			  "",;						   //Check
			  "",;						   //Trigger
			  "S",;						   //Proprietário
			  "N",;						   //Browse
			  "",;						   //Visual
			  "",;						   //Context
			  "",;						   //Obrigat
			  "",;						   //VldUser
			  "",;                         //cBox
			  "",;						   //cBox SPA
			  "",;						   //cBox ENG
			  "",;						   //PictVar
			  "",;						   //When
			  "",;						   //IniBrw
			  "",;						   //Sxg
			  "",;						   //Folder
              "N"})                        //Pyme

   aAdd(aSX3,{"EYY",;	                   //Arquivo
              "02",;					   //Ordem
			  "EYY_PREEMB",;	           //Campo
			  "C",;			               //Tipo
		       20,;			               //Tamanho
			   0,;						   //Decimal
			  "Embarque",;                 //Titulo
			  "Embarque",;                 //Titulo SPA
			  "Embarque",;	               //Titulo ENG
			  "Embarque",;                 //Descrição
			  "Embarque",;                 //Descrição SPA
			  "Embarque",;                 //Descrição ENG
			  "@!",;       			       //Picture
			  "",;                         //Valid
			  cUsado,;               	   //Usado
			  "",;					       //Relação
			  "",;						   //F3
			  1 ,;						   //Nível
			  cReserv,;  		    	   //Reserv
			  "",;						   //Check
			  "",;						   //Trigger
			  "S",;						   //Proprietário
			  "N",;						   //Browse
			  "",;						   //Visual
			  "",;						   //Context
			  "",;						   //Obrigat
			  "",;						   //VldUser
			  "",;                         //cBox
			  "",;						   //cBox SPA
			  "",;						   //cBox ENG
			  "",;						   //PictVar
			  "",;						   //When
			  "",;						   //IniBrw
			  "",;						   //Sxg
			  "",;						   //Folder
              "N"})                        //Pyme

   aAdd(aSX3,{"EYY",;	                   //Arquivo
              "03",;					   //Ordem
			  "EYY_RE",;     	           //Campo
			  "C",;			               //Tipo
		       12,;			               //Tamanho
			   0,;						   //Decimal
			  "R.E",;                      //Titulo
			  "R.E",;                      //Titulo SPA
			  "R.E",;       	           //Titulo ENG
			  "Registro de Exportacao",;   //Descrição
			  "Registro de Exportacao",;   //Descrição SPA
			  "Registro de Exportacao",;   //Descrição ENG
			  "@R 99/9999999-999",;        //Picture
			  "AE110ValNfRem('EYY_RE')",;  //Valid
			  cUsado,;               	   //Usado
			  "",;					       //Relação
			  "",;						   //F3
			  1 ,;						   //Nível
			  cReserv,;  		    	   //Reserv
			  "",;						   //Check
			  "",;						   //Trigger
			  "S",;						   //Proprietário
			  "N",;						   //Browse
			  "",;						   //Visual
			  "",;						   //Context
			  "",;						   //Obrigat
			  "",;						   //VldUser
			  "",;                         //cBox
			  "",;						   //cBox SPA
			  "",;						   //cBox ENG
			  "",;						   //PictVar
			  "",;						   //When
			  "",;						   //IniBrw
			  "",;						   //Sxg
			  "",;						   //Folder
              "N"})                        //Pyme

   aAdd(aSX3,{"EYY",;	                    //Arquivo
              "04",;					    //Ordem
			  "EYY_NFSAI",;  	            //Campo
			  "C",;			                //Tipo
		       9,;			                //Tamanho
			   0,;						    //Decimal
			  "N.F. Saida",;                //Titulo
			  "N.F. Saida",;                //Titulo SPA
			  "N.F. Saida",;	            //Titulo ENG
			  "Nota Fiscal de Saida",;      //Descrição
			  "Nota Fiscal de Saida",;      //Descrição SPA
			  "Nota Fiscal de Saida",;      //Descrição ENG
			  "999999999",; 		        //Picture
			  "AE110ValNfRem('EYY_NFSAI')",;//Valid
			  cUsado,;               	    //Usado
			  "",;					        //Relação
			  "",;						    //F3
			  1 ,;						    //Nível
			  cReserv,;  		    	    //Reserv
			  "",;						    //Check
			  "",;						    //Trigger
			  "S",;						    //Proprietário
			  "N",;						    //Browse
			  "",;						    //Visual
			  "",;						    //Context
			  "",;						    //Obrigat
			  "",;						    //VldUser
			  "",;                          //cBox
			  "",;						    //cBox SPA
			  "",;						    //cBox ENG
			  "",;						    //PictVar
			  "",;						    //When
			  "",;						    //IniBrw
			  "",;						    //Sxg
			  "",;						    //Folder
              "N"})                         //Pyme


   aAdd(aSX3,{"EYY",;	                     //Arquivo
              "05",;					     //Ordem
			  "EYY_SERSAI",;  	             //Campo
			  "C",;			                 //Tipo
		       3,;			                 //Tamanho
			   0,;						     //Decimal
			  "Serie Saida",;                //Titulo
			  "Serie Saida",;                //Titulo SPA
			  "Serie Saida",;	             //Titulo ENG
			  "Serie da NF de Saida",;       //Descrição
			  "Serie da NF de Saida",;       //Descrição SPA
			  "Serie da NF de Saida",;       //Descrição ENG
			  "@!",;        		         //Picture
			  "AE110ValNfRem('EYY_SERSAI')",;//Valid
			  cUsado,;               	     //Usado
			  "",;					         //Relação
			  "",;						     //F3
			  1 ,;					    	 //Nível
			  cReserv,;  		    	     //Reserv
			  "",;						     //Check
			  "",;						     //Trigger
			  "S",;						     //Proprietário
			  "N",;						     //Browse
			  "",;						     //Visual
			  "",;						     //Context
			  "",;						     //Obrigat
			  "",;						     //VldUser
			  "",;                           //cBox
			  "",;						     //cBox SPA
			  "",;						     //cBox ENG
			  "",;						     //PictVar
			  "",;						     //When
			  "",;						     //IniBrw
			  "",;						     //Sxg
			  "",;						     //Folder
              "N"})                          //Pyme

   aAdd(aSX3,{"EYY",;	                      //Arquivo
              "06",;					      //Ordem
			  "EYY_NFENT",;  	              //Campo
			  "C",;			                  //Tipo
		       9,;			                  //Tamanho
			   0,;						      //Decimal
			  "N.F. Entrada",;                //Titulo
			  "N.F. Entrada",;                //Titulo SPA
			  "N.F. Entrada",;	              //Titulo ENG
			  "Nota Fiscal de Entrada",;      //Descrição
			  "Nota Fiscal de Entrada",;      //Descrição SPA
			  "Nota Fiscal de Entrada",;      //Descrição ENG
			  "999999999",; 		          //Picture
			  "AE110ValNfRem('EYY_NFENT')",;  //Valid
			  cUsado,;               	      //Usado
			  "",;					          //Relação
			  "EYY",;  				          //F3
			  1 ,;			   			      //Nível
			  cReserv,;  		    	      //Reserv
			  "",;						      //Check
			  "",;					      	  //Trigger
			  "S",;						      //Proprietário
			  "N",;						      //Browse
			  "",;						      //Visual
			  "",;						      //Context
			  "",;						      //Obrigat
			  "",;						      //VldUser
			  "",;                            //cBox
			  "",;						      //cBox SPA
			  "",;						      //cBox ENG
			  "",;						      //PictVar
			  "",;						      //When
			  "",;						      //IniBrw
			  "",;						      //Sxg
			  "",;						      //Folder
              "N"})                           //Pyme

   aAdd(aSX3,{"EYY",;	                      //Arquivo
              "07",;					      //Ordem
			  "EYY_SERENT",;  	              //Campo
			  "C",;			                  //Tipo
		       3,;			                  //Tamanho
			   0,;						      //Decimal
			  "Serie Ent.",;                  //Titulo
			  "Serie Ent.",;                  //Titulo SPA
			  "Serie Ent.",;	              //Titulo ENG
			  "Serie da NF. de Entrada",;     //Descrição
			  "Serie da NF. de Entrada",;     //Descrição SPA
			  "Serie da NF. de Entrada",;     //Descrição ENG
			  "@!",;        		          //Picture
			  "AE110ValNfRem('EYY_SERENT')",; //Valid
			  cUsado,;               	      //Usado
			  "",;					          //Relação
			  "",;						      //F3
			  1 ,;						      //Nível
			  cReserv,;  		    	      //Reserv
			  "",;						      //Check
			  "",;						      //Trigger
			  "S",;						      //Proprietário
			  "N",;						      //Browse
			  "",;						      //Visual
			  "",;						      //Context
			  "",;						      //Obrigat
			  "",;						      //VldUser
			  "",;                            //cBox
			  "",;						      //cBox SPA
			  "",;						      //cBox ENG
			  "",;						      //PictVar
			  "",;						      //When
			  "",;						      //IniBrw
			  "",;						      //Sxg
			  "",;						      //Folder
              "N"})                           //Pyme

   aAdd(aSX3,{"EYY",;	                   //Arquivo
              "08",;					   //Ordem
			  "EYY_FORN",;     	           //Campo
			  "C",;			               //Tipo
		       6,;			               //Tamanho
			   0,;						   //Decimal
			  "Fornecedor",;               //Titulo
			  "Fornecedor",;               //Titulo SPA
			  "Fornecedor",;   	           //Titulo ENG
			  "Fornecedor",;               //Descrição
			  "Fornecedor",;               //Descrição SPA
			  "Fornecedor",;               //Descrição ENG
			  "@!",;                       //Picture
			  "AE110ValNfRem('EYY_FORN')",;//Valid
			  cUsado,;               	   //Usado
			  "",;					       //Relação
			  "FOR",;  				       //F3
			  1 ,;						   //Nível
			  cReserv,;  		    	   //Reserv
			  "",;						   //Check
			  "",;						   //Trigger
			  "S",;						   //Proprietário
			  "N",;						   //Browse
			  "",;						   //Visual
			  "",;						   //Context
			  "",;						   //Obrigat
			  "",;						   //VldUser
			  "",;                         //cBox
			  "",;						   //cBox SPA
			  "",;						   //cBox ENG
			  "",;						   //PictVar
			  "",;						   //When
			  "",;						   //IniBrw
			  "",;						   //Sxg
			  "",;						   //Folder
              "N"})                        //Pyme

   aAdd(aSX3,{"EYY",;	                   //Arquivo
              "09",;					   //Ordem
			  "EYY_FOLOJA",;  	           //Campo
			  "C",;			               //Tipo
		       2,;			               //Tamanho
			   0,;						   //Decimal
			  "Loja",;                     //Titulo
			  "Loja",;                     //Titulo SPA
			  "Loja",;   	               //Titulo ENG
			  "Loja do Fornecedor",;       //Descrição
			  "Loja do Fornecedor",;       //Descrição SPA
			  "Loja do Fornecedor",;       //Descrição ENG
			  "@!",;                       //Picture
			  "AE110ValNfRem('EYY_FOLOJA')",;//Valid
			  cUsado,;               	   //Usado
			  "",;					       //Relação
			  "",;   				       //F3
			  1 ,;						   //Nível
			  cReserv,;  		    	   //Reserv
			  "",;						   //Check
			  "",;						   //Trigger
			  "S",;						   //Proprietário
			  "N",;						   //Browse
			  "",;						   //Visual
			  "",;						   //Context
			  "",;						   //Obrigat
			  "",;						   //VldUser
			  "",;                         //cBox
			  "",;						   //cBox SPA
			  "",;						   //cBox ENG
			  "",;						   //PictVar
			  "",;						   //When
			  "",;						   //IniBrw
			  "",;						   //Sxg
			  "",;						   //Folder
              "N"})                        //Pyme

   aAdd(aSX3,{"EYY",;	                   //Arquivo
              "10",;					   //Ordem
			  "EYY_DESFOR",;  	           //Campo
			  "C",;			               //Tipo
		       60,;			               //Tamanho
			   0,;						   //Decimal
			  "Fornecedor",;               //Titulo
			  "Fornecedor",;               //Titulo SPA
			  "Fornecedor",;   	           //Titulo ENG
			  "Fornecedor",;               //Descrição
			  "Fornecedor",;               //Descrição SPA
			  "Fornecedor",;               //Descrição ENG
			  "@!",;                       //Picture
			  "",;                         //Valid
			  cVirUsado,;            	   //Usado
			  "POSICIONE('SA2',1,XFILIAL('SA2')+Wk_NfRem->EYY_FORN+Wk_NfRem->EYY_FOLOJA,'A2_NOME')",; //Relação
			  "",;   				       //F3
			  1 ,;						   //Nível
			  cVirReserv,; 		    	   //Reserv
			  "",;						   //Check
			  "",;						   //Trigger
			  "S",;						   //Proprietário
			  "N",;						   //Browse
			  "V",;						   //Visual
			  "V",;						   //Context
			  "",;						   //Obrigat
			  "",;						   //VldUser
			  "",;                         //cBox
			  "",;						   //cBox SPA
			  "",;						   //cBox ENG
			  "",;						   //PictVar
			  "",;						   //When
			  "",;						   //IniBrw
			  "",;						   //Sxg
			  "",;						   //Folder
              "N"})                        //Pyme

   ProcRegua(Len(aSX3))

   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
      If !dbSeek(aSX3[i,3])
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         RecLock("SX3",.T.)
		 For j:=1 To Len(aSX3[i])
            If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != NIL
               FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
            EndIf
         Next j

         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...")
      Endif
   Next i

   If lSX3
      cTexto += "Foram incluídos campos nas seguintes tabelas: " + cAlias + CHR(13) + CHR(10)
   EndIf

   //////////////
   //Parâmetros//
   //////////////
   cAlias := ""

   aSX6Estrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
                  "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   aAdd(aSX6,{Space(2),; 			                           //Filial
	         "MV_AVG0174",;  	                               //Variavel
    		 "L",;			    	                           //Tipo
		     "Habilita a Rotina de Notas Fiscais de Remessa",; //Descr.
		     "",;                                              //Descr. Esp.
        	 "",;                                              //Descr. Ing.
		     "",;
		     "",;
		     "",;
		     "",;
		     "",;
		     "",;
		     ".F.",;                                           //Valor Padrão
	 	     ".F.",;
		     ".F.",;
		     "S",;
		     "N"})

   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
      If !Empty(aSX6[i][2])
	     If !dbSeek(aSX6[i,1]+aSX6[i,2])
	        If !(aSX6[i,2]$cAlias)
			   cAlias += aSX6[i,2]+"/"
            EndIf
		    RecLock("SX6",.T.)
            For j:=1 To Len(aSX6[i])
		       If !Empty(FieldName(FieldPos(aSX6Estrut[j])))
			      FieldPut(FieldPos(aSX6Estrut[j]),aSX6[i,j])
               EndIf
            Next j
            dbCommit()
            MsUnLock()
		    IncProc("Atualizando Parametros...")
	     EndIf
	  EndIf
   Next i

   If lSX6
      cTexto += 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   EndIf

   //////////////////////////////
   //Criação de Consulta Padrão//
   //////////////////////////////

   cAlias := ""

   aSXBEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","X5_DESCENG","XB_CONTEM"}

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "1" ,;                                     //Tipo
             "01",;                                     //Sequência
             "DB",;                                     //Coluna
             "N.F.s de Entrada",;                       //Descrição
             "N.F.s de Entrada",;                       //Desc. Espanhol
             "N.F.s de Entrada",;                       //Desc. Inglês
             "SF1"}) //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "2" ,;                                     //Tipo
             "01",;                                     //Sequência
             "01",;                                     //Coluna
             "Numero + Serie + For",;                   //Descrição
             "Numero + Serie + For",;                   //Desc. Espanhol
             "Numero + Serie + For",;                   //Desc. Inglês
             ""})                                       //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "4" ,;                                     //Tipo
             "01",;                                     //Sequência
             "01",;                                     //Coluna
             "Numero",;                                 //Descrição
             "Numero",;                                 //Desc. Espanhol
             "Numero",;                                 //Desc. Inglês
             "F1_DOC"})                                 //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "4" ,;                                     //Tipo
             "01",;                                     //Sequência
             "02",;                                     //Coluna
             "Serie",;                                  //Descrição
             "Serie",;                                  //Desc. Espanhol
             "Serie",;                                  //Desc. Inglês
             "F1_SERIE"})                               //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "4" ,;                                     //Tipo
             "01",;                                     //Sequência
             "03",;                                     //Coluna
             "Fornecedor",;                             //Descrição
             "Fornecedor",;                             //Desc. Espanhol
             "Fornecedor",;                             //Desc. Inglês
             "F1_FORNECE"})                             //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "4" ,;                                     //Tipo
             "01",;                                     //Sequência
             "04",;                                     //Coluna
             "Loja",;                                   //Descrição
             "Loja",;                                   //Desc. Espanhol
             "Loja",;                                   //Desc. Inglês
             "F1_LOJA"})                                //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "5" ,;                                     //Tipo
             "01",;                                     //Sequência
             "",;                                       //Coluna
             "",;                                       //Descrição
             "",;                                       //Desc. Espanhol
             "",;                                       //Desc. Inglês
             "SF1->F1_DOC"})                            //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "5" ,;                                     //Tipo
             "02",;                                     //Sequência
             "",;                                       //Coluna
             "",;                                       //Descrição
             "",;                                       //Desc. Espanhol
             "",;                                       //Desc. Inglês
             "SF1->F1_SERIE"})                          //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "5" ,;                                     //Tipo
             "03",;                                     //Sequência
             "",;                                       //Coluna
             "",;                                       //Descrição
             "",;                                       //Desc. Espanhol
             "",;                                       //Desc. Inglês
             "SF1->F1_FORNECE"})                        //Contém

    aAdd(aSXB,{"EYY" ,;                                 //Alias
             "5" ,;                                     //Tipo
             "04",;                                     //Sequência
             "",;                                       //Coluna
             "",;                                       //Descrição
             "",;                                       //Desc. Espanhol
             "",;                                       //Desc. Inglês
             "SF1->F1_LOJA"})                           //Contém

   ProcRegua(Len(aSXB))

   DbSelectArea("SXB")
   SXB->(DbSetOrder(1))

   For i:= 1 To Len(aSXB)
      If !DbSeek(AvKey(aSXB[i,1],"XB_ALIAS")+AvKey(aSXB[i,2],"XB_TIPO")+AvKey(aSXB[i,3],"XB_SEQ")+AvKey(aSXB[i,4],"XB_COLUNA"))
         If !(aSXB[i,1]$cAlias)
            lSXB	:= .T.
            cAlias  += aSXB[i,1]+" / "
         EndIf
         RecLock("SXB",.T.)
   	     For j:=1 To Len(aSXB[i])
            If FieldPos(aSXBEstrut[j])>0 .And. aSXB[i,j] != Nil
               FieldPut(FieldPos(aSXBEstrut[j]),aSXB[i,j])
            EndIf
         Next j
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...")
      EndIf
   Next i

   If lSXB
      cTexto += 'Foram incluídas as seguintes consultas padrão : ' + cAlias + CHR(13) + CHR(10)
   EndIf

End Sequence

Return cTexto

*------------------------*
Static Function UI712026()
*------------------------*
//Parâmetros
Local aSX6           := {}
Local aSX6Estrut     := {}
Local lSX6           := .F.

Local cAlias         := ""
Local cTexto         := ""

Local i              := 0
Local j              := 0

Begin Sequence

   //Parâmetros
   aSX6Estrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
                  "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criacao de novo parâmetro no dicionário SX6
   aAdd(aSX6,{Space(2),; 			//Filial
	         "MV_VLDIMOE",;  	    //Variavel
    		 "L",;			    	//Tipo
		     "A gravação dos campos referente a despesa de ",;
		     "",;
        	 "",;
		     "embarque será gravado em moeda local ou moeda DI",;
		     "",;
		     "",;
		     "",;
		     "",;
		     "",;
		     ".T.",; //Valor Padrão
	 	     ".T.",;
		     ".T.",;
		     "S",;
		     "N"})

   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
		  Else
		    lSX6	:= .F.
		  Endif
		  If !(aSX6[i,2]$cAlias)
			cAlias += aSX6[i,2]+"/"
		  EndIf
		  RecLock("SX6",lSX6)
		  For j:=1 To Len(aSX6[i])
		     If !Empty(FieldName(FieldPos(aSX6Estrut[j])))
			    FieldPut(FieldPos(aSX6Estrut[j]),aSX6[i,j])
			 EndIf
		  Next j
          dbCommit()
          MsUnLock()
		  IncProc("Atualizando Parametros...")
	  EndIf
   Next i

   If lSX6
      cTexto += 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   Else
      cTexto += 'Parâmetro MV_VLDIMOE já existem na base: ' +NL
   EndIf

End Sequence

Return cTexto

Static Function UI711583()
//Parâmetros
Local aSX6           := {}
Local aSX6Estrut     := {}
Local lSX6           := .F.

Local cAlias         := ""
Local cTexto         := ""

Local i              := 0
Local j              := 0

Begin Sequence

   //Parâmetros
   aSX6Estrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
                  "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criacao de novo parâmetro no dicionário SX6
   aAdd(aSX6,{Space(2),; 			//Filial
	         "MV_EICPNUM",;  	    //Variavel
    		 "L",;			    	//Tipo
		     "Inclui a informação Part Number na ",;
		     "",;
        	 "",;
		     "descricao do produto na integração ",;
		     "",;
		     "",;
		     "do despachante por txt.",;
		     "",;
		     "",;
		     ".F.",; //Valor Padrão
	 	     ".F.",;
		     ".F.",;
		     "S",;
		     "N"})
    
   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
		  Else        
		    lSX6	:= .F.
		  Endif  
		  If !(aSX6[i,2]$cAlias)
			cAlias += aSX6[i,2]+"/"
		  EndIf
		  RecLock("SX6",lSX6)
		  For j:=1 To Len(aSX6[i])
		     If !Empty(FieldName(FieldPos(aSX6Estrut[j])))
			    FieldPut(FieldPos(aSX6Estrut[j]),aSX6[i,j])
			 EndIf
		  Next j
          dbCommit()
          MsUnLock()
		  IncProc("Atualizando Parametros...")
	  EndIf
   Next i

   If lSX6
      cTexto += 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   Else
      cTexto += 'Parâmetro MV_EICPNUM já existem na base: ' +NL   
   EndIf
    
End Sequence

Return cTexto              

*-------------------------*
Static Function UI076617() 
*-------------------------*

Local lExiste := .F.       
Local ctexto:=""
SX6->(DbSetOrder(1))

lExiste := SX6->(DbSeek(xFilial("SX6")+"MV_EASYFCA"))   

RecLock("SX6",!lExiste)
SX6->X6_FIL     := ""                                          
SX6->X6_VAR     := "MV_EASYFCA"                                
SX6->X6_TIPO    := "C"                                         
SX6->X6_DESCRIC := "Gera titulos provisorios no Cambio quando" 
SX6->X6_DSCSPA  := "Gera titulos provisorios no Cambio quando" 
SX6->X6_DSCENG  := "Gera titulos provisorios no Cambio quando" 
SX6->X6_DESC1   := "Pagamento Antecipado"                      
SX6->X6_DSCSPA1 := "Pagamento Antecipado"                      
SX6->X6_DSCENG1 := "Pagamento Antecipado"                      
SX6->X6_CONTEUD := "N"								    	   
SX6->X6_CONTSPA := "N"							    		   
SX6->X6_CONTENG := "N"				             			   
SX6->X6_PROPRI  := "S"									       
SX6->X6_PYME    := "N"										   
SX6->(MsUnlock())           

If lExiste
   cTexto += "Parâmetro MV_EASYFCA atualizado com Sucesso" +ENTER
Else   
   cTexto += "Parâmetro MV_EASYFCA criado com Sucesso" +ENTER                               
EndIf   

Return cTexto 
/*
Funcao      : 711284
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx3 - Campos
Autor       : Saimon Vinicius Gava
Data/Hora   : 10/11/2008
Revisao     :
Obs.        :
*/

Static Function UI711284()

Local aCampos := {"W6_MODAL_D"}
Local aCampos2:= {"EIH_QTDADE"}

Local nInc
Local cTexto := ""

SX3->(DbSetOrder(2))
SX3->(DbSeek("W6_MODAL_D"))
For nInc := 1 To Len(aCampos)
   If SX3->(DbSeek("W6_MODAL_D"))
      SX3->(RecLock("SX3", .F.))
      SX3->X3_CBOX := "1=Normal;2=Antec.;3=Simpl.;4=Antec./Simpl.;5=Ent.Frac.;6=Antec.c/Ent.Frac."
      SX3->(MsUnlock())
      cTexto += "O campo " + aCampos[nInc] + " foi atualizado com sucesso." +chr(13)+CHR(10)
   Else
      cTexto += "O campo " + aCampos[nInc] + " não encontrado no dicionário de dados." +chr(13)+CHR(10)
   EndIf
Next 

SX3->(DbSetOrder(2))
SX3->(DbSeek("EIH_QTDADE"))
For nInc := 1 To Len(aCampos2)
   If SX3->(DbSeek("EIH_QTDADE"))
      SX3->(RecLock("SX3", .F.))
      cReserv := SX3->X3_RESERV
         // Desativa Obrigatorio// uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso       
      SX3->X3_RESERV :=   Reservado(cReserv,  .F. ,        ,        ,       ,       ,       ,    .T. ,      )  

      SX3->(MsUnlock())
      cTexto += "O campo " + aCampos2[nInc] + " foi atualizado com sucesso." +chr(13)+CHR(10)
   Else
      cTexto += "O campo " + aCampos2[nInc] + " não encontrado no dicionário de dados." +chr(13)+CHR(10)
   EndIf
Next
Return cTexto


*------------------------*
Static Function UI710025()
*------------------------*
//Parâmetros
Local aSX6           := {}
Local aSX6Estrut     := {}
Local lSX6           := .F.

Local cAlias         := ""
Local cTexto         := ""

Local i              := 0
Local j              := 0

Begin Sequence

   //Parâmetros
   aSX6Estrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
                  "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criacao de novo parâmetro no dicionário SX6
   aAdd(aSX6,{Space(2),; 			//Filial
	         "MV_TIPOADU",;  	    //Variavel
    		 "N",;			    	//Tipo
		     "Tipo de integração com o InterfWeb:",;
		     "",;
        	 "",;
		     "1-Ato Legal, 2-Naladi, 3-Geral",;
		     "",;
		     "",;
		     "",;
		     "",;
		     "",;
		     "1",; //Valor Padrão
	 	     "1",;
		     "1",;
		     "S",;
		     "N"})
    
   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
		  Else        
		    lSX6	:= .F.
		  Endif  
		  If !(aSX6[i,2]$cAlias)
			cAlias += aSX6[i,2]+"/"
		  EndIf
		  RecLock("SX6",lSX6)
		  For j:=1 To Len(aSX6[i])
		     If !Empty(FieldName(FieldPos(aSX6Estrut[j])))
			    FieldPut(FieldPos(aSX6Estrut[j]),aSX6[i,j])
			 EndIf
		  Next j
          dbCommit()
          MsUnLock()
		  IncProc("Atualizando Parametros...")
	  EndIf
   Next i

   If lSX6
      cTexto += 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   Else
      cTexto += 'Parâmetro MV_TIPOADU já existem na base: ' +CHR(13)+CHR(10)   
   EndIf
    
End Sequence

Return cTexto 

/*
Funcao      : UE714141
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx6 - Parametros
Autor       : Julio de Paula Paz
Data/Hora   : 17/12/2008 - 16:42
Revisao     :
Obs.        :
*/

Static Function UE714141()
Local aSX6           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX6	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}

   //Criacao de novo parâmetro no dicionário SX6
   aadd(aSX6,{	Space(2),; 			//Filial
		"MV_AVG0177",;	    //Variavel
		"L",;				//Tipo
		"Habilitar/desabilitar a rotina de alteração e     ",;
		"",;
		"",;
		"cancelamento de RE.",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"T",;
		"T",;
		"T",;
		"S"})

   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
            dbCommit()
        	MsUnLock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   EndIf

End Sequence

Return cTexto                


/*
// Início update SPED
*/

Static Function UAVINTFIS()
   Local cTexto    := ''

   //*** Definições para dados de importação ***
   Private aSX3EW1 := {}
   Private aSixEW1 := { {"EW1","1","EW1_FILIAL+EW1_NUMNF+EW1_SERNF","Num Nota+Serie"  ,"","","U","",""},;
                     {"EW1","2","EW1_FILIAL+EW1_CHAV"           ,"Chave Sequencial","","","U","",""} } 
   Private aSx2EW1 := {"EW1","\SYSTEM\",,"Integracao Fiscal" ,"","","","C",0,""}
   Private aSx6EW1 := { {"  ","MV_AVG0175","C","Diretorio onde sera criado o arquivo TXT de"  ,"","","Integração Fiscal"                 ,"","","","","","","","","U","N"},;
                        {"  ","MV_AVG0176","C","Ambiente responsavel por enviar as transacoes","","","(Ex: Client 100, Client 200 etc)","","","","","","","","","U","N"} }

   //*** Definições para dados de exportação ***
   Private aSX3EW2 := {}
   Private aSixEW2 := { {"EW2","1","EW2_FILIAL+EW2_NUMNF+EW2_SERNF","Num Nota+Serie","","","U","",""},;
                        {"EW2","2","EW2_FILIAL+EW2_CMEXP"          ,"No Processo"   ,"","","U","",""} }
   Private aSx2EW2 := {"EW2","\SYSTEM\",,"Integracao Fiscal" ,"","","","C",0,""}
   Private aSx6EW2 := { {"  ","MV_AVG0175","C","Diretorio onde sera criado o arquivo TXT de"  ,"","","Integração Fiscal"                 ,"","","","","","","","","U","N"},;
                        {"  ","MV_AVG0176","C","Ambiente responsavel por enviar as transacoes","","","(Ex: Client 100, Client 200 etc)","","","","","","","","","U","N"} }

   cTexto += AtuSpedEEC()
   cTexto += AtuSpedEIC()

Return cTexto 

Static Function AtuSpedEEC()
   Local cTexto := ""
   Local nCont

   nModulo := 29 //SIGAEEC
   cTexto += Replicate("-",128)+CHR(13)+CHR(10)
   cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
   
   cTabela := "EW2"+SM0->M0_CODIGO+"0"
   aSx2EW2[3] := cTabela
   
   INIEECSPED()//Carregando os vetores

   cTexto += AtuSXX("SX2",1,aSx2EW2,"A Tabela",aSx2EW2[1]) // Atualizando SX2

   For nCont := 1 to Len(aSixEW2)
      cTexto += AtuSXX("SIX",1,aSixEW2[nCont],"O Indice",aSixEW2[nCont][1]+aSixEW2[nCont][2]) // Atualizando SIX
   Next
   For nCont := 1 to len(aSX6EW2)
      cTexto += AtuSXX("SX6",1,aSx6EW2[nCont],"O Parametro",aSx6EW2[nCont][1]+aSx6EW2[nCont][2]) // Atualizando SX6
   Next
   For nCont := 1 to len(aSX3EW2)
      cTexto += AtuSXX("SX3",2,aSX3EW2[nCont],"O Campo" ,aSX3EW2[nCont][3]) // Atualizando SX3
   Next
   X3Atu(aSX3EW2)        
   //cTexto += MenuEECSped()

Return cTexto      
                             
Static Function INIEECSPED()
   Private cUsado1  := ""
   Private cUsado2  := ""

   SX3->(DBSETORDER(2))

   IF SX3->(DBSEEK("W6_FILIAL"))
      cUsado1  := SX3->X3_USADO
   ENDIF

   IF SX3->(DBSEEK("W6_HAWB"))
      cUsado2 := SX3->X3_USADO
   ENDIF

   Aadd(aSX3EW2,{"EW2","01","EW2_FILIAL","C",02,0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal","Branch of the System","@!","",cUsado1,"","",1,"","","","U","N","","","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","02","EW2_CODEMP","C",04,0,"Cod Empresa" ,"","","Codigo da Empresa"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","03","EW2_MANDAN","C",03,0,"Mandante"    ,"","","Mandante"                 ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","04","EW2_DOCFAT","C",25,0,"Doc Int NF"  ,"","","Documento Interno da NF"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","05","EW2_DAT_RE","D",08,0,"Data RE"     ,"","","Data da RE"               ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","06","EW2_NUM_RE","C",12,0,"Num RE"      ,"","","Numero do RE"             ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","07","EW2_INDFIS","C",01,0,"Ind Pes Fis" ,"","","Indicador Pessoa Fisica"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","08","EW2_CODFIS","C",06,0,"Cod Pes Fis" ,"","","Codigo da Pessoa Fisica"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","09","EW2_NUMNF" ,"C",20,0,"Numero NF"   ,"","","Numero da Nota Fiscal"    ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","10","EW2_SERNF" ,"C",05,0,"Serie NF"    ,"","","Serie da Nota Fiscal"     ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","11","EW2_CODPRO","C",15,0,"Cod Produto" ,"","","Codigo do Produto"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","12","EW2_CODNBM","C",10,0,"Cod NBM_NCM" ,"","","Codigo NBM_NCM"           ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","13","EW2_NUMATO","C",13,0,"Num Ato Conc","","","Numero Ato Concessorio"   ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","14","EW2_PESBRU","N",15,3,"Peso Bruto"  ,"","","Peso Bruto Mercadoria"    ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","15","EW2_PESLIQ","N",15,3,"Peso Liquido","","","Peso Liquido Mercadoria"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","16","EW2_VLRUN" ,"N",18,8,"Valor Unit"  ,"","","Valor Unitario Mercadoria","","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","17","EW2_NUMDDS","C",20,0,"Num DDE DSE" ,"","","Numero da DDE DSE"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","18","EW2_DTDDS" ,"D",08,0,"Data DDE DSE","","","Data da DDE DSE"          ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","19","EW2_DATEMB","D",08,0,"Data Embarq" ,"","","Data de Embarque"         ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","20","EW2_DATAV" ,"D",08,0,"Data Averb"  ,"","","Data de Averbacao"        ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","21","EW2_MOEOP" ,"C",03,0,"Moeda"       ,"","","Moeda da Operacao"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","22","EW2_VLLIQ" ,"N",17,4,"Valor Liq"   ,"","","Valor Liquido Mercadoria" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","23","EW2_VLMER" ,"N",17,4,"Valor USS"   ,"","","Valor Mercadoria em USS"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","24","EW2_VLMOED","N",17,4,"Vlr na Moeda","","","Valor Mercadoria na Moeda","","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","25","EW2_NUMFAT","C",20,0,"Num Invoice" ,"","","Numero da Invoice"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","26","EW2_DATFAT","D",08,0,"Data Invoice","","","Data da Invoice"          ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","27","EW2_INDTP" ,"C",01,0,"Tipo Operac" ,"","","Tipo de Operacao"         ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","28","EW2_IPRSE" ,"C",01,0,"Prod Ser Dir","","","Produto Servico Direito"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","29","EW2_INTP"  ,"C",01,0,"Ind Tpo Vend","","","Indicador Tipo de Venda"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","30","EW2_CMEXP" ,"C",20,0,"No Processo" ,"","","Numero Processo Embarque" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","31","EW2_DTCOM" ,"D",08,0,"Dt Processo" ,"","","Data Processo Embarque"   ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","32","EW2_NUCON" ,"C",20,0,"Num Conh Emb","","","Numero Conhec Embarque"   ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","33","EW2_DTCON" ,"D",08,0,"Dt Conh Emb" ,"","","Data Conhec Embarque"     ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","34","EW2_INDAVE","C",01,0,"Ind Ave Desp","","","Indicador Averb Desp Exp" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","35","EW2_CODREL","C",01,0,"Cod Relacion","","","Codigo de Relacionamento" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","36","EW2_INTEG" ,"C",01,0,"Ind Integrac","","","Indicador de Integracao"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","37","EW2_CHAV"  ,"C",20,0,"Chave Seq"   ,"","","Chave Sequencial"         ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW2,{"EW2","38","EW2_DTINT" ,"D",08,0,"Dt Integrac" ,"","","Data da Integracao"       ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})

Return Nil

/*Static Function MENUEECSPED()
   Local hFile, hFile2
   Local cBuffer    := "", cBase := ""
   Local nSize      := 0
   Local cFuncao    := ""
   Local cDesGrupo  := ""
   Local cDesItem1  := ""
   Local cType      := ""
   Local cNroModulo := ""
   Local aTabelas, nI
   Local aOpcoes
   Local nPos, nPos1, nPos2, cMenu:=""
   Local cRet := ""

   Private cModulo  := ""
   Private cFile    := ""

   Begin Sequence
    
      cFile := "SIGAEEC.xnu"

      aOpcoes := {"AVDOCIMPOR","AVSELECTDO","EECDICDOC","EECIN315","EECPEM47","EDCDC150B","EICIN100","EICY0100","EECAA100"}

      hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)

      IF fError() <> 0
         MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
         lRet := .F.
         Break
      Endif

      //Verifica o Tamaqnho total do arquivo
      nSize := fSeek(hFile,0,2)

      //Posiciona no Inicio do Arquivo
      FSeek(hFile,0)

      cBuffer  := Space(nSize) // Aloca buffer
      FRead(hFile,@cBuffer,nSize) // Efetua leitura

      //Fecha arquivo
      FClose(hFile)


      //Inicializa as Variaveis que serão utilizadas na alteração do Menu.
      cFuncao    := "EECINTFIS"
      cDesGrupo  := ""
      cDesItem1  := "Integração Fiscal"
      cType      := "3"
      aTabelas   := {"EW2","SW9"}
      cNroModulo := "29"

      For nI := 1 To Len(aOpcoes)
         If At(AllTrim(aOpcoes[nI]),Upper(cBuffer)) == 0
            Loop
         Else    
            cBase := aOpcoes[nI]
            Exit
        EndIf
      Next
   
      //Verifica se a função que será incluída não existe no menu.
      nPos := At(AllTrim(cFuncao),Upper(cBuffer))
   
      If nPos == 0
      
         hFile2 := FCreate(cFile,0)
      
         //Renomeia o menu antigo
         FRename(cFile,"MENU_OLD.XNU")
   
         nPos1 := At(Alltrim(cBase),Upper(cBuffer))
         If !Empty(cDesGrupo) 
            nPos2 := At("<MENU STATUS",Substr(Upper(cBuffer),nPos1,nSize))
         Else   
            nPos2 := At("</MENUITEM>",Substr(Upper(cBuffer),nPos1,nSize)) + 11
         EndIf
         nPos := nPos1 + nPos2

         If !Empty(cDesGrupo)
            cMenu := "<Menu Status="+CHR(34)+"Enable"+CHR(34)+">"                                 +ENTER +;
                     Space(24)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                     Space(24)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                     Space(24)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER + Space(24) 
         Else
            cMenu += ENTER + Space(60)            
         EndIf
         cMenu := cMenu + "<MenuItem Status="+CHR(34)+"Enable"+CHR(34)+">"            +ENTER +;
                  Space(80)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                  Space(80)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                  Space(80)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                  Space(80)+"<Function>"+cFuncao+"</Function>"                                 +ENTER +;
                  Space(80)+"<Type>"+cType+"</Type>"                                           +ENTER 
                  For nI := 1 To Len(aTabelas)
                    cMenu += Space(80)+"<Tables>"+aTabelas[nI]+"</Tables>"+ENTER
                  Next
         cMenu += Space(80)+"<Access>xxxxxxxxxx</Access>"                                      +ENTER +;
                  Space(80)+"<Module>"+cNroModulo+"</Module>"                                  +ENTER +;
                  Space(60)+"</MenuItem>"                                                    //+ENTER   
   
         If !Empty(cDesGrupo)
            cMenu += Space(16)+"</Menu>"                                                        +ENTER + Space(16)
         Else
            cMenu += Space(16)
         EndIf
      
         cBuffer := Substr(cBuffer,1,nPos-2) + cMenu + Substr(cBuffer,nPos-1,nSize)

         Fwrite(hFile2,cBuffer,Len(cBuffer))  
   
         cRet := "O menu do módulo SigaEEC foi atualizado." + ENTER
   
      Else
   
         cRet := "Não foi necessário atualizar o menu módulo SigaEEC." + ENTER
   
      EndIf
   
      fClose(hFile2)
   
   End Sequence

Return cRet*/

Static Function AtuSXX(cAlias,nOrder,aSxx,cMenssage,cSeek)
   Local cTexto := ''
   Local lInclui := .F.
   Local nI

   Begin Sequence

      DBSelectArea(cAlias)
      (cAlias)->( DBSetOrder(nOrder) )
      lInclui:= !(cAlias)->( DBSeek(cSeek) )
      RecLock(cAlias,lInclui)
      For nI:=1 to (cAlias)->(Fcount())
         If nI <= len(aSxx)
            (cAlias)->( FieldPut(nI,aSxx[nI]) )
         Else
            Exit
         EndIf
      Next
      (cAlias)->( MSUnLock() )
      If lInclui
         cTexto :=  cMenssage +" " +cSeek +' foi incluido com sucesso. '+ chr(10) + chr(13)
      Else
         cTexto :=  cMenssage +" " +cSeek +' foi atualizado com sucesso.'+ chr(10) + chr(13)
      EndIf

   End Sequence

Return cTexto

Static Function AtuSpedEIC()                                                                                               
   Local cTexto := ""                                                                                                          
   Local nCont                                                                                                                 
                                                                                                                            
   cTexto += Replicate("-",128)+CHR(13)+CHR(10)                                                                             
   cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)                                                       
                                                                                                                           
   cTabela := "EW1"+SM0->M0_CODIGO+"0"                                                                                      
   aSx2EW1[3] := cTabela                                                                                                    
                                                                                                                              
   INIEICSPED()//Carregando os vetores                                                                                       
   
   cTexto += AtuSXX("SX2",1,aSx2EW1,"A Tabela",aSx2EW1[1])//Atualizando SX2                                                 
   For nCont := 1 to Len(aSixEW1)                                                                                           
      cTexto += AtuSXX("SIX",1,aSixEW1[nCont],"O Indice",aSixEW1[nCont][1]+aSixEW1[nCont][2]) //Atualizando SIX             
   Next                                                                                                                     
   For nCont := 1 to len(aSX6EW1)                                                                                           
      cTexto += AtuSXX("SX6",1,aSx6EW1[nCont],"O Parametro",aSx6EW1[nCont][1]+aSx6EW1[nCont][2])//Atualizando SX6           
   Next                                                                                                                     
   For nCont := 1 to len(aSX3EW1)                                                                                           
      cTexto += AtuSXX("SX3",2,aSX3EW1[nCont],"O Campo" ,aSX3EW1[nCont][3])//Atualizando SX3                                
   Next                  
   X3Atu(aSX3EW1)                                                                                                   
   //cTexto += MenuEICSPED()                                                                                                      
                                                                                                                            
Return cTexto                                                                                                               
                      

Static Function INIEICSPED()
   Private cUsado1  := ""
   Private cUsado2  := ""

   SX3->(DBSETORDER(2))

   IF SX3->(DBSEEK("W6_FILIAL"))
      cUsado1  := SX3->X3_USADO
   ENDIF

   IF SX3->(DBSEEK("W6_HAWB"))
      cUsado2 := SX3->X3_USADO
   ENDIF

   Aadd(aSX3EW1,{"EW1","01","EW1_FILIAL","C",02,0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal","Branch of the System","@!","",cUsado1,"","",1,"","","","U","N","","","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","02","EW1_CODEMP","C",04,0,"Cod Empresa" ,"","","Codigo da Empresa"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","03","EW1_MANDAN","C",03,0,"Mandante"    ,"","","Mandante"                 ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","04","EW1_NUMDOC","C",10,0,"Numero Doc"  ,"","","Numero do Documento"      ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","05","EW1_DT_DI" ,"D",08,0,"Data DI"     ,"","","Data da DI"               ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","06","EW1_NUMDI" ,"C",10,0,"Num DI"      ,"","","Numero da DI"             ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","07","EW1_INDFIS","C",01,0,"Ind Pes Jur" ,"","","Indicador Pessoa Juridica","","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","08","EW1_CODFIS","C",06,0,"Cod Pes Jur" ,"","","Codigo da Pessoa Juridica","","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","09","EW1_NUMNF" ,"C",06,0,"Numero NF"   ,"","","Numero da Nota Fiscal"    ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","10","EW1_SERNF" ,"C",03,0,"Serie NF"    ,"","","Serie da Nota Fiscal"     ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","11","EW1_CODPRO","C",15,0,"Cod Produto" ,"","","Codigo do Produto"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","12","EW1_CODNBM","C",10,0,"Cod NBM_NCM" ,"","","Codigo NBM_NCM"           ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","13","EW1_VLRUN" ,"N",15,2,"Valor Unit"  ,"","","Valor Unitario na Moeda"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","14","EW1_VLRUNR","N",18,8,"Vlr Unit RS" ,"","","Valor Unitario em Reais"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","15","EW1_VLPRO" ,"N",14,2,"Valor Prod"  ,"","","Valor dos Produtos"       ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","16","EW1_VL_FRE","N",15,2,"Desp Fretes" ,"","","Despesas de Fretes"       ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","17","EW1_VL_SEG","N",15,2,"Desp Seguros","","","Despesas de Seguros"      ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","18","EW1_DESADU","N",15,2,"Desp Adua"   ,"","","Despesas Aduaneiras"      ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","19","EW1_VL_NF" ,"N",15,2,"Valor NF"    ,"","","Valor da Nota Fiscal"     ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","20","EW1_BS_IPI","N",15,2,"Base IPI"    ,"","","Base de Calculo do IPI"   ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","21","EW1_ALIPI" ,"N",06,2,"Aliq IPI"    ,"","","Aliquota do IPI"          ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","22","EW1_VL_IPI","N",15,2,"Valor IPI"   ,"","","Valor do IPI"             ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","23","EW1_BS_ICM","N",15,2,"Base Icms"   ,"","","Base de Calculo do Icms"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","24","EW1_ALIICM","N",06,2,"Aliq Icms"   ,"","","Aliquota do Icms"         ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","25","EW1_VL_ICM","N",14,2,"Valor Icms"  ,"","","Valor do Icms"            ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","26","EW1_BS_II" ,"N",15,2,"Base II"     ,"","","Base de Calculo do II"    ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","27","EW1_ALI_II","N",06,2,"Aliq II"     ,"","","Aliquota do II"           ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","28","EW1_VL_II" ,"N",15,2,"Valor II"    ,"","","Valor do II"              ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","29","EW1_VL_PIS","N",15,2,"Valor PIS"   ,"","","Valor do PIS"             ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","30","EW1_BS_PIS","N",15,2,"Base PIS"    ,"","","Base de Calculo do PIS"   ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","31","EW1_ALIPIS","N",06,2,"Aliq PIS"    ,"","","Aliquota do PIS"          ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","32","EW1_VL_COF","N",15,2,"Vlr Cofins"  ,"","","Valor do Cofins"          ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","33","EW1_BS_COF","N",15,2,"Base Cofins" ,"","","Base de Calculo do Cofins","","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","34","EW1_AL_COF","N",06,2,"Aliq Cofins" ,"","","Aliquota do Cofins"       ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","35","EW1_ADUSIC","N",15,2,"Desp Adu Icm","","","Despesas Adua sobre Icms" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","36","EW1_MOEORI","C",03,0,"Moeda Origem","","","Moeda do Pais de Origem"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","37","EW1_LIQMER","N",18,8,"Vlr DI RS"   ,"","","Valor Liq Mercadoria RS"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","38","EW1_MER_US","N",18,8,"Vlr DI USS"  ,"","","Valor da Mercadoria USS"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","39","EW1_MER_MO","N",15,2,"Vlr DI Proc" ,"","","Valor DI Moeda Processo"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","40","EW1_PRSEDI","C",01,0,"Prod Ser Dir","","","Produto Servico Direito"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","41","EW1_MOEOPF","C",03,0,"Moeda Frete" ,"","","Moeda de Operacao Frete"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","42","EW1_FREMOE","N",15,2,"Desp Fretes" ,"","","Despesas de Fretes Moeda" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","43","EW1_MOE_OP","C",03,0,"Moeda Seguro","","","Moeda de Operacao Seguro" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","44","EW1_SEGMOE","N",15,2,"Desp Seguros","","","Desp Seguros Moeda"       ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","45","EW1_INTEG" ,"C",01,0,"Ind Integrac","","","Indicador de Integracao"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","46","EW1_CHAV"  ,"C",18,0,"Chave Seq"   ,"","","Chave Sequencial"         ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
   Aadd(aSX3EW1,{"EW1","47","EW1_DTINT" ,"D",08,0,"Dt Integrac" ,"","","Data da Integracao"       ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})

Return Nil                           

/*Static Function MENUEICSPED()
   Local hFile, hFile2
   Local cBuffer    := "", cBase := ""
   Local nSize      := 0
   Local cFuncao    := ""
   Local cDesGrupo  := ""
   Local cDesItem1  := ""
   Local cType      := ""
   Local cNroModulo := ""
   Local aTabelas, nI
   Local aOpcoes
   Local nPos, nPos1, nPos2, cMenu:=""
   Local cRet
   Private cModulo  := ""
   Private cFile    := ""

   Begin Sequence

      cFile := "SIGAEIC.xnu"

      aOpcoes := {"EICTR175","EICIN100","EICWU100","EICOR102","EICTE110","EICIP300","EICAP200"}

      hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)

      IF fError() <> 0
         MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
         lRet := .F.
         Break
      Endif

      //Verifica o Tamaqnho total do arquivo
      nSize := fSeek(hFile,0,2)

      //Posiciona no Inicio do Arquivo
      FSeek(hFile,0)

      cBuffer  := Space(nSize) // Aloca buffer
      FRead(hFile,@cBuffer,nSize) // Efetua leitura

      //Fecha arquivo
      FClose(hFile)


      //Inicializa as Variaveis que serão utilizadas na alteração do Menu.
      cFuncao    := "EICINTFIS"
      cDesGrupo  := ""
      cDesItem1  := "Integração Fiscal"
      cType      := "3"
      aTabelas   := {"EW1","SW9"}
      cNroModulo := "17"

      For nI := 1 To Len(aOpcoes)
         If At(AllTrim(aOpcoes[nI]),Upper(cBuffer)) == 0
            Loop
         Else
            cBase := aOpcoes[nI]
            Exit
         EndIf
      Next

      //Verifica se a função que será incluída não existe no menu.
      nPos := At(AllTrim(cFuncao),Upper(cBuffer))

      If nPos == 0

         hFile2 := FCreate(cFile,0)

         //Renomeia o menu antigo
         FRename(cFile,"MENU_OLD.XNU")

         nPos1 := At(Alltrim(cBase),Upper(cBuffer))
         If !Empty(cDesGrupo)
            nPos2 := At("<MENU STATUS",Substr(Upper(cBuffer),nPos1,nSize))
         Else
            nPos2 := At("</MENUITEM>",Substr(Upper(cBuffer),nPos1,nSize)) + 11
         EndIf
         nPos := nPos1 + nPos2

         If !Empty(cDesGrupo)
            cMenu := "<Menu Status="+CHR(34)+"Enable"+CHR(34)+">"                                 +ENTER +;
                     Space(24)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                     Space(24)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                    Space(24)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER + Space(24)
         Else
            cMenu += ENTER + Space(60)
         EndIf
         cMenu := cMenu + "<MenuItem Status="+CHR(34)+"Enable"+CHR(34)+">"            +ENTER +;
                  Space(80)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                  Space(80)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                  Space(80)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                  Space(80)+"<Function>"+cFuncao+"</Function>"                                 +ENTER +;
                  Space(80)+"<Type>"+cType+"</Type>"                                           +ENTER
                  For nI := 1 To Len(aTabelas)
                     cMenu += Space(80)+"<Tables>"+aTabelas[nI]+"</Tables>"+ENTER
                  Next
         cMenu += Space(80)+"<Access>xxxxxxxxxx</Access>"                                      +ENTER +;
                  Space(80)+"<Module>"+cNroModulo+"</Module>"                                  +ENTER +;
                  Space(60)+"</MenuItem>"                                                    //+ENTER

         If !Empty(cDesGrupo)
            cMenu += Space(16)+"</Menu>"                                                        +ENTER + Space(16)
         Else
            cMenu += Space(16)
         EndIf

         cBuffer := Substr(cBuffer,1,nPos-2) + cMenu + Substr(cBuffer,nPos-1,nSize)

         Fwrite(hFile2,cBuffer,Len(cBuffer))

         cRet := "O menu do módulo SigaEIC foi atualizado." + ENTER

      Else

         cRet := "Não foi necessário atualizar o menu módulo SigaEIC." + ENTER

      EndIf

      fClose(hFile2)

   End Sequence

Return cRet*/

/*
// FIM update SPED
*/     

Static Function UE714342()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

	aadd(aSIX,{"EEQ",;                               //Indice
		"1",;                                        //Ordem
		"EEQ_FILIAL+EEQ_PREEMB+EEQ_PARC+EEQ_FASE",;  //Chave
		"Processo + Nro. Parcela + Fase",;           //Descricao Port.
		"Processo + Nro Cuota + Fase" ,;             //Descricao Spa.
		"Processo + Instal. No. + Fase",;            //Descricao Eng.
		"S",; 					                     //Proprietario
		"",;  					                     //F3
		"",;  					                     //NickName
		"S"}) 					                     //ShowPesq

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !DbSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
	    	   #IFDEF TOP
	 		      TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
               #ENDIF   
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


*------------------------------*
Static Function UILAYDESP()
*------------------------------*
Local aSX6           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX6	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criacao de novo parâmetro no dicionário SX6
   aadd(aSX6,{	Space(2),; 			//Filial
		"MV_LAYDESP",;	    //Variavel
		"L",;				//Tipo
		"Define se no Layout do Envio ao Despachante o",;
		"",;
		"",;
		"campo Código do Item irá respeitar tamanho 30",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"F",;
		"F",;
		"F",;
		"S",;
		"N"})

   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
            dbCommit()
        	MsUnLock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   EndIf

End Sequence

Return cTexto

/*
Funcao      : UFISPROF()
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Criar/Acertar estrutura das rotinas de Proforma Invoice e Integração Fiscal
Autor       : Thiago Rinaldi Pinto - TRP
Data/Hora   : 27/01/2009
Obs.        : Esta função também funciona como um QBG para corrigir problema de duplicação da tabela EW0 nas rotinas de Proforma e Integração Fiscal.
*/
*-----------------------------*
Static Function UFISPROF()
*-----------------------------*

Local j, i
Local aCmp:= {}
Local lErro:= .F.
Local cTexto:= ""


aCmp := {{"EW0","EW0_NUM_RE"},{"EW0","EW0_SERNF" },;
         {"EW0","EW0_CODEMP"},{"EW0","EW0_INDFIS"},{"EW0","EW0_CODPRO"},;
         {"EW0","EW0_MANDAN"},{"EW0","EW0_CODFIS"},{"EW0","EW0_CODNBM"},;
         {"EW0","EW0_DOCFAT"},{"EW0","EW0_NUMNF" },{"EW0","EW0_NUMATO"},;
         {"EW0","EW0_DAT_RE"},{"EW0","EW0_PESBRU"},{"EW0","EW0_PESLIQ"},;
         {"EW0","EW0_VLRUN" },{"EW0","EW0_NUMDDS"},{"EW0","EW0_DTDDS" },;
         {"EW0","EW0_DATEMB"},{"EW0","EW0_DATAV" },{"EW0","EW0_MOEOP" },;
         {"EW0","EW0_VLLIQ" },{"EW0","EW0_VLMER" },{"EW0","EW0_VLMOED"},;
         {"EW0","EW0_NUMFAT"},{"EW0","EW0_DATFAT"},{"EW0","EW0_INDTP" },;
         {"EW0","EW0_IPRSE" },{"EW0","EW0_INTP"  },{"EW0","EW0_CMEXP" },;
         {"EW0","EW0_DTCOM" },{"EW0","EW0_NUCON" },{"EW0","EW0_DTCON" },;
         {"EW0","EW0_INDAVE"},{"EW0","EW0_CODREL"},{"EW0","EW0_INTEG" },;
         {"EW0","EW0_CHAV"  },{"EW0","EW0_DTINT" }}
                     
                     
//Busca pelos campos do Sped na tabela EW0
If ChkFile("EW0") .Or. Select("EW0") > 0
   For j:=1 To Len(aCmp)
      If (aCmp[j][1])->(FieldPos(aCmp[j][2])) <> 0
         lErro := .T.
         Exit
      EndIf
   Next 
EndIf

If lErro   

   cTexto+= UAVINTFIS()
   
   __SetX31Mode(.F.)
   If Select("EW2")>0
      DbSelectArea("EW2")
      dbCloseArea()
   EndIf
   X31UpdTable("EW2")
   If __GetX31Error()
      Alert(__GetX31Trace())
      
      cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : EW2 " + NL
   EndIf
   
   EW0->(DbGotop())
   
   Do While EW0->(!EOF()) 
   
      If !Empty(EW0->EW0_NUMNF) .OR. !Empty(EW0->EW0_CMEXP)
      
         Reclock("EW2",.T.)
         
         EW2->EW2_FILIAL:= EW0->EW0_FILIAL
         EW2->EW2_CODEMP:= EW0->EW0_CODEMP
         EW2->EW2_MANDAN:= EW0->EW0_MANDAN 
         EW2->EW2_DOCFAT:= EW0->EW0_DOCFAT
         EW2->EW2_DAT_RE:= EW0->EW0_DAT_RE
         EW2->EW2_NUM_RE:= EW0->EW0_NUM_RE
         EW2->EW2_INDFIS:= EW0->EW0_INDFIS
         EW2->EW2_CODFIS:= EW0->EW0_CODFIS
         EW2->EW2_NUMNF := EW0->EW0_NUMNF
         EW2->EW2_SERNF := EW0->EW0_SERNF
         EW2->EW2_CODPRO:= EW0->EW0_CODPRO
         EW2->EW2_CODNBM:= EW0->EW0_CODNBM
         EW2->EW2_NUMATO:= EW0->EW0_NUMATO
         EW2->EW2_PESBRU:= EW0->EW0_PESBRU
         EW2->EW2_PESLIQ:= EW0->EW0_PESLIQ
         EW2->EW2_VLRUN := EW0->EW0_VLRUN
         EW2->EW2_NUMDDS:= EW0->EW0_NUMDDS
         EW2->EW2_DTDDS := EW0->EW0_DTDDS
         EW2->EW2_DATEMB:= EW0->EW0_DATEMB
         EW2->EW2_DATAV := EW0->EW0_DATAV
         EW2->EW2_MOEOP := EW0->EW0_MOEOP
         EW2->EW2_VLLIQ := EW0->EW0_VLLIQ
         EW2->EW2_VLMER := EW0->EW0_VLMER
         EW2->EW2_VLMOED:= EW0->EW0_VLMOED
         EW2->EW2_NUMFAT:= EW0->EW0_NUMFAT
         EW2->EW2_DATFAT:= EW0->EW0_DATFAT
         EW2->EW2_INDTP := EW0->EW0_INDTP
         EW2->EW2_IPRSE := EW0->EW0_IPRSE
         EW2->EW2_INTP  := EW0->EW0_INTP
         EW2->EW2_CMEXP := EW0->EW0_CMEXP
         EW2->EW2_DTCOM := EW0->EW0_DTCOM
         EW2->EW2_NUCON := EW0->EW0_NUCON
         EW2->EW2_DTCON := EW0->EW0_DTCON
         EW2->EW2_INDAVE:= EW0->EW0_INDAVE
         EW2->EW2_CODREL:= EW0->EW0_CODREL
         EW2->EW2_INTEG := EW0->EW0_INTEG
         EW2->EW2_CHAV  := EW0->EW0_CHAV
         EW2->EW2_DTINT := EW0->EW0_DTINT 
         
         EW2->(MsUnlock())
      
         Reclock("EW0",.F.)
         EW0->(DbDelete())
         EW0->(MsUnlock())
      
      Endif
      
      EW0->(DbSkip())
   
   Enddo

   For i:=1 To Len(aCmp)
      DbSelectArea("SX3")
      SX3->(DbSetOrder(2))
      
      If SX3->(DbSeek(aCmp[i][2]))
         Reclock("SX3",.F.)
         SX3->(DbDelete())
         SX3->(MsUnlock())
      Endif   
   Next                     

   //Acerto dos índices da tabela EW0
   dbSelectArea("SIX")
   SIX->(DbSetOrder(1))	
   If SIX->(DBSEEK("EW0"+"1"))
      RecLock("SIX",.F.)
      CHAVE:="EW0_FILIAL+EW0_PO_NUM+EW0_NR_PRO+EW0_POSICA"
      DESCRICAO:="PO+No. Proforma+Posicao"
      DESCSPA:="PO+No. Proforma+Posicao"
      DESCENG:="PO+No. Proforma+Posicao"
      PROPRI:="S"
      SIX->(MSUNLOCK())
      cTexto+= "Índice da tabela EW0 foi atualizado com sucesso!"  +NL
   Else
      cTexto+= "Índice da tabela EW0 não foi encontrado!" +NL   
   EndIf

   If SIX->(DBSEEK("EW0"+"2"))
      RecLock("SIX",.F.)
      CHAVE:="EW0_FILIAL+EW0_PO_NUM+EW0_POSICA"
      DESCRICAO:="PO+Posica"
      DESCSPA:="PO+Posica"
      DESCENG:="PO+Posica"
      PROPRI:="S"
      SIX->(MSUNLOCK())
      cTexto+= "Índice da tabela EW0 foi atualizado com sucesso!" +NL
   Else
      cTexto+= "Índice da tabela EW0 não foi encontrado!" +NL
   EndIf

   //Acerto da tabela EW0
   dbSelectarea("SX2")
   SX2->(DbSetOrder(1))

   IF SX2->(DbSeek("EW0"))
      RecLock("SX2", .F.)
      SX2->X2_PATH :="\DATA\"
      SX2->X2_NOME :="ITENS PROFORMA"
      SX2->X2_NOMESPA:="ITENS PROFORMA"
      SX2->X2_NOMEENG:="ITENS PROFORMA"
      SX2->X2_MODO :='E'
      SX2->(MsUnlock())
      cTexto += "A tabela EW0 foi atualizada."  +NL
   Else
      cTexto += "A tabela EW0 não foi encontrada"  +NL
   EndIf

   __SetX31Mode(.F.)
   If Select("EW0")>0
      DbSelectArea("EW0")
      dbCloseArea()
   EndIf
   X31UpdTable("EW0")
   If __GetX31Error()
      Alert(__GetX31Trace())
      
      cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : EW0 " + NL
   EndIf

Else

   cTexto+= UI076013()   //Criação da estrutura para a rotina da Proforma Invoice
   cTexto+= UAVINTFIS()  //Criação da estrutura para a rotina do Sped
   
Endif  


Return cTexto

*-------------------------*
Static Function UC036575()
*-------------------------*   

Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("D2_QTDEDEV")) //Este é um campo não usado
      For nI := 1 To SX3->(FCount())
	      
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
	      
      Next
   EndIf
   
   
   //Criacao de novo campo na tabela EES
   Aadd(aSX3,{"EES",;	            //Arquivo
              "24",;	  		//Ordem
			  "EES_QTDDEV",;				//Campo
			  "N",;			            //Tipo
		      11,;			                //Tamanho
			  2,;							//Decimal
			  "Qtde. Dev.",;            //Titulo
			  "Qtde. Dev.",;	        //Titulo SPA
			  "Qtde. Dev.",;		    //Titulo ENG
			  "Quantidade Devovida",;	//Descricao
			  "Quantidade Devovida",;   //Descricao SPA
			  "Quantidade Devovida",;	//Descricao ENG
			  "@E 99,999,999.99",;	    //Picture
			  "",;						//VALID
			  cUsado,;					//USADO
			  "",;						//RELACAO
			  "",;						//F3
			  1,;						//NIVEL
			  cReserv,;					//RESERV
			  "",;						//CHECK
			  "",;						//TRIGGER
			  "S",;						//PROPRI
			  "N",;						//BROWSE
			  "",;						//VISUAL
			  "",;						//CONTEXT
			  "",;						//OBRIGAT
			  "",;						//VLDUSER
			  "",;						//CBOX
			  "",;						//CBOX SPA
			  "",;						//CBOX ENG
			  "",;						//PICTVAR
			  "",;						//WHEN
			  "",;						//INIBRW
			  "",;						//SXG
			  "",;						//FOLDER			
			  "N"})						//PYME

   Aadd(aSX3,{"EES",;	            //Arquivo
              "25",;   	  		//Ordem
			  "EES_VALDEV",;				//Campo
			  "N",;			            //Tipo
		      14,;			                //Tamanho
			  2,;							//Decimal
			  "Valor Dev.",;            //Titulo
			  "Valor Dev.",;	        //Titulo SPA
			  "Valor Dev.",;		    //Titulo ENG
			  "Valor Devovido",;	//Descricao
			  "Valor Devovido",;   //Descricao SPA
			  "Valor Devovido",;	//Descricao ENG
			  "@E 9,999,999,999.99",;	    //Picture
			  "",;						//VALID
			  cUsado,;					//USADO
			  "",;						//RELACAO
			  "",;						//F3
			  1,;						//NIVEL
			  cReserv,;					//RESERV
			  "",;						//CHECK
			  "",;						//TRIGGER
			  "S",;						//PROPRI
			  "N",;						//BROWSE
			  "",;						//VISUAL
			  "",;						//CONTEXT
			  "",;						//OBRIGAT
			  "",;						//VLDUSER
			  "",;						//CBOX
			  "",;						//CBOX SPA
			  "",;						//CBOX ENG
			  "",;						//PICTVAR
			  "",;						//WHEN
			  "",;						//INIBRW
			  "",;						//SXG
			  "",;						//FOLDER			
			  "N"})						//PYME 

   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !DbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If lSX3
      cTexto := 'Foram atualizadas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)          
   Else
      cTexto := 'O Update de atualização da tabela EES já foi aplicado neste ambiente : '+CHR(13)+CHR(10)             
   EndIf
   
End Sequence

Return cTexto

*--------------------------*
Static Function UI710557()
*--------------------------*

Local cTexto := ""

SX3->(DbSetOrder(2))

If SX3->(DbSeek(AvKey("WI_IDVL","X3_CAMPO")))
   RecLock("SX3",.F.)
   SX3->X3_VALID := 'Pertence("1234") .and. EA110Valid() .and. TRB->WI_DESP <> "101"'
   SX3->X3_CBOX  := '1=Valor;2=Percentual;3=Quantidade;4=Peso' 
   SX3->X3_CBOXSPA := '1=Valor;2=Percentual;3=Quantidade;4=Peso'  
   SX3->X3_CBOXENG := '1=Valor;2=Percentual;3=Quantidade;4=Peso' 
   SX3->X3_VISUAL  := 'A'
   SX3->X3_CONTEXT := 'R'
   cTexto += 'Campo WI_IDVL atualizado na Base' +NL   
Else
   cTexto += 'Campo WI_IDVL não encontrado na Base' +NL
  
EndIf
   
Return cTexto   

*-------------------------*
Static Function UI714773()
*-------------------------*
             
Local aSX3           := {}
Local cReserv        := ''
Local cUsado         := '' 
Local nI     
Local cTexto         := ""             

Begin Sequence

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))
   If SX3->(MsSeek("W2_FRETEIN"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
	        cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next  
   EndIf
   
   //Criacao de novo campo na tabela SW2
   Aadd(aSX3,{"SW2",;	                                                //Arquivo
              "A9",;					                                //Ordem
			  "W2_FREINC",;                                             //Campo
			  "C",;			                                            //Tipo
		      1,;			                                            //Tamanho
			  0,;							                            //Decimal
			  "Frete Incl.",;                                           //Titulo
			  "Frete Incl.",;	                                        //Titulo SPA
			  "Frete Incl.",;		                                    //Titulo ENG
			  "Frete Incluso",;                                         //Descricao
			  "Frete Incluso",;                                         //Descricao SPA
			  "Frete Incluso",;         	                            //Descricao ENG
			  "@!",;                 					                //Picture
              'Pertence("12")',; 	                                                    //VALID
			  cUsado,;					                                //USADO
			  '"2"',;   				                                //RELACAO
			  "",;				                                        //F3
			  1,;						                                //NIVEL
			  cReserv,;					                                //RESERV
			  "",;						                                //CHECK
			  "",;						                                //TRIGGER
			  "S",;						                                //PROPRI
			  "R",;						                                //BROWSE
			  "A",;						                                //VISUAL
			  "",;					                                	//CONTEXT
			  "",;						                                //OBRIGAT
			  "",;					                                	//VLDUSER
			  "1=Sim;2=Nao",;                                       	//CBOX
			  "1=Sim;2=Nao",;	    				                    //CBOX SPA
			  "1=Sim;2=Nao",;    					                    //CBOX ENG
			  "",;					                                	//PICTVAR
			  "",;                   	                                //WHEN
			  "",;					                                	//INIBRW
			  "",;					                                	//SXG
			  "3",;					                                	//FOLDER			
			  "N"})					                                	//PYME

cTexto += X3Atu(aSX3)               

End Sequence   
   
Return cTexto    

*--------------------------*
Static Function UE715551()  
*--------------------------*
Local cTexto := ''

SX2->(DBSETORDER(1))

   IF SX2->(DBSEEK("EEW"))
      
      RECLOCK("SX2", .F.)
      SX2->X2_UNICO   := "EEW_FILIAL+EEW_COD_I+EEW_SEQUEN+EEW_PROEMB"
      SX2->(MSUNLOCK())
      cTexto := 'Tabela EEW foi atualizada com sucesso.'
   ELSE
      cTexto := 'Atenção: tabela EEW não foi encontrada na base !!!'
   ENDIF

Return cTexto

*-----------------------------------------------------------------------------------*
Static Function UDRAWSC()
*-----------------------------------------------------------------------------------*
Local cTexto    := ''
Local aSIXEstrut:= {}
Local aSIX      := {}
Local lSIX      := .F.
Local i         := 0
Local j         := 0
Local cAlias    := '' 
Local aSX2Estrut:= {}
Local aSX2      := {}
Local lSX2      := .F.
Local aSX3Estrut:= {} 
Local aSX3      := {}
Local lSX3      := .F.
Local cReserv1:=cUsado1:=cReserv2:=cUsado2:=cReserv3:=cUsado3:=cReserv4:=cUsado4:=cReserv5:=cUsado5:= ''
Local cReserv6:=cUsado6:=cReserv7:=cUsado7:=cReserv8:=cUsado8:=cReserv9:=cUsado9:=cReserv10:=cUsado10:= ''
Local nI


Begin Sequence       

// Atualização dos indices na tabela SIX
   aSIXEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

   aadd(aSIX,{"EDG",;           //Indice
		"1",;                    //Ordem
		"EDG_FILIAL+EDG_PREEMB+EDG_SEQEMB",;    //Chave
		"Embarque+Seq.Item Embarque+Insumo",;   //Descricao Port.
		"Embarque+Seq.Item Embarque+Insumo",;	//Descricao Spa.
		"Embarque+Seq.Item Embarque+Insumo",;	//Descricao Eng.
		"S",; 					 //Proprietario
		"",;  					 //F3
		"",;  					 //NickName
		"S"}) 					 //ShowPesq
				 //ShowPesq
   
   ProcRegua(Len(aSIX))

   dbSelectArea("SIX")
   SIX->(DbSetOrder(1))	

   For i:= 1 To Len(aSIX)
       If !Empty(aSIX[i,1])
	       If !MsSeek(aSIX[i,1]+aSIX[i,2])
		      RecLock("SIX",.T.)
			  lDelInd := .F.
		   Else
			  RecLock("SIX",.F.)
			  lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		   EndIf
		
		   If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aSIXEstrut[j])>0
					FieldPut(FieldPos(aSIXEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] +CHR(13)+CHR(10) )
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		 EndIf
	 	 IncProc("Atualizando índices...")
	   EndIf
	   If lSix
	      cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
       EndIf
   Next i
//////////////////////      
//Criação de Tabelas// 
//////////////////////

// Atualiza SX2 
   aSX2Estrut:= { "X2_CHAVE","X2_PATH"  ,"X2_ARQUIVO"  ,"X2_NOME" ,"X2_NOMESPA","X2_NOMEENG","X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,;
        	   "X2_TTS","X2_UNICO","X2_PYME"}

   //Criacao de novo campo na tabela EES
   Aadd(aSX2,{"EDG",;    //Chave
              "\DATA\",; //Pasta
	          "EDG010",; //Arquivo
              "Insumos sem Cobertura Cambial",; //Descrição
              "Insumos sem Cobertura Cambial",; //Descricao SPA
              "Insumos sem Cobertura Cambial",; //Descricao ENG
                   ,; //Rotina
              "E"  ,; //Modo
                   ,; //Deletado
                   ,; //TTS
              "EDG_FILIAL+EDG_PREEMB+EDG_SEQEMB+EDG_ITEM"     ,; //Unico
                   }) //PYME

   ProcRegua(Len(aSX2))

   SX2->(DbSetOrder(1))

   For i:= 1 To Len(aSX2)
       If !Empty(aSX2[i][1])
		  If !SX2->(dbSeek(aSX2[i,1]))
		     lSX2	:= .T.
			 If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
				aAdd(aArqUpd,aSX2[i,1])
			 EndIf
			 RecLock("SX2",.T.)
			 For j:=1 To Len(aSX2[i])
				 If FieldPos(aSX2Estrut[j])>0 .And. aSX2[i,j] != NIL
					FieldPut(FieldPos(aSX2Estrut[j]),aSX2[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  Endif
	   EndIf
   Next i

   If lSX2
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
   EndIf
   
/////////////////////      
//Criação de Campos// 
///////////////////// 

aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
               "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
               "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
               "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME" }


DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo Usado
SX3->(DbSetOrder(2))     
If SX3->(MsSeek("ED1_PREEMB"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv1 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado1  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("EE9_SEQEMB"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv2 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado2  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf
     
If SX3->(MsSeek("ED2_ITEM"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv3 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado3  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("ED2_NCM"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv4 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado4  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("ED2_UMITEM"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv5 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado5  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("ED2_QTD"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv6 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado6  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("ED2_PRCUNI"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv7 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado7  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("ED2_VALEMB"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv8 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado8  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("ED2_TX_MOE"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv9 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado9  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("EE9_ATOCON"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv10 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado10  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

cAlias := ""
 
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "01",;					   //Ordem
			  "EDG_FILIAL",;	           //Campo    
			  "C",;			               //Tipo
		       2,;			               //Tamanho
			   0,;						   //Decimal
			  "Filial",;                   //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Filial",;                   //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;           			   //VALID
			  "",;   	   				   //USADO
			  "",;					       //RELACAO
			  ,;						   //F3
			   1,;						   //NIVEL
			  "",;			    	       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "S"})						   //PYME  

     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "02",;					   //Ordem
			  "EDG_PREEMB",;	           //Campo    
			  "C",;			               //Tipo
		       20,;			               //Tamanho
			   0,;						   //Decimal
			  "Embarque",;                 //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Embarque",;                 //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  ,;                           //VALID
			  cUsado1,;   	               //USADO
			  "",;   					   //RELACAO
			  ,;					       //F3
			   1,;						   //NIVEL
			  cReserv1,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;				           //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "03",;					   //Ordem
			  "EDG_SEQEMB",;	           //Campo    
			  "C",;			               //Tipo
		       6,;			               //Tamanho
			   0,;						   //Decimal
			  "Seq. Item Embarque",;       //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Seq. Item Embarque",;       //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@R !!!!!!!!!!",;    		   //Picture
			  ,;                           //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv2,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;				           //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  


     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "04",;					   //Ordem
			  "EDG_ITEM",;	               //Campo    
			  "C",;			               //Tipo
		       15,;			               //Tamanho
			   0,;						   //Decimal
			  "Insumo",;                   //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Insumo",;                   //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  ,;   			               //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  


    
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "05",;					   //Ordem
			  "EDG_NCM",;	               //Campo    
			  "C",;			               //Tipo
		       10,;			               //Tamanho
			   0,;						   //Decimal
			  "NCM",;                      //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "NCM",;                      //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@R 9999.99.99",;    		   //Picture
			  "",;                         //VALID
			  cUsado4,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv4,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "06",;					   //Ordem
			  "EDG_UNID",;	               //Campo    
			  "C",;			               //Tipo
		       2,;			               //Tamanho
			   0,;						   //Decimal
			  "Unidade de Medida",;        //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Unidade de Medida",;        //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado5,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv5,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "07",;					   //Ordem
			  "EDG_QTD",;	               //Campo    
			  "N",;			               //Tipo
		      15,;			               //Tamanho
			   5,;						   //Decimal
			  "Quantidade",;               //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Quantidade de Insumo",;     //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 999,999,999.99999",;     //Picture
			  "Positivo()",;               //VALID
			  cUsado6,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv6,;			       //RESERV
			  ,;						   //CHECK
			  "S",;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "08",;					   //Ordem
			  "EDG_PRCUNI",;	           //Campo    
			  "N",;			               //Tipo
		      14,;			               //Tamanho
			   7,;						   //Decimal
			  "Preço Unit.",;              //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Preço Unitário",;           //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 999,999.9999999",;       //Picture
			  "Positivo()",;               //VALID
			  cUsado7,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv7,;			       //RESERV
			  ,;						   //CHECK
			  "S",;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "09",;					   //Ordem
			  "EDG_VALEMB",;	           //Campo    
			  "N",;			               //Tipo
		      14,;			               //Tamanho
			   2,;						   //Decimal
			  "Vl.L.Emb US$",;                     //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Valor no Local de Embarque US$",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 99,999,999,999.99",;     //Picture
			  "Positivo()",;               //VALID
			  cUsado8,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv8,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "10",;					   //Ordem
			  "EDG_TX_MOE",;	           //Campo    
			  "N",;			               //Tipo
		      15,;			               //Tamanho
			   8,;						   //Decimal
			  "Taxa Moeda",;               //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Taxa Moeda US$",;           //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 999,999.99999999",;      //Picture
			  "Positivo()",;               //VALID
			  cUsado9,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv9,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "11",;					   //Ordem
			  "EDG_VALOR",;	               //Campo    
			  "N",;			               //Tipo
		       17,;			               //Tamanho
			   2,;						   //Decimal
			  "Valor R$",;                 //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Valor em Reais",;           //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 99,999,999,999.99",;     //Picture
			  "Positivo()",;           	   //VALID
			  cUsado10,;   	   			   //USADO
			  "",;					       //RELACAO
			  ,;						   //F3
			   1,;						   //NIVEL
			  cReserv10,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EE9",;	                   //Arquivo
              "A5",;					   //Ordem
			  "EE9_VLSCOB",;	           //Campo    
			  "N",;			               //Tipo
		       18,;			               //Tamanho
			   8,;						   //Decimal
			  "Vl.Tot.S Cob",;                 //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Valor Total sem Cobertura Cambial",;   //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 999,999,999.99999999",;  //Picture
			  "Positivo()",;               //VALID
			  cUsado10,;   	               //USADO
			  "",;   					   //RELACAO
			  ,;					       //F3
			   1,;						   //NIVEL
			  cReserv10,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ".F.",;					   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     
DbSelectArea("SX3")
SX3->(DbSetOrder(2))

//Para inclusão   
For i:= 1 To Len(aSX3)
   If !DbSeek(aSX3[i,3]) 
      If !(aSX3[i,1]$cAlias) 
         lSX3	:= .T.
         cAlias  += aSX3[i,1]+"/"
         aAdd(aArqUpd,aSX3[i,1])
      EndIf
      RecLock("SX3",.T.)
      For j:=1 To Len(aSX3[i])
         If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != Nil              
            FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
         EndIf   
      Next j                      
      dbCommit()
      MsUnLock()
      IncProc("Atualizando Dicionario de Dados...")                     
      cTexto += "Campo "+ Alltrim(aSX3[i,3])+ " incluso com Sucesso" +CHR(13)+CHR(10)  
   EndIf  
Next i              


If SX3->(DbSeek("EE9_SEQED3"))
   RecLock("SX3",.F.)
   SX3->X3_USADO := cUsado10
   SX3->X3_RESERV:= cReserv10
   SX3->(MsUnlock())
   cTexto += "Campo EE9_SEQED3 foi atualizado com sucesso" +CHR(13)+CHR(10)
Else
   cTexto += "ATENÇÃO: O campo EE9_SEQED3 não está cadastrado no sistema" +CHR(13)+CHR(10)
EndIf
 
DbSelectArea("SX7")
SX7->(DbSetOrder(1))

IF !SX7->(DbSeek("EDG_QTD   "+"001"))
   RecLock("SX7", .T.)
   SX7->X7_CAMPO:= "EDG_QTD"
   SX7->X7_SEQUENC:= "001"
   SX7->X7_REGRA:= "WorkEDG->EDG_QTD * WorkEDG->EDG_PRCUNI"
   SX7->X7_CDOMIN:= "EDG_VALEMB"
   SX7->X7_TIPO:= "P"
   SX7->X7_SEEK:= "N"
   SX7->X7_ALIAS:= ""
   SX7->X7_ORDEM:= 1
   SX7->X7_CHAVE:= ""
   SX7->X7_CONDIC:= ""
   SX7->X7_PROPRI:= "S"
   SX7->(MsUnlock())
   cTexto += "Gatilho para o campo EDG_QTD foi incluído com sucesso" +CHR(13)+CHR(10) 
Else
   cTexto += "Gatilho para o campo EDG_QTD já existe no dicionário de dados" +CHR(13)+CHR(10) 
Endif

IF !SX7->(DbSeek("EDG_PRCUNI"+"001"))
   RecLock("SX7", .T.)
   SX7->X7_CAMPO:= "EDG_PRCUNI"
   SX7->X7_SEQUENC:= "001"
   SX7->X7_REGRA:= "WorkEDG->EDG_QTD * WorkEDG->EDG_PRCUNI"
   SX7->X7_CDOMIN:= "EDG_VALEMB"
   SX7->X7_TIPO:= "P"
   SX7->X7_SEEK:= "N"
   SX7->X7_ALIAS:= ""
   SX7->X7_ORDEM:= 1
   SX7->X7_CHAVE:= ""
   SX7->X7_CONDIC:= ""
   SX7->X7_PROPRI:= "S"
   SX7->(MsUnlock())
   cTexto += "Gatilho para o campo EDG_PRCUNI foi incluído com sucesso" +CHR(13)+CHR(10) 
Else
   cTexto += "Gatilho para o campo EDG_PRCUNI já existe no dicionário de dados" +CHR(13)+CHR(10) 
Endif


End Sequence

Return cTexto 

*---------------------------*
Static Function UI718671()
*---------------------------*
Local cTexto         := ''

dbSelectArea("SX3") 
SX3->(DbSetOrder(2))

If SX3->(DbSeek("WB_SWIFT")) 
   RecLock("SX3", .F.)
   SX3->X3_RELACAO := 'POSICIONE("SA2",1,XFILIAL("SA2")+M->WB_FORN,"A2_SWIFT")'
   SX3->(MSUNLOCK())
   cTexto += "O campo WB_SWIFT foi atualizado com sucesso." +CHR(13)+CHR(10)
Else
   cTexto += "O campo WB_SWIFT não foi encontrado no dicionário de dados." +CHR(13)+CHR(10)
EndIf	                     

Return cTexto

/*
Funcao      : UE077456
Parametros  : 
Retorno     : cTexto
Objetivos   : Atualização de gatilhos 
Autor       : 
Data/Hora   : 
Revisao     :
Obs.        :
*/

Static Function UE077456()
Local cTexto := ""
Local aSX7   := {}
Local nCont  := 0
                    
//         "X7_CAMPO"  , "X7_SEQUENC", "X7_REGRA"                                                  
AAdd(aSX7,{"EE8_UNPES" ,"001"        , "IF(ALLWAYSTRUE(EECVLEE8('EE8_PSLQUN')),M->EE8_UNPES,NIL)"})
AAdd(aSX7,{"EE9_UNPES" ,"001"        , "IF(ALLWAYSTRUE(EECVLEE9('EE9_PSLQUN')),M->EE9_UNPES,NIL)"})

For nCont:= 1 To Len(aSX7)
   If SX7->(DBSeek(AvKey(aSX7[nCont][1],"X7_CAMPO")+AvKey(aSX7[nCont][2],"X7_SEQUENC")))
      SX7->(RecLock("SX7", .F.))
      SX7->X7_REGRA:= aSX7[nCont][3]
      SX7->(MsUnlock())
      cTexto += "O gatilho " + aSX7[nCont][1] + " sequência " + aSX7[nCont][2] + " foi atualizado com sucesso." + chr(10)+ chr(13)
   Else
      cTexto += "O gatilho " + aSX7[nCont][1] + " sequência " + aSX7[nCont][2] + " não foi encontrado no dicionário de dados." + chr(10)+ chr(13)
   EndIf
Next

Return cTexto


/*
Funcao      : UE076275
Parametros  : 
Retorno     : cTexto
Objetivos   : Função de processamento da gravação do SX6 - Parâmetros
              MV_AVG0171
Autor       : 
Data/Hora   : 
Revisao     :
Obs.        :
*/

Static Function UE076275()
Local cTexto := "" 
Local lInclui, nInc, nCont, aSX6:= {}

//         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" , "X6_DESCRIC"                                        , "X6_DSCSPA"                                         , "X6_DSCENG"                                         , "X6_DESC1"                                          , "X6_DSCSPA1"                                       , "X6_DSCENG1"                                        , "X6_DESC2"                                          , "X6_DSCSPA2"                                        , "X6_DSCENG2"                                        , "X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" , "X6_PYME"
Aadd(aSX6,{ "  "       ,"MV_AVG0171" , "L"      , "Define se a integração de R. E. irá agrupar os    ", "Define se a integração de R. E. irá agrupar os    ", "Define se a integração de R. E. irá agrupar os    ", "itens por NCM + Descrição.                        ", "itens por NCM + Descrição.                       ", "itens por NCM + Descrição.                        ", "T=Agrupa; F=Não Agrupa (Somente N.C.M.)           ", "T=Agrupa; F=Não Agrupa (Somente N.C.M.)           ", "T=Agrupa; F=Não Agrupa (Somente N.C.M.)           ", ".F."        , ".F."       , ".F."       , "S"        , "N"       })

For nInc:= 1 To Len(aSX6)
   lInclui:= !SX6->(DBSeek(xFilial() + AvKey(aSX6[nInc][2], "X6_VAR")))
   RecLock("SX6", lInclui)
   For nCont:= 1 To SX6->(FCount())
      If nCont > Len(aSX6[nInc])
         Exit
      EndIf
      FieldPut(nCont, aSX6[nInc][nCont])
   Next 
   MsUnlock()

   If lInclui
      cTexto += "Parâmetro incluido com sucesso: " + aSX6[nInc][2]+ chr(13)+ chr(10)
   Else
      cTexto += "Parâmetro atualizado com sucesso: " + aSX6[nInc][2]+ chr(13)+ chr(10)
   EndIf
Next

Return cTexto

/*
Funcao      : 
Parametros  : 
Retorno     : cTexto
Objetivos   : Função de processamento da gravação do SX6 - Parâmetros
              MV_AVG0180
Autor       : 
Data/Hora   : 
Revisao     :
Obs.        :
*/

Static Function UE077613()
Local cTexto := "" 
Local lInclui, nInc, nCont, aSX6:= {}

//         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" , "X6_DESCRIC"                                        , "X6_DSCSPA"                                         , "X6_DSCENG"                                         , "X6_DESC1"                                          , "X6_DSCSPA1"                                       , "X6_DSCENG1"                                        , "X6_DESC2"                                          , "X6_DSCSPA2"                                        , "X6_DSCENG2"                                        , "X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" , "X6_PYME"
Aadd(aSX6,{ "  "       ,"MV_AVG0180" , "L"      , "Habilita (T) a liquidação de câmbio pós embarque  ", "Habilita (T) a liquidação de câmbio pós embarque  ", "Habilita (T) a liquidação de câmbio pós embarque  ", "para adiantamentos, conforme a circular nº 3.436  ","para adiantamentos, conforme a circular nº 3.436  ", "para adiantamentos, conforme a circular nº 3.436  ", "de 06/02/2009 (RMCCI nº 28).                      ", "de 06/02/2009 (RMCCI nº 28).                      ", "de 06/02/2009 (RMCCI nº 28).                      ", "F"          , "F"         , "F"         , "S"        , "N"       })


For nInc:= 1 To Len(aSX6)
   lInclui:= !SX6->(DBSeek(xFilial() + AvKey(aSX6[nInc][2], "X6_VAR")))
   RecLock("SX6", lInclui)
   For nCont:= 1 To SX6->(FCount())
      If nCont > Len(aSX6[nInc])
         Exit
      EndIf
      FieldPut(nCont, aSX6[nInc][nCont])
   Next 
   MsUnlock()

   If lInclui
      cTexto += "Parâmetro incluido com sucesso: " + aSX6[nInc][2]+ chr(13)+ chr(10)
   Else
      cTexto += "Parâmetro atualizado com sucesso: " + aSX6[nInc][2]+ chr(13)+ chr(10)
   EndIf
Next

Return cTexto


/*
Funcao      : UE077605
Parametros  : 
Retorno     : 
Objetivos   : Criação do pergunte SI401A e do parâmetro MV_AVG0181
Autor       : 
Data/Hora   : 
Revisao     :
Obs.        :
*/

Static Function UE077605()
Local cTexto := ""
Local nCont, aSX1:= {}
Local lInclui, nInc, aSX6:= {}

//Pergunte
//         X1_GRUPO, X1_ORDEM, X1_PERGUNT        , X1_PERSPA         , X1_PERENG         , X1_TIPO, X1_TAMANHO                     , X1_DECIMAL, X1_F3, X1_PICTURE                 , X1_GSC)
AAdd(aSX1,{"SI401A", "01"    , "Embarque de:"    , "Embarque de:"    , "Embarque de:"    , "C"    , AvSx3("EEC_PREEMB", AV_TAMANHO),           , "EEC", ""                         , "G"   })
AAdd(aSX1,{"SI401A", "02"    , "Embarque até:"   , "Embarque até:"   , "Embarque até:"   , "C"    , AvSx3("EEC_PREEMB", AV_TAMANHO),           , "EEC", ""                         , "G"   })
AAdd(aSX1,{"SI401A", "03"    , "Período de:"     , "Período de:"     , "Período de:"     , "D"    , 0                              ,           , ""   , ""                         , "G"   })
AAdd(aSX1,{"SI401A", "04"    , "Período até:"    , "Período até:"    , "Período até:"    , "D"    , 0                              ,           , ""   , ""                         , "G"   })
AAdd(aSX1,{"SI401A", "05"    , "Nota Fiscal de:" , "Nota Fiscal de:" , "Nota Fiscal de:" , "C"    , AvSx3("EEM_NRNF", AV_TAMANHO)  , 0         , "EEM", ""                         , "G"   })
AAdd(aSX1,{"SI401A", "06"    , "Nota Fiscal até:", "Nota Fiscal até:", "Nota Fiscal até:", "C"    , AvSx3("EEM_NRNF", AV_TAMANHO)  , 0         , "EEM", ""                         , "G"   })
AAdd(aSX1,{"SI401A", "07"    , "Período de:"     , "Período de:"     , "Período de:"     , "D"    , 0                              , 0         , ""   , ""                         , "G"   })
AAdd(aSX1,{"SI401A", "08"    , "Período até:"    , "Período até:"    , "Período até:"    , "D"    , 0                              , 0         , ""   , ""                         , "G"   })
AAdd(aSX1,{"SI401A", "09"    , "R.E. de:"        , "R.E. de:"        , "R.E. de:"        , "C"    , AvSx3("EE9_RE", AV_TAMANHO)    , 0         , ""   , AvSx3("EE9_RE", AV_PICTURE), "G"   })
AAdd(aSX1,{"SI401A", "10"    , "R.E. até:"       , "R.E. até:"       , "R.E. até:"       , "C"    , AvSx3("EE9_RE", AV_TAMANHO)    , 0         , ""   , AvSx3("EE9_RE", AV_PICTURE), "G"   })
AAdd(aSX1,{"SI401A", "11"    , "Período de:"     , "Período de:"     , "Período de:"     , "D"    , 0                              , 0         , ""   , ""                         , "G"   })
AAdd(aSX1,{"SI401A", "12"    , "Período até:"    , "Período até:"    , "Período até:"    , "D"    , 0                              , 0         , ""   , ""                         , "G"   })

//Parâmetro
//         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" , "X6_DESCRIC"                                        , "X6_DSCSPA"                                         , "X6_DSCENG"                                         , "X6_DESC1"                                          , "X6_DSCSPA1"                                       , "X6_DSCENG1"                                        , "X6_DESC2"                                          , "X6_DSCSPA2"                                        , "X6_DSCENG2"                                        , "X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" , "X6_PYME"
Aadd(aSX6,{ "  "       ,"MV_AVG0181" , "L"      , "Habilita (T) a rotina de retorno de D.D.E.        ", "Habilita (T) a rotina de retorno de D.D.E.        ", "Habilita (T) a rotina de retorno de D.D.E.        ", "via R.E.                                          ","via R.E.                                          ", "via R.E.                                          ", "                                                  ", "                                                  ", "                                                  ", ".F."        , ".F."        , ".F."      , "S"        , "N"       })


//Pergunte
SX1->(DBSetOrder(1))
   
For nCont:= 1 to Len(aSX1)
   
   lInclui:= !SX1->(DBSeek(AvKey(aSx1[nCont][1], "X1_GRUPO") + aSx1[nCont][2]))
   SX1->(RecLock("SX1",lInclui))
 
   SX1->X1_GRUPO:= aSx1[nCont][1]
   SX1->X1_ORDEM:= aSx1[nCont][2]
   SX1->X1_PERGUNT:= aSx1[nCont][3]
   SX1->X1_PERSPA:= aSx1[nCont][4]
   SX1->X1_PERENG:= aSx1[nCont][5]
   SX1->X1_TIPO:= aSx1[nCont][6]
   SX1->X1_TAMANHO:= aSx1[nCont][7]
   SX1->X1_DECIMAL:= aSx1[nCont][8]
   SX1->X1_F3:= aSx1[nCont][9]
   SX1->X1_PICTURE:= aSx1[nCont][10]
   SX1->X1_GSC:= aSx1[nCont][11]

   SX1->(MSUnLock())      
   If lInclui
      cTexto += "Pergunte incluido com sucesso: " + aSX1[nCont][3]+ chr(10)+ chr(13)
   Else
      cTexto += "Pergunte atualizado com sucesso: " + aSX1[nCont][3]+ chr(10)+ chr(13)
   EndIf
Next


//Parâmetro
For nInc:= 1 To Len(aSX6)
   lInclui:= !SX6->(DBSeek(xFilial() + AvKey(aSX6[nInc][2], "X6_VAR")))
   RecLock("SX6", lInclui)
   For nCont:= 1 To SX6->(FCount())
      If nCont > Len(aSX6[nInc])
         Exit
      EndIf
      FieldPut(nCont, aSX6[nInc][nCont])
   Next 
   MsUnlock()

   If lInclui
      cTexto += "Parâmetro incluido com sucesso: " + aSX6[nInc][2]+ chr(13)+ chr(10)
   Else
      cTexto += "Parâmetro atualizado com sucesso: " + aSX6[nInc][2]+ chr(13)+ chr(10)
   EndIf
Next

Return cTexto

/*
Funcao      : UE_NFD ()
Parametros  : 
Retorno     : cTexto
Objetivos   : Função para criação da tabela EXD, seus campos índices.
              Atualização do campo EEM_TIPONF.
              Atualizações para necessárias para os tratamentos de nota fiscal de 
              devolução quando usado o fluxo alternativo de integração do SigaEEC
              com o faturamento (EECFLAGS("INTEMB"))
Autor       : Wilsimar Fabrício da Silva
Data        : Julho/ 2009
Revisao     :
Obs.        :
*/

Static Function UE_NFD()
Local aSX:= {}
Local cTexto := "",;
      cDesc:= "",;
      cReserv:= "",;
      cUsado:= ""
Local nCont,;
      nCont2
Local lInclui

Begin Sequence

   //Criação de índice

   //           "INDICE" ,"ORDEM" ,"CHAVE"                                                                     ,"DESCRICAO"   ,"DESCSPA"     ,"DESCENG"     ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   cDesc:= "Embarque+Sequencia+Item+Pedido+ItemPV"
   Aadd(aSX, {"EXD"    ,"1"     ,"EXD_FILIAL + EXD_PREEMB + EXD_SEQEMB + EXD_ITEM + EXD_PEDFAT + EXD_ITEMPV" ,cDesc         ,cDesc         ,cDesc         ,"S"      ,""   ,""         ,""        })

   cDesc:= "Embarque+Pedido
   Aadd(aSX, {"EXD"    ,"2"     ,"EXD_FILIAL + EXD_PREEMB + EXD_PEDFAT                                     " ,cDesc         ,cDesc         ,cDesc         ,"S"      ,""   ,""         ,""        })

   SIX->(DBSetOrder(1))

   For nCont:= 1 To Len(aSX)
      lInclui:= !SIX->(DBSeek(aSX[nCont][1] + aSX[nCont][2]))      
      
      SIX->(RecLock("SIX", lInclui))
   
      For nCont2:= 1 To SIX->(FCount())
         If nCont2 > Len(aSX[nCont])
            Exit
         EndIf
         SIX->(FieldPut(nCont2, aSX[nCont][nCont2]))
      Next 
      
      SIX->(MsUnlock())

      If lInclui
         cTexto += "Índice incluído com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      Else
         cTexto += "Índice atualizado com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      EndIf
   Next
   
   //Criação da tabela EXD
   aSX:= {}
   
   cDesc:= "Pedidos de vendas adicionais"  
   //         "X2_CHAVE","X2_PATH","X2_ARQUIVO"                 ,"X2_NOME"                  ,"X2_NOMESPA"               ,"X2_NOMEENG"               ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"                                                                  ,"X2_PYME" ,"X2_MODULO"
   Aadd(aSX,{"EXD"     ,"\DATA\" ,"EXD" + SM0->M0_CODIGO + "0" ,cDesc                      ,cDesc                      ,cDesc                      ,""          ,"E"       ,0          ,""       ,"EXD_FILIAL + EXD_PREEMB + EXD_SEQEMB + EXD_ITEM + EXD_PEDFAT + EXD_ITEMPV" ,"N"       , 29         })

   SX2->(DBSetOrder(1))
   
   For nCont:= 1 To Len(aSX)
      lInclui:= !SX2->(DBSeek(AvKey(aSX[nCont][1], "X2_CHAVE")))
      
      SX2->(RecLock("SX2", lInclui))
   
      For nCont2:= 1 To SX2->(FCount())
         If nCont2 > Len(aSX[nCont])
            Exit
         EndIf
         SX2->(FieldPut(nCont2, aSX[nCont][nCont2]))
      Next 
      
      SX2->(MsUnlock())

      If lInclui
         cTexto += "Tabela incluída com sucesso: " + aSX[nCont][1] + chr(13) + chr(10)
      Else
         cTexto += "Tabela atualizada com sucesso: " + aSX[nCont][1] + chr(13) + chr(10)
      EndIf
   Next

   //Criação dos campos da tabela EXD e atualização do campo EEM_TIPONF
   aSX:= {}

   SX3->(DBSetOrder(2))
   
   If EEC->(DBSeek("EEC_FILIAL"))
      cReserv:= SX3->X3_RESERV
      cUsado:= SX3->X3_USADO
   EndIf

   //        "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"          ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO","X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                              ,"X3_CBOXSPA"                                             ,"X3_CBOXENG"                                           ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX,{"EXD"        ,"01"       ,"EXD_FILIAL" ,"C"       ,2            ,0            ,"Filial"       ,"Filial"       ,"Filial do Sistema"   , "Filial"                  ,"Filial"                   ,"Filial"              , ""          ,""          ,cUsado    ,""               ,""      ,0          ,cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EXD"        ,"02"       ,"EXD_PREEMB" ,"C"       ,20           ,0            ,"Prep.Embarq." ,"Prep.Embarq." ,"Ship.Prepar."        , "Preparacao embarque"     ,"Preparacion embarque"     ,"Shipment Preparation", ""          ,""          ,cUsado    ,""               ,""      ,0          ,cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EXD"        ,"03"       ,"EXD_SEQEMB" ,"C"       ,6            ,0            ,"Seq.Embarq."  ,"Sec.Embarq."  ,"Shipment Seq"        , "Ordem de embarque"       ,"Orden del embarque"       ,"Shipment Order"      , ""          ,""          ,cUsado    ,""               ,""      ,0          ,cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EXD"        ,"04"       ,"EXD_ITEM"   ,"C"       ,6            ,0            ,"Item"         ,"item"         ,"Item"                , "Item"                    ,"Item"                     ,"Item"                , ""          ,""          ,cUsado    ,""               ,""      ,0          ,cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EXD"        ,"05"       ,"EXD_PEDFAT" ,"C"       ,6            ,0            ,"Num. Pedido"  ,"Nro Pedido"   ,"Order Number"        , "Numero do Pedido"        ,"Numero del Pedido"        ,"Order Number"        , ""          ,""          ,cUsado    ,""               ,""      ,0          ,cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EXD"        ,"06"       ,"EXD_ITEMPV" ,"C"       ,2            ,0            ,"Item do PV"   ,"Item do PV"   ,"Item do PV"          , "Numero do Item no Pedido","Numero del Item del Pedid","Item Number in Order", ""          ,""          ,cUsado    ,""               ,""      ,0          ,cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })

   AAdd(aSX,{"EEM"        ,           ,"EEM_TIPONF" ,          ,             ,             ,               ,               ,                      ,                           ,                           ,                      ,             ,            ,          ,                 ,        ,           ,           ,           ,             ,            ,            ,            ,            ,            ,            ,"1=Saida;2=Complementar;3=Credito;4=Despesa;5=Devolução","1=Salida;2=Complementar;3=Credito;4=Despesa;5=Devolução","1=Outflow;2=Complement;3=Credit;4=Despesa;5=Devolução",             ,          ,            ,            ,               ,        ,            ,           ,           ,            ,           ,         })
   
   For nCont:= 1 To Len(aSX)
      lInclui:= !SX3->(DBSeek(AvKey(aSX[nCont][3], "X3_CAMPO")))
      
      SX3->(RecLock("SX3", lInclui))
   
      For nCont2:= 1 To SX3->(FCount())
         If nCont2 > Len(aSX[nCont])
            Exit
         EndIf
         //Se é inclusão, preenche todos os campos.
         If lInclui
            SX3->(FieldPut(nCont2, aSX[nCont][nCont2]))
         Else
            //Se é atualização, preeche os campos informados
            If !Empty(aSX[nCont][nCont2])
               SX3->(FieldPut(nCont2, aSX[nCont][nCont2]))
            EndIf
         EndIf
      Next 
      
      SX3->(MsUnlock())

      If lInclui
         cTexto += "Campo incluído com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      Else
         cTexto += "Campo atualizado com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      EndIf
   Next

End Sequence

Return cTexto

/*
Funcao      : UI068407
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx3 - Campos
Autor       : Thiago Rinaldi Pinto	
Data/Hora   : 27/02/2008
Revisao     :
Obs.        :
*/

Static Function UI068407()

Local cTexto := ''

Begin Sequence
   DBSelectArea("SX3")
   SX3->(DBSETORDER(2))

   If SX3->( DBSeek("W7_PESO") )
      RecLock("SX3",.F.)
      SX3->X3_DECIMAL := 6
      SX3->X3_PICTURE := "@E 9,999.999999"
      SX3->( MSUnLock() )
      
      cTexto := "Decimal e Picture do Campo W7_PESO foram atualizados com sucesso"+CHR(13) + CHR(10)
   
      If aScan(aArqUpd,SX3->X3_ARQUIVO) == 0
         aAdd(aArqUpd,SX3->X3_ARQUIVO)
      EndIf
   
   ELSE
      cTexto := "ATENÇÃO: O campo W7_PESO não está cadastrado no sistema"+CHR(13) + CHR(10)
   ENDIF
	
   If SX3->( DBSeek("W5_PESO") )
      RecLock("SX3",.F.)
      SX3->X3_DECIMAL := 6
      SX3->X3_PICTURE := "@E 9,999.999999"
      SX3->( MSUnLock() )
 
      cTexto += "Decimal e Picture do Campo W5_PESO foram atualizados com sucesso"+CHR(13) + CHR(10)
   
      If aScan(aArqUpd,SX3->X3_ARQUIVO) == 0
         aAdd(aArqUpd,SX3->X3_ARQUIVO)
      EndIf
   
   ELSE
      cTexto += "ATENÇÃO: O campo W5_PESO não está cadastrado no sistema"+CHR(13) + CHR(10)
   ENDIF

   If SX3->( DBSeek("WN_PESOL") )
      RecLock("SX3",.F.)
      SX3->X3_DECIMAL := 5
      SX3->X3_PICTURE := "@E 99,999.99999"
      SX3->( MSUnLock() )
 
      cTexto += "Decimal e Picture do Campo WN_PESOL foram atualizados com sucesso"+CHR(13) + CHR(10)
   
      If aScan(aArqUpd,SX3->X3_ARQUIVO) == 0
         aAdd(aArqUpd,SX3->X3_ARQUIVO)
      EndIf
   
   ELSE
      cTexto += "ATENÇÃO: O campo WN_PESOL não está cadastrado no sistema"+CHR(13) + CHR(10)
   ENDIF


End Sequence

Return cTexto

/*
Funcao      : UI714937
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx3 - Campos
Autor       : Thiago Rinaldi Pinto	
Data/Hora   : 29/07/2008 - 17:42
Revisao     :
Obs.        :
*/

Static Function UI714937()
Local i
Local aCampos  :=  {"W1_PRECO", "W3_PRECO", "W5_PRECO", "W7_PRECO", "WE_PRECO", "W8_PRECO", "EIS_PRECO",;
                    "EI5_PRECO", "EI2_PRECO", "WN_PRECO", "ED1_PRCUNI", "ED2_PRCUNI"}
                      
Local cTexto := ""               

SX3->(dbSetOrder(2))

For i := 1 To Len(aCampos) 

   If SX3->(dbSeek(IncSpace(aCampos[I], 10, .F.)))
      SX3->(RecLock("SX3",.F.))
      // Alterando apenas as permissões para manipular o tamanho e as decimais.
      //                         uReserv        ,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso 
      SX3->X3_RESERV := Reservado(SX3->X3_RESERV,       ,       ,        ,   .T.,   .T.)
      SX3->(MsUnlock())
      cTexto+= "O campo "+aCampos[I]+" foi atualizado com sucesso!" + ENTER
 
   Else
      cTexto+= "O campo "+aCampos[I]+" não foi atualizado!" + ENTER  
   Endif   
   
Next

Return cTexto                               

/*
Funcao      : UE077797()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Função de processamento da gravação do SX6 - Parâmetros - MV_AVG0183
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 29/07/2009
Revisao     :
Obs.        :
*/
Static Function UE077797()
Local cTexto := "" 
Local lInclui, nInc, nCont, aSX6:= {}

//         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" , "X6_DESCRIC"                                        , "X6_DSCSPA"                                         , "X6_DSCENG"                                         , "X6_DESC1"                                          , "X6_DSCSPA1"                                       , "X6_DSCENG1"                                        , "X6_DESC2"                                          , "X6_DSCSPA2"                                        , "X6_DSCENG2"                                        , "X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" , "X6_PYME"
Aadd(aSX6,{ "  "       ,"MV_AVG0183" , "L"      , "Habilita (.T.) o calculo alternativo do seguro     ", "Habilita (.T.) o calculo alternativo do seguro   ", "Habilita (.T.) o calculo alternativo do seguro    ", "previsto. Quando ativado, realizara o calculo     ","previsto. Quando ativado, realizara o calculo     ", "previsto. Quando ativado, realizara o calculo     ", "direto (% do seguro X (total FOB + frete)).       ", "direto (% do seguro x (total FOB + frete)).       ", "direto (% do seguro x (total FOB + frete)).       ", ".F."        , ".F."        , ".F."      , "S"        , "N"       })

For nInc:= 1 To Len(aSX6)
   lInclui:= !SX6->(DBSeek(xFilial() + AvKey(aSX6[nInc][2], "X6_VAR")))

   RecLock("SX6", lInclui)
   For nCont:= 1 To SX6->(FCount())
      If nCont > Len(aSX6[nInc])
         Exit
      EndIf
      FieldPut(nCont, aSX6[nInc][nCont])
   Next 
   MsUnlock()

   If lInclui
      cTexto += "Parâmetro incluido com sucesso: " + aSX6[nInc][2]+ chr(13)+ chr(10)
   Else
      cTexto += "Parâmetro atualizado com sucesso: " + aSX6[nInc][2]+ chr(13)+ chr(10)
   EndIf
Next


Return cTexto

/*
Funcao      : UE078700()
Parametros  : 
Retorno     : cLog: Log com as atualizações realizadas
Objetivos   : Atualização da tabela EEA com o registro do novo documento "Memorando de Exportação modelo 2"
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 07/10/2009
Revisao     :
Obs.        :
*/

Static Function UE078700()
Local cLog := ""
Local cTexto:= ""

Begin Sequence


   cTexto:= "Modelo desenvolvido com base nos convênios 113/96 e 107/01 do RICMS."

   EEA->(DBSetOrder(1)) //EEA_FILIAL + EEA_COD + EEA_TIPDOC + EEA_IDIOMA
   
   If EEA->(DBSeek(xFilial() + AVKey("A-142", "EEA_COD") + AVKey("2-Documento", "EEA_TIPDOC")))
      
      cLog += "O documento A-142 já existe para esta empresa." + ENTER
   Else
      EEA->(RecLock("EEA", .T.))
      EEA->EEA_COD   := "A-142"
      EEA->EEA_FASE  := "3" //Embarque
      EEA->EEA_TIPDOC:= "2-Documento"
      EEA->EEA_TITULO:= "MEMORANDO DE EXPORTAÇÃO MODELO 2"
      EEA->EEA_CLADOC:= "6-Outros"
      EEA->EEA_IDIOMA:= "PORT. -PORTUGUES"
      EEA->EEA_ARQUIV:= "MEMEXP2.RPT"
      EEA->EEA_RDMAKE:= 'EXECBLOCK("EECPEM77", .F., .F.)'
      EEA->EEA_CNTLIM:= "2" //NÃO
      EEA->EEA_ATIVO := "1" //SIM
      EEA->EEA_DOCAUT:= "2" //NÃO
      EEA->EEA_IMPINV:= "2" //NÃO
      MSMM(EEA->EEA_CODMEM,,, cTexto, INCMEMO,,,"EEA", "EEA_CODMEM")
      EEA->(MsUnlock())

      cLog += "Documento A-142 incluído para esta empresa." + ENTER
   EndIf

End Sequence

Return cLog

/*
Funcao      : UE079523()
Parametros  : 
Retorno     : cLog: Log com as atualizações realizadas
Objetivos   : Atualização da tabela EEA com o registro dos novos certificados de origem.
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 14/10/2009
Revisao     :
Obs.        :
*/

Static Function UE079523()
Local cLog := ""
Local cTexto:= ""

Begin Sequence

   
   cTexto:= "Certificado de Origem Brasil/ México ACE53 V5.0"

   EEA->(DBSetOrder(1)) //EEA_FILIAL + EEA_COD + EEA_TIPDOC + EEA_IDIOMA
   
   If EEA->(DBSeek(xFilial() + AVKey("A-143", "EEA_COD") + AVKey("2-Documento", "EEA_TIPDOC")))
      
      cLog += "O documento A-143 já existe para esta empresa." + ENTER
   Else
      EEA->(RecLock("EEA", .T.))
      EEA->EEA_COD   := "A-143"
      EEA->EEA_FASE  := "3" //Embarque
      EEA->EEA_TIPDOC:= "2-Documento"
      EEA->EEA_TITULO:= "C.O. Brasil/ Mexico (FIEP - COM LAYOUT)"
      EEA->EEA_CLADOC:= "4-Certificado de Origem"
      EEA->EEA_IDIOMA:= "INGLES-INGLES"
      EEA->EEA_ARQUIV:= "PEM80.RPT"
      EEA->EEA_RDMAKE:= 'EXECBLOCK("EECPEM80", .F., .F.)'
      MSMM(EEA->EEA_CODMEM,,, cTexto, INCMEMO,,,"EEA", "EEA_CODMEM")
      EEA->(MsUnlock())

      cLog += "Documento A-143 incluído para esta empresa." + ENTER
   EndIf                                                  
      
   *-------------------------------------------------------------------------*
     /* DFS - Alteração do conteúdo do campo EEA_ATIVO para 2 = Bloqueado */  
   *-------------------------------------------------------------------------*
    
      
   If EEA->(DBSeek(xFilial() + AVKey("A-110", "EEA_COD"))) //C.O. CHILE (FIEP) (COM LAYOUT)           
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_ATIVO := "2"   
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-110" + ENTER                                       
   Endif   
      
   If EEA->(DBSeek(xFilial() + AVKey("A-111", "EEA_COD"))) //C.O. BOLIVIA (FIEP) (COM LAYOUT)     
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_ATIVO := "2"   
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-111" + ENTER                                   
   Endif   
   
   If EEA->(DBSeek(xFilial() + AVKey("A-112", "EEA_COD"))) //C.O. ALADI (FIEP) (COM LAYOUT)
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_ATIVO := "2"   
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-112" + ENTER                                    
   Endif                                         
      
   If EEA->(DBSeek(xFilial() + AVKey("A-116", "EEA_COD"))) //C.O. MERCOSUL (FIEP) (COM LAYOUT)
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_ATIVO := "2"   
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-116" + ENTER   
   Endif     
   
   *------------------------------------------------------------------------*
      /* DFS - Alteração do conteúdo dos campos EEA_CLADOC e EEA_IDIOMA */
   *------------------------------------------------------------------------*
   
   If EEA->(DBSeek(xFilial() + AVKey("A-130", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"
      EEA->EEA_IDIOMA := "INGLES-INGLES"                                    
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-130" + ENTER   
   Endif     
   
   If EEA->(DBSeek(xFilial() + AVKey("A-131", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"
      EEA->EEA_IDIOMA := "INGLES-INGLES"                                    
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-131" + ENTER   
   Endif     

   If EEA->(DBSeek(xFilial() + AVKey("A-132", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"
      EEA->EEA_IDIOMA := "INGLES-INGLES"                                    
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-132" + ENTER   
   Endif
   
   If EEA->(DBSeek(xFilial() + AVKey("A-133", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"
      EEA->EEA_IDIOMA := "INGLES-INGLES"                                    
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-133" + ENTER   
   Endif
      
   If EEA->(DBSeek(xFilial() + AVKey("A-134", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"   
      EEA->EEA_IDIOMA := "INGLES-INGLES"            
      EEA->EEA_TITULO := "C.O MERCOSUL COM. ANDINA - FIEP (COM LAYOUT)"                     
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-134" + ENTER   
   Endif                                     
   
   If EEA->(DBSeek(xFilial() + AVKey("A-135", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"
      EEA->EEA_IDIOMA := "INGLES-INGLES"                                    
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-135" + ENTER   
   Endif                                               
   
   If EEA->(DBSeek(xFilial() + AVKey("A-136", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"
      EEA->EEA_IDIOMA := "INGLES-INGLES"                                    
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-136" + ENTER   
   Endif            
   
End Sequence

Return cLog


/*
Funcao      : UE080265()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Criação de campos e índice na tabela EYY, de modo a adaptar a rotina de notas
              fiscais de remessa com fim específico de exportação ao convênio ICMS 84/2009.
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 28/01/2010
Revisao     :
Obs.        :
*/
Static Function UE080265()
Local aSX    := {}
Local cTexto := "",;
      cDesc  := "",;
      cReserv:= "",;
      cUsado := "" //usado
Local nCont,;
      nCont2
Local lInclui


//Criação de campos
cTexto += "Criação de campos para a tabela EYY:" + chr(13) + chr(10)

Begin Sequence

   SX3->(DBSetOrder(2))

   SX3->(DBSeek("EYY_PREEMB"))
   cUsado := SX3->X3_USADO
   cReserv:= SX3->X3_RESERV

   //        "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"          ,"X3_DESCSPA"         ,"X3_DESCENG"         ,X3_PICTURE" ,"X3_VALID"                   ,"X3_USADO","X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX,{"EYY"        ,"11"       ,"EYY_PEDIDO" ,"C"       ,20           ,0            ,"Pedido Exp." ,"Pedido Exp." ,"Pedido Exp." , "Pedido Exportação"  , "Pedido Exportação" , "Pedido Exportação" , ""         ,"AE110ValNfRem('EYY_PEDIDO')",cUsado    ,""               ,""      ,1          ,cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EYY"        ,"12"       ,"EYY_SEQUEN" ,"C"       ,6            ,0            ,"Seq. Pedido" ,"Seq. Pedido" ,"Seq. Pedido" , "Sequencia do pedido","Sequencia do pedido","Sequencia do pedido", ""         ,"AE110ValNfRem('EYY_SEQUEN')",cUsado    ,""               ,""      ,1          ,cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EYY"        ,"13"       ,"EYY_FASE"   ,"C"       ,1            ,0            ,"Fase"        ,"Fase"        ,"Fase"        , "Fase que gerou."    ,"Fase que gerou."    ,"Fase que gerou."    , "@!"       ,""                           ,cUsado    ,""               ,""      ,1          ,cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
   
   For nCont:= 1 To Len(aSX)
      lInclui:= !SX3->(DBSeek(AvKey(aSX[nCont][3], "X3_CAMPO")))
      
      SX3->(RecLock("SX3", lInclui))
   
      For nCont2:= 1 To SX3->(FCount())
         If nCont2 > Len(aSX[nCont])
            Exit
         EndIf
         //Se é inclusão, preenche todos os campos.
         If lInclui
            SX3->(FieldPut(nCont2, aSX[nCont][nCont2]))
         Else
            //Se é atualização, preeche os campos informados
            If !Empty(aSX[nCont][nCont2])
               SX3->(FieldPut(nCont2, aSX[nCont][nCont2]))
            EndIf
         EndIf         
      Next 

      SX3->(MsUnlock())

      If lInclui
         cTexto += "Campo incluído com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      Else
         cTexto += "Campo atualizado com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      EndIf
   Next

End Sequence


//Criação de índices
cTexto += "Criação de Índice para a tabela EYY:" + chr(13) + chr(10)
aSX:= {}
Begin Sequence

   //          "INDICE","ORDEM" ,"CHAVE"                                            ,"DESCRICAO"   ,"DESCSPA"     ,"DESCENG"     ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   cDesc:= "Pedido"
   AAdd(aSX, {"EYY"    ,"2"     ,"EYY_FILIAL + EYY_PEDIDO"                          ,cDesc         ,cDesc         ,cDesc         ,"S"      ,""   ,""         ,"S"       })


   SIX->(DBSetOrder(1))

   For nCont:= 1 To Len(aSX)
      lInclui:= !SIX->(DBSeek(aSX[nCont][1] + aSX[nCont][2]))

      SIX->(RecLock("SIX", lInclui))

      For nCont2:= 1 To SIX->(FCount())
         If nCont2 > Len(aSX[nCont])
            Exit
         EndIf
         SIX->(FieldPut(nCont2, aSX[nCont][nCont2]))
      Next

      SIX->(MsUnlock())

      If lInclui
         cTexto += "Índice incluído com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      Else
         cTexto += "Índice atualizado com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      EndIf
   Next

End Sequence

Return cTexto



/*
Funcao      : UE_CERT_ORI()
Parametros  : 
Retorno     : cLog: Log com as atualizações realizadas
Objetivos   : Atualização da tabela EEA com o registro dos novos certificados de origem.
Autor       : Fabricio Romera
Data/Hora   : 01/02/2010
Revisao     :
Obs.        :
*/
Static Function UE_CERT_ORI(nFilial)
Local cLog := ""
Local cTexto:= ""

Begin Sequence

   //ACE58 - Peru
   cTexto:= "Certificado de Origem Brasil/ Peru ACE58 V5.0"

   EEA->(DBSetOrder(1)) //EEA_FILIAL + EEA_COD + EEA_TIPDOC + EEA_IDIOMA
   
   If EEA->(DBSeek(xFilial() + AVKey("A-144", "EEA_COD") + AVKey("2-Documento", "EEA_TIPDOC")))
      
      cLog += "O documento A-144 já existe para esta empresa." + ENTER
   Else
      EEA->(RecLock("EEA", .T.))
      EEA->EEA_COD   := "A-144"
      EEA->EEA_FASE  := "3" //Embarque
      EEA->EEA_TIPDOC:= "2-Documento"
      EEA->EEA_TITULO:= "C.O. Brasil/ Peru (FIEP - COM LAYOUT)"
      EEA->EEA_CLADOC:= "4-Certificado de Origem"
      EEA->EEA_IDIOMA:= "INGLES-INGLES"
      EEA->EEA_ARQUIV:= "PEM81.RPT"
      EEA->EEA_RDMAKE:= 'EXECBLOCK("EECPEM81", .F., .F.)'
      MSMM(EEA->EEA_CODMEM,,, cTexto, INCMEMO,,,"EEA", "EEA_CODMEM")
      EEA->(MsUnlock())

      cLog += "Documento A-144 incluído para esta empresa." + ENTER
   EndIf                                                  
                        
   //ACE62 - Cuba
   cTexto:= "Certificado de Origem Brasil/ Cuba ACE62 V5.0"

   EEA->(DBSetOrder(1)) //EEA_FILIAL + EEA_COD + EEA_TIPDOC + EEA_IDIOMA
   
   If EEA->(DBSeek(xFilial() + AVKey("A-145", "EEA_COD") + AVKey("2-Documento", "EEA_TIPDOC")))
      
      cLog += "O documento A-145 já existe para esta empresa." + ENTER
   Else
      EEA->(RecLock("EEA", .T.))
      EEA->EEA_COD   := "A-145"
      EEA->EEA_FASE  := "3" //Embarque
      EEA->EEA_TIPDOC:= "2-Documento"
      EEA->EEA_TITULO:= "C.O. Brasil/ Cuba (FIEP - COM LAYOUT)"
      EEA->EEA_CLADOC:= "4-Certificado de Origem"
      EEA->EEA_IDIOMA:= "INGLES-INGLES"
      EEA->EEA_ARQUIV:= "PEM82.RPT"
      EEA->EEA_RDMAKE:= 'EXECBLOCK("EECPEM82", .F., .F.)'
      MSMM(EEA->EEA_CODMEM,,, cTexto, INCMEMO,,,"EEA", "EEA_CODMEM")
      EEA->(MsUnlock())

      cLog += "Documento A-145 incluído para esta empresa." + ENTER
   EndIf

End Sequence

Return cLog


*------------------------*
Static function UI080674()  
*------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local cUsado1        := ''
Local cReserv1       := ''
Local nI

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   dbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EIJ->EIJ_REDPIS"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   If SX3->(MsSeek("EIB->EIB_PERPIS"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv1 := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado1  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   
   
   //Criacao de novo campo na tabela EIJ
   Aadd(aSX3,{"EIJ",;	                //Arquivo
              "K8",;			    	//Ordem
			  "EIJ_ARDPIS",;			//Campo
			  "C",;			            //Tipo
		      1,;			            //Tamanho
			  0,;					    //Decimal
			  "Al.Red.PIS?",;           //Titulo
			  "Al.Red.PIS?",;	        //Titulo SPA
			  "Al.Red.PIS?",;		    //Titulo ENG
			  "Usa Alíquota Red. PIS?",; //Descricao
			  "Usa Alíquota Red. PIS?",; //Descricao SPA
			  "Usa Alíquota Red. PIS?",; //Descricao ENG
			  "@!",;                  	//Picture
			  "",;	                    //VALID
			  cUsado,;					//USADO
			  "",;				        //RELACAO
			  "",;						//F3
			  1,;						//NIVEL
			  cReserv,;				    //RESERV
			  "",;						//CHECK
			  "",;						//TRIGGER
			  "S",;						//PROPRI
			  "N",;						//BROWSE
			  "A",;						//VISUAL
			  "R",;						//CONTEXT
			  "",;						//OBRIGAT
			  "",;						//VLDUSER
			  "1=Sim;2=Nao",;			//CBOX
			  "",;		                //CBOX SPA
			  "",;		             	//CBOX ENG
			  "",;						//PICTVAR
			  "",;						//WHEN
			  "",;						//INIBRW
			  "",;						//SXG
			  "7",;					    //FOLDER
			  ""})						//PYME
              
       
   Aadd(aSX3,{"EIJ",;	                //Arquivo
              "K9",;			    	//Ordem
			  "EIJ_ARDCOF",;			//Campo
			  "C",;			            //Tipo
		      1,;			            //Tamanho
			  0,;					    //Decimal
			  "Al.Red.COF?",;           //Titulo
			  "Al.Red.COF?",;	        //Titulo SPA
			  "Al.Red.COF?",;		    //Titulo ENG
			  "Usa Alíquota Red. COF?",; //Descricao
			  "Usa Alíquota Red. COF?",; //Descricao SPA
			  "Usa Alíquota Red. COF?",; //Descricao ENG
			  "@!",;                  	//Picture
			  "",;	                    //VALID
			  cUsado,;					//USADO
			  "",;				        //RELACAO
			  "",;						//F3
			  1,;						//NIVEL
			  cReserv,;				    //RESERV
			  "",;						//CHECK
			  "",;						//TRIGGER
			  "S",;						//PROPRI
			  "N",;						//BROWSE
			  "A",;						//VISUAL
			  "R",;						//CONTEXT
			  "",;						//OBRIGAT
			  "",;						//VLDUSER
			  "1=Sim;2=Nao",;			//CBOX
			  "",;		                //CBOX SPA
			  "",;		             	//CBOX ENG
			  "",;						//PICTVAR
			  "",;						//WHEN
			  "",;						//INIBRW
			  "",;						//SXG
			  "7",;				        //FOLDER
			  ""})						//PYME
   
   
   Aadd(aSX3,{"EIB",;	                //Arquivo
              "58",;			    	//Ordem
			  "EIB_REDPIS",;			//Campo
			  "N",;			            //Tipo
		      6,;			            //Tamanho
			  2,;					    //Decimal
			  "% Red do PIS",;           //Titulo
			  "% Red do PIS",;	        //Titulo SPA
			  "% Red do PIS",;		    //Titulo ENG
			  "% Reduçao do PIS",;     //Descricao
			  "% Reduçao do PIS",;     //Descricao SPA
			  "% Reduçao do PIS",;     //Descricao ENG
			  "@E 999.99",;             //Picture
			  "",;	                    //VALID
			  cUsado,;					//USADO
			  "",;				        //RELACAO
			  "",;						//F3
			  1,;						//NIVEL
			  cReserv,;				    //RESERV
			  "",;						//CHECK
			  "",;						//TRIGGER
			  "S",;						//PROPRI
			  "N",;						//BROWSE
			  "A",;						//VISUAL
			  "R",;						//CONTEXT
			  "",;						//OBRIGAT
			  "",;						//VLDUSER
			  "",;			            //CBOX
			  "",;		                //CBOX SPA
			  "",;		             	//CBOX ENG
			  "",;						//PICTVAR
			  "",;						//WHEN
			  "",;						//INIBRW
			  "",;						//SXG
			  "",;				        //FOLDER
			  ""})						//PYME
   
   
   Aadd(aSX3,{"EIB",;	                //Arquivo
              "59",;			    	//Ordem
			  "EIB_REDCOF",;			//Campo
			  "N",;			            //Tipo
		      6,;			            //Tamanho
			  2,;					    //Decimal
			  "% Red do COF",;           //Titulo
			  "% Red do COF",;	        //Titulo SPA
			  "% Red do COF",;		    //Titulo ENG
			  "% Reduçao do COF",;     //Descricao
			  "% Reduçao do COF",;     //Descricao SPA
			  "% Reduçao do COF",;     //Descricao ENG
			  "@E 999.99",;             //Picture
			  "",;	                    //VALID
			  cUsado,;					//USADO
			  "",;				        //RELACAO
			  "",;						//F3
			  1,;						//NIVEL
			  cReserv,;				    //RESERV
			  "",;						//CHECK
			  "",;						//TRIGGER
			  "S",;						//PROPRI
			  "N",;						//BROWSE
			  "A",;						//VISUAL
			  "R",;						//CONTEXT
			  "",;						//OBRIGAT
			  "",;						//VLDUSER
			  "",;			            //CBOX
			  "",;		                //CBOX SPA
			  "",;		             	//CBOX ENG
			  "",;						//PICTVAR
			  "",;						//WHEN
			  "",;						//INIBRW
			  "",;						//SXG
			  "",;				        //FOLDER
			  ""})						//PYME
   
   
   
   
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !dbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  Endif
	   EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
      cTexto += 'Campos EIJ_ARDPIS/ EIJ_ARDCOF/ EIB_REDPIS/ EIB_REDCOF inclusos com sucesso'+CHR(13)+CHR(10)
   EndIf
End Sequence   

Return cTexto

/*------------------------------------------------------------------------------------------------------------------------------------------------*/
/*                                                                  Fim Do Update                                                                 */
/*------------------------------------------------------------------------------------------------------------------------------------------------*/
