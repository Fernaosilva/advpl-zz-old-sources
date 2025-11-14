#INCLUDE "Protheus.ch"

//------------------------------------------------------------------------------
/*/{Protheus.doc} UPDTMK63
Atualização do Dicionario de Dados

@sample 	UPDTMK63() 
	
@author	Luiz Gabriel
@since		05/04/2013       
@version	P11   
/*/        
//------------------------------------------------------------------------------

User Function UPDTMK63()

cArqEmp := "SigaMAT.Emp"

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Deleted On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização!", "Atenção")

If lHistorico
	
	DEFINE MSDIALOG oMainWnd TITLE "Atualização do Dicionário" From 000,0 TO 100,300 PIXEL
	
	ACTIVATE MSDIALOG oMainWnd ON INIT If(lHistorico,(Processa( {|lEnd| DoProc(@lEnd)},"Processando","Aguarde! Preparação dos arquivos...",.F.),oMainWnd:End() , "Atualização Efetuada"),oMainWnd:End()) //"Processando"###"Aguarde, processando preparação dos arquivos"###"Atualização efetuada!"
	
EndIf
	
Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} DoProc
Função de Processamento da gravação dos arquivos

@sample 	DoProc() 

@return	ExpL	Verdadeiro
	
@author	Luiz Gabriel
@since		05/04/2013       
@version	P11   
/*/         
//------------------------------------------------------------------------------

Static Function DoProc(lEnd)

Local cTexto    	:= '' 			//Exibira o log ao final do processo
Local cFile     	:= "" 			//Nome do arquivo, caso o usuario deseje salvar o log das operacoes
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0    		//Contador para laco
Local nX        	:= 0	     	//Contador para laco
Local aRecnoSM0 	:= {}				     
Local lOpen     	:= .F. 		//Retorna se conseguiu acesso exclusivo a base de dados
Local nModulo		:= 13 			//SIGATMK

//------------------------------------------------------------------------------------------
// Inicia o processamento.
//------------------------------------------------------------------------------------------
ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			aAdd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)

			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(3)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			IncProc("Criando o(s) parametro(s)...") 
			cTexto += AtuSx6( SM0->M0_CODIGO )
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			lEnd := lOpen
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return(.T.)

//------------------------------------------------------------------------------
/*/{Protheus.doc} AtuSx6
Função para a inclusão dos parametros:
MV_TMKSVE
MV_TMKTIME
MV_TMKAGST
MV_TKLOGEN

@sample 	AtuSX6( cCodFilial) 

@param		ExpC1	Codigo da Filial.
	
@return	ExpC	Texto de Encerramento

@author	Luiz Gabriel
@since		05/04/2013       
@version	P11   
/*/         
//------------------------------------------------------------------------------

Static Function AtuSX6( cCodFilial)
Local cTexto    := ''						//String para msg ao fim do processo
Local aArea   	:= GetArea()
Local aSx6      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SX6
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco

//-------------------------------------------------------------------------------------------------------
//Define estrutura do array
//-------------------------------------------------------------------------------------------------------
aEstrut:= { "X6_Filial","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1",;
			"X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2", "X6_CONTEUD","X6_CONTSPA", "X6_CONTENG",;
			"X6_PROPRI", "X6_PYME"}

//---------------------------------------------------------------------------------------
//Define os dados do parametro
//---------------------------------------------------------------------------------------
aAdd( aSx6,{Space(FWSizeFilial()),;									//Filial
			"MV_TMKWSVE",;													//Var
			"C",;                 										//Tipo
			"Indica qual a versao do webservice de comandos CTI",;	//Dsc
			"",; 															//DscSpa
			"",; 															//DscEng
			"Valor=1 indica versao antiga e Valor=2 indica vers",;	//Desc1
			"",;															//DscSpa1
			"",;															//DscEng1
			"ao nova. Default: 1 								",; 	//Desc2
			"",;															//DscSpa2
			"",;															//DscEng2
			"1",;															//Conteud
			"1",;															//ContSpa
			"1",;															//ContEng
			"S",;															//Propri		
			"N"})															//Pyme

aAdd( aSx6,{Space(FWSizeFilial()),;									//Filial
			"MV_TMKTIME",;												//Var
			"N",;                 										//Tipo
			"Indica o tempo a ser configurado para o Timer de  ",;	//Dsc
			"",; 															//DscSpa
			"",; 															//DscEng
			"verficacao de Status do Operador. Valor Default  ",;	//Desc1
			"",;															//DscSpa1
			"",;															//DscEng1
			"100000                                            ",; 	//Desc2
			"",;															//DscSpa2
			"",;															//DscEng2
			"100000",;														//Conteud
			"100000",;														//ContSpa
			"100000",;														//ContEng
			"S",;															//Propri		
			"N"})															//Pyme

aAdd( aSx6,{Space(FWSizeFilial()),;									//Filial
			"MV_TKTGRAF",;												//Var
			"N",;                 										//Tipo
			"Indica o tempo a ser configurado para o Timer de  ",;	//Dsc
			"",; 															//DscSpa
			"",; 															//DscEng
			"verficacao do Grafico. Valor Default  ",;	//Desc1
			"",;															//DscSpa1
			"",;															//DscEng1
			"120000                                            ",; 	//Desc2
			"",;															//DscSpa2
			"",;															//DscEng2
			"120000",;														//Conteud
			"120000",;														//ContSpa
			"120000",;														//ContEng
			"S",;															//Propri		
			"N"})															//Pyme			

aAdd( aSx6,{Space(FWSizeFilial()),;									//Filial
			"MV_TMKAGST",;												//Var
			"L",;                 										//Tipo
			"Parametro para indicar que a funcao a ser         ",;	//Dsc
			"",; 															//DscSpa
			"",; 															//DscEng
			"utilizada na verficacao dos agentes sera a        ",;	//Desc1
			"",;															//DscSpa1
			"",;															//DscEng1
			"funcao AgentState. Default: .F.                   ",; 	//Desc2
			"",;															//DscSpa2
			"",;															//DscEng2
			".F.",;														//Conteud
			".F.",;														//ContSpa
			".F.",;														//ContEng
			"S",;															//Propri		
			"N"})															//Pyme

aAdd( aSx6,{Space(FWSizeFilial()),;									//Filial
			"MV_TKLOGEV",;												//Var
			"L",;                 										//Tipo
			"Parametro para indicar se vai utilizar o Log para ",;	//Dsc
			"",; 															//DscSpa
			"",; 															//DscEng
			"eventos no Ramal. Default: .T.                    ",;	//Desc1
			"",;															//DscSpa1
			"",;															//DscEng1
			"",; 															//Desc2
			"",;															//DscSpa2
			"",;															//DscEng2
			".T.",;														//Conteud
			".T.",;														//ContSpa
			".T.",;														//ContEng
			"S",;															//Propri		
			"N"})															//Pyme
			
aAdd( aSx6,{Space(FWSizeFilial()),;									//Filial
			"MV_TKATROT",;												//Var
			"L",;                 										//Tipo
			"Parametro para indicar se vai ativar o campo de ",;	//Dsc
			"",; 															//DscSpa
			"",; 															//DscEng
			"rota no telefone. Valor Default é .F.            ",;	//Desc1
			"",;															//DscSpa1
			"",;															//DscEng1
			"",; 															//Desc2
			"",;															//DscSpa2
			"",;															//DscEng2
			".F.",;														//Conteud
			".F.",;														//ContSpa
			".F.",;														//ContEng
			"S",;															//Propri		
			"N"})															//Pyme

ProcRegua(Len(aSx6))

dbSelectArea("SX6")
dbSetOrder(1)

For i := 1 To Len(aSx6)
    cTexto += IIf( aSx6[i,1] + aSx6[i,2] $ cTexto, "", aSx6[i,1] + aSx6[i,2] )
    dbSetOrder(1)
    lInclui := !DbSeek(aSx6[i, 1] + aSx6[i, 2])
    cTexto += IIf( aSx6[i,1] $ cTexto, "", aSx6[i,1] + "\")
    RecLock("SX6", lInclui)
    For j := 1 to FCount()
        If j <= Len(aSx6[i])
      	    If allTrim(Field(j)) == "X2_ARQUIVO"
   		        aSx6[i,j] := SubStr(aSx6[i,j], 1, 3) + SM0->M0_CODIGO + "0"
        	EndIf
            If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
                Loop
            Else
                FieldPut(j,aSx6[i,j])
            EndIf
        EndIf
    Next
    MsUnlock()
Next i

RestArea(aArea)

Return('SX6 : ' + cTexto  + CHR(13) + CHR(10)) 

//------------------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0Ex
Efetua a abertura do SM0 exclusivo
@sample 	MyOpenSM0Ex() 
	
@author	Sergio Silveira
@since		07/01/2003      
@version	P11   
/*/        
//------------------------------------------------------------------------------

Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 	
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen )
