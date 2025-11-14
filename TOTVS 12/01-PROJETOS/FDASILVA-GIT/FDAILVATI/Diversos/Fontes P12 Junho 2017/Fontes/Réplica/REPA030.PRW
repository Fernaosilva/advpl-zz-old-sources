#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"                                                        	
#INCLUDE "REPA030.CH"
#INCLUDE "FILEIO.CH"                                                            


#DEFINE rpALIAS     1
#DEFINE rpBUFFER    2
#DEFINE rpRECCOUNT  3
#DEFINE rpINDEXTMP  4
#DEFINE rpTRANSACAO 5
#DEFINE rpMATRIZ    6
#DEFINE rpARQUIVO   7
#DEFINE rpLOGFILE   8
#DEFINE rpHISFILE   9

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддбддддддбддддддддбддддддддддддддддддддддддддддддддддддддддддддддд©╠╠
╠╠Ё  DATA  Ё BOPS ЁProgram.Ё ALTERACAO                                     Ё╠╠
╠╠цддддддддеддддддеддддддддеддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё20/08/02ЁxxxxxxЁEdilson ЁAlterada a verificacao dos campos criados nas  Ё╠╠
╠╠Ё        Ё      Ё        Ёtabelas a serem exportadas.                    Ё╠╠
╠╠Ё23/08/02ЁxxxxxxЁEdilson Ё Foi implementada a melhoria de performace paraЁ╠╠
╠╠Ё        Ё      Ё        Ёa verificacao da existencia de campos de arqui-Ё╠╠
╠╠Ё        Ё      Ё        Ёvos.                                           Ё╠╠
╠╠Ё27/08/02ЁxxxxxxЁEdilson Ё Foi implementada a verificacao do campo       Ё╠╠
╠╠Ё        Ё      Ё        ЁOZ1_OK, permitindo que seja verificado quais   Ё╠╠
╠╠Ё        Ё      Ё        Ёarquivos serao exportados.                     Ё╠╠
╠╠Ё03/10/02ЁxxxxxxЁEdilson Ё Implmentado o conceito de QUERY para filtro   Ё╠╠
╠╠Ё        Ё      Ё        Ёdos registros alterados na base a ser exportadaЁ╠╠
╠╠Ё29/10/02ЁxxxxxxЁEdilson Ё Na utilizacao do BEGIN TRANSACTION foi Imple- Ё╠╠
╠╠Ё        Ё      Ё        Ёmentado o conceito de gravacao em blocos de    Ё╠╠
╠╠Ё        Ё      Ё        Ё1024 registros evitando assim a sobrecarga do  Ё╠╠
╠╠Ё        Ё      Ё        ЁServer durante o processamento.                Ё╠╠
╠╠Ё08/11/02ЁxxxxxxЁEdilson Ё Implementada a gravacao em blocos dentro do   Ё╠╠
╠╠Ё        Ё      Ё        ЁBEGIN TRANSACTION, permitindo que o sistema    Ё╠╠
╠╠Ё        Ё      Ё        Ёpasse a tratar arquivos gerados imcompletos.   Ё╠╠
╠╠Ё20/12/02ЁxxxxxxЁEdilson Ё Implementada a selecao do arquivo de trabalho Ё╠╠
╠╠Ё        Ё      Ё        Ёpara utilizacao de campos de controle.         Ё╠╠
╠╠Ё26/12/02ЁxxxxxxЁEdilson Ё Correcao na execucao do campo de validacao    Ё╠╠
╠╠Ё        Ё      Ё        Ёdefinido pelo usuario.                         Ё╠╠
╠╠Ё27/12/02ЁxxxxxxЁEdilson Ё Implementado a criacao de arquivos consideran-Ё╠╠
╠╠Ё        Ё      Ё        Ёdo que quando o sistema passa a gerar CR, os   Ё╠╠
╠╠Ё        Ё      Ё        Ёregistros sao gerados para todas as filiais    Ё╠╠
╠╠Ё        Ё      Ё        Ёexceto para o CR que esta gerando os dados.    Ё╠╠
╠╠Ё10/01/03ЁxxxxxxЁEdilson Ё Implementado a leitura de mais de um arquivo  Ё╠╠
╠╠Ё        Ё      Ё        Ёrelacionado cadastrado na tabela OZ2.          Ё╠╠
╠╠Ё13/01/03ЁxxxxxxЁEdilson Ё Implementado a leitura de tabelas selecionadasЁ╠╠
╠╠Ё        Ё      Ё        Ёdentro do arquivo OZ1.                         Ё╠╠
╠╠Ё05/02/03ЁxxxxxxЁEdilson Ё Implementado na elaboracao da query a montagemЁ╠╠
╠╠Ё        Ё      Ё        Ёde indice utilizando o campo RECNO evitando queЁ╠╠
╠╠Ё        Ё      Ё        Ёos registro deletados precedam os registros    Ё╠╠
╠╠Ё        Ё      Ё        Ёativos.                                        Ё╠╠
╠╠Ё05/02/03ЁxxxxxxЁEdilson Ё Na leitura do arquivo RollBack implementado   Ё╠╠
╠╠Ё        Ё      Ё        Ёa leitura do arquivo gerado parcialmente pelo  Ё╠╠
╠╠Ё        Ё      Ё        Ёsistema.                                       Ё╠╠
╠╠Ё11/03/03ЁxxxxxxЁEdilson Ё Implementada a funcao para declaracao do vetorЁ╠╠
╠╠Ё        Ё      Ё        ЁaReplica e a gravacao do nome da tabela no     Ё╠╠
╠╠Ё        Ё      Ё        Ёarquivo de log. Correcao da declaracao da      Ё╠╠
╠╠Ё        Ё      Ё        Ёvariavel cArqMat.                              Ё╠╠
╠╠Ё02/04/03Ё063437ЁEdilson Ё Implementada na funcao RA030Open a verificacaoЁ╠╠
╠╠Ё        Ё      Ё        Ёdas tabelas a serem abertas, evitando que seja Ё╠╠
╠╠Ё        Ё      Ё        Ёgerada a nao conformidade durante a chamada da Ё╠╠
╠╠Ё        Ё      Ё        Ёrotina por meio de agendamento.                Ё╠╠
╠╠Ё02/04/03ЁxxxxxxЁEdilson Ё Implementada a chamada da rotina de exportacaoЁ╠╠
╠╠Ё        Ё      Ё        Ёpor meio de Job, onde o usuario pode configurarЁ╠╠
╠╠Ё        Ё      Ё        Ёa hora da execucao da rotina por meio do confi-Ё╠╠
╠╠Ё        Ё      Ё        Ёgurador.                                       Ё╠╠
╠╠Ё02/04/03ЁxxxxxxЁEdilson Ё Implementada a rotina para a geracao de um ar-Ё╠╠
╠╠Ё        Ё      Ё        Ёquivo de erro para exentuais nao conformidades Ё╠╠
╠╠Ё        Ё      Ё        Ёocorridas durante a execucao da rotina.        Ё╠╠
╠╠Ё17/04/03ЁxxxxxxЁEdilson Ё Implementada a abertura das tabelas OZ4 e SID Ё╠╠
╠╠Ё        Ё      Ё        Ёpara geracao de dados via Centro de Resultado. Ё╠╠
╠╠Ё24/06/03ЁxxxxxxЁEdilson Ё Correcao na declaracao da variavel na funcao  Ё╠╠
╠╠Ё        Ё      Ё        ЁA030Marca().                                   Ё╠╠  
╠╠Ё11/10/05Ё      ЁMarcelo ЁCorrecao da rotina A030ExpCa() referente ao usoЁ╠╠  
╠╠Ё        Ё      Ё        Ёde chaves                                      Ё╠╠  
╠╠Ё14/10/05Ё      ЁMarcelo ЁCorrecao da rotina A030ExpCa() sobre a geracao Ё╠╠  
╠╠Ё        Ё      Ё        Ёde cabecalhos duplicados                       Ё╠╠     
╠╠Ё01/11/05Ё      ЁMarcelo ЁInclusao da funcionalidade de reinicializacao  Ё╠╠  
╠╠Ё        Ё      Ё        Ёdo controle de exportacao de arquivos          Ё╠╠  
╠╠Ё06/02/06Ё092422ЁMarcelo ЁInclusao da rotina de geracao do arquivo .ok   Ё╠╠  
╠╠Ё        Ё      Ё        Ёpara compatibilizacao, de acordo com o MV_REPOKЁ╠╠  
╠╠юддддддддаддддддаддддддддаддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁREPA030   Ё Autor Ё Henry Fila            Ё Data Ё 09.06.98 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Exportacao de dados                                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
FUNCTION REPA030( xCodEmp, xCodFilial, cHoraStart, cPrepDepois )

Local aArquivos 
Local cCodEmp   := xCodEmp   
Local cCodFilial:= xCodFilial                                                   

DEFAULT cPrepDepois := "F"       


//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Rotina automatica de exportacao, se os parametros de codigo da empresa e da fi- Ё
//Ё lial estiverem preenchidos, significa que sera rodado a exportacao automatica.  Ё
//Ё Comando do atalho:                                                              Ё
//Ё C:\Protheus507\BIN\AP6RMT.EXE -P="REPA030" -Q -M -A="99" -A="01" -E=REPLICA     Ё
//Ё Onde: -P=nome da funcao, -Q=para nao apresentar tela, -M=para permitir criar    Ё
//Ё       mais de um remote, -A=parametro -E=environment                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    


If VALTYPE( cCodEmp ) != "U"        
	
	If VALTYPE( cCodEmp ) == "A"   
		cCodEmp    := xCodEmp[1]
		cCodFilial := xCodEmp[2] 
   		ConOut( "Codigo da empresa ->" + cCodEmp + " Codigo da filial ->" + cCodFilial + "<-" ) 
	Else	
		cCodFilial := IIF( VALTYPE( cCodFilial ) == "U", "01", cCodFilial ) 
		
		If Len( AllTrim( cCodEmp ) ) <> 2 .Or. Len( AllTrim( cCodFilial ) ) <> 2 
			ConOut( "REPA030 - Tamanho do codigo da empresa ou da filial invalidos !" )
	   		ConOut( "Codigo da empresa ->" + cCodEmp + "<-" ) 
			ConOut( "Codigo da filial  ->" + cCodFilial + "<-" ) 	
		EndIf 	
	EndIf   
	
	If cPrepDepois == "F" .Or. Empty( cHoraStart ) 	
	
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Efetua um "delay" de 10 sec. para impedir que os JOBS de exportacao e importacao disparem exatamente ao Ё
		//Ё mesmo tempo, o que pode provocar problemas de travamento com o SIGAMAT.EMP                              Ё	
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		Sleep( 10000 )      
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Comando para executar automaticamente a abertura de arquivos.Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PREPARE ENVIRONMENT EMPRESA cCodEmp FILIAL cCodFilial MODULO "REP" TABLES "OZ1", "OZ2", "OZ4", "SID"  
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Array com os arquivos a serem exportados / importados.       Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aArquivos := RA030Open( cCodEmp, cCodFilial )
		RPCOpenTables( aArquivos )
	EndIf 
		
	If !EMPTY( cHoraStart )
		WHILE !KillApp()
			If LEFT( Time(), 5 ) == cHoraStart
			
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Efetua o prepare environment apenas na hora de abrir abertura    Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If cPrepDepois == "T" 	
				
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Efetua um "delay" de 10 sec. para impedir que os JOBS de exportacao e importacao disparem exatamente ao Ё
					//Ё mesmo tempo, o que pode provocar problemas de travamento com o SIGAMAT.EMP                              Ё	
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
					Sleep( 10000 )      
				
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Comando para executar automaticamente a abertura de arquivos.Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PREPARE ENVIRONMENT EMPRESA cCodEmp FILIAL cCodFilial MODULO "REP" TABLES "OZ1", "OZ2", "OZ4", "SID"  
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Array com os arquivos a serem exportados / importados.       Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aArquivos := RA030Open( cCodEmp, cCodFilial )
					RPCOpenTables( aArquivos )
				EndIf 

				ConOut( STR0028 )
				MyREPA030( cCodEmp, cCodFilial )
				ConOut( STR0029 )
				
				//зддддддддддддддддддддддддд©
				//Ё Finaliza ambiente       Ё
				//юддддддддддддддддддддддддды
				If cPrepDepois == "T"
					RESET ENVIRONMENT
				EndIf
				
				Sleep(60000)
			EndIf
			Sleep(5000)
		ENDDO
	Else
		MyREPA030( cCodEmp, cCodFilial )
	ENDIF
	
	//зддддддддддддддддддддддддд©
	//Ё Finaliza ambiente       Ё
	//юддддддддддддддддддддддддды
	If cPrepDepois == "F"
		RESET ENVIRONMENT
	EndIF	
Else
	MyREPA030()
Endif
RETURN( Nil )


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁREPA030   Ё Autor Ё Henry Fila            Ё Data Ё 09.06.98 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Exportacao de dados                                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
STATIC FUNCTION MyREPA030( cCodEmp, cCodFilial )
Local cReplExc := "" 
Local aMark    := {}

Private aRotina := {{ OemtoAnsi(STR0001), "AxPesqui"  , 0 , 1},;
                     { OemtoAnsi(STR0002), "A030Envia" , 0 , 2},;
                     { OemtoAnsi(STR0043), "A030LiDlg" , 0 , 3}}

Private lInverte    := .F.
Private cMarca      := GetMark()
Private lArqExcl    := .F.   // Abertura de arq. exclusivos/compartilhados

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Rotina automatica de exportacao.                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private lRep030Auto := IIF( VALTYPE( cCodEmp ) == "U", .F., .T. )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define o cabecalho da tela de atualizacoes                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private cCadastro := OemtoAnsi(STR0003)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se o arquivo de log de transacao existe, se sim na  Ё
//Ё ultima exportacao ocorreu problema e nao foi foi exportado   Ё
//Ё todos os registros necessarios.                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private cArqLog  := "LOGEXP" + SM0->M0_CODFIL + ".TXT"

IF FILE( cArqLog )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Somente retorna os dados se utilizar controle de transacao.  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If SuperGetMV("MV_REPTRAN") == "S"
		Processa({|lEnd| RA030RollB()},,OemtoAnsi(STR0004))
	Else
		ConOut( STR0034 )//"REPA030: O controle de transacao esta desativado."
		ConOut( STR0035 )//"REPA030: Nao foi possivel retornar a transacao."
		If !lRep030Auto
			MsgAlert(OemtoAnsi(STR0005))
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Apaga o arquivo de log de transacao.                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		FERASE( cArqLog )
	EndIf
Endif

cReplExc := RA030VerX6("MV_REP_EXC")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Determina se a replica rodar═ em modo exclusivo ou nao.      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cReplExc == Nil .Or. lRep030Auto
	lArqExcl := .F.
ElseIf cReplExc == "N"
	cMens := OemToAnsi(STR0006) +Chr(13)
	cMens += OemToAnsi(STR0007) +Chr(13)
	cMens += OemToAnsi(STR0008) +Chr(13)
	cMens += OemToAnsi(STR0009) +Chr(13)
	cMens += OemToAnsi(STR0010) +Chr(13)
	
	IF !MsgYesNo(cMens,OemToAnsi(STR0011))
		Return
	Endif
	lArqExcl := .F.
Else
	cMens := OemToAnsi(STR0006) +Chr(13)
	cMens += OemToAnsi(STR0012) +Chr(13)
	cMens += OemToAnsi(STR0013) +Chr(13)
	cMens += OemToAnsi(STR0014) +Chr(13)
	cMens += OemToAnsi(STR0015) +Chr(13)
	
	IF !MsgYesNo(cMens,OemToAnsi(STR0011))
		Return
	Endif
	lArqExcl := .T.
Endif

If lRep030Auto
	A030Marca( lRep030Auto )
	ProcExp()
Else
	If ExistBlock("R030MAK")
		aMark :=	ExecBlock("R030MAK", .F., .F.)
		If ValType( aMark ) <> "A"
			aMark := {}
		EndIf
	EndIf	
	//Ponto de entrada R030PREX - Recebe um array com os arquivos
	//e executa a abertura dos mesmos - Incluso para acelerar
	//o processo de exportacao manual na versao 811
	IF ExistBlock("R030PREX")
		RPCOpenTables( ExecBlock("R030PREX",.F.,.F.,{} ))
	ENDIF

	A030Marca( lRep030Auto )
	MarkBrowse("OZ1","OZ1_OK",,,,cMarca,"RA030MrkAll()",,,,"RA030Mrk()")
	
	DBSelectArea("OZ1")
	OZ1->(DBSetOrder(1))
EndIf

Return .T.

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁA030Envia Ё Autor Ё Henry Fila            Ё Data Ё 08.06.98 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Exportacao de dados                                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A030Envia()
Local cMens := ""

cMens := OemToAnsi(STR0018) + Chr(13)

If MsgYesNo(cMens,OemToAnsi(STR0011))                                         
	Processa({|lEnd| ProcExp()},OemToAnsi(STR0017),OemToAnsi(STR0019),.F.)
EndIf

Return (.T.)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁProcExp   ЁAutor  Ё Henry Fila            Ё Data Ё 15.08.96 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Processamento de Exportacao dos Dados                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
STATIC Function ProcExp()
                  
Local nCount

Local cChaveIndex
Local bBlock
Local nPos
Local nPointer
Local aStruture
Local cCampo
Local cRecno
Local cConteudo
Local uConteudo
Local cCRFilial
Local cMacro
Local nHandle
Local lProcessa
Local lPrimeira
Local cAliasTmp
Local cHeaderArq
Local cHeaderMat
Local cHistory
Local nCountRecno   := 0
Local aReplica      := RA030Cria() // { "", "", 0, {}, 0, { "", 0 }, { "", 0, "" }, { "", 0 } }
Local aCamposTRB    := {}
Local aAlias        := {}
Local aTemp         := {}
Local lHeader       := .F.
Local lCampos       := .T.
Local cMSCampo      := ""
Local cMSExp        := ""
Local cMSResp       := ""
Local cMSIdent := ''
Local lAbreArq      := .T.
Local nPosInicial   := 0
Local nTamanho      := 0
Local cGrava        := ""
Local cArqTRB       := ""
Local cSeqArq       := "01"
Local aArqExp       := {}   // array com os nomes de arq. gerados na exportacao
Local lCreatMatriz  := .T.
Local lCreatArquivo := .T.
Local aCampos       := {}
Local nPosAlias     := 0
Local lGravaArq     := .T.
Local aArqTmp       := {}
Local lProcAlias    := .F.
Local cFilMat       := SuperGetMV("MV_FILMATR")//Filial da matriz
Local cDirExp       := RPMaker(SuperGetMV("MV_DIREXP"))//Diretorio de exportacao
Local l030Exp       := ExistBlock("R030EXP")//Ponto de Entrada R030EXP

// Abertura de arq. exclusivos/compartilhados
Local aArqExcl    := {}   // array com os alias de arquivos exclusivos
Local aDirFiles   := {}   

#IFDEF TOP
	Local cQuery
#ELSE
	Local cArq_TRB
	Local cCondicao
	Local nx
	Local cIndex      := ""
	Local nIndex      := ""
	Local cKey        := ""
	Local aRecNosFl   := {}
	Local nRecNoCrt   := 0
#ENDIF

Private nTotRegArq := 0
Private aArqCad    := {}  // Array de arquivos de cadastros adicionais
Private aArqMat    := {}  // Array de arquivos de cadastros adicionais no arquivo matriz
Private cAlias
Private lOnlyMat	 := .f.
Private lAltFil
Private cAltFil
Private nContReg   := 0

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define o tamanho do bloco de transacoes                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
IF VALTYPE( RA030VerX6("MV_REP_NTR") ) == "U" .Or. RA030VerX6("MV_REP_NTR") < 1
	aReplica[ rpTRANSACAO ] := 1024
ELSE
	aReplica[ rpTRANSACAO ] := RA030VerX6("MV_REP_NTR")
ENDIF


#IFDEF TOP
	If TCSrvType() != "AS/400"
		
		DBSelectArea("OZ1")
		aStruture := OZ1->( DBStruct() )
		
		cQuery := "SELECT "
		FOR nPos := 1 TO LEN( aStruture )
			cQuery += aStruture[ nPos ][1] + ","
		NEXT
		cQuery += " D_E_L_E_T_ " + "DELETADOS"
		cQuery += " FROM " + RetSqlName("OZ1") + " OZ1"
		cQuery += " WHERE OZ1_FILIAL = '" + xFilial("OZ1") + "'"
		cQuery += " AND OZ1_OK = '" + cMarca + "'"
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Montagem da ordem para Informix                                 Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		IF UPPER(TcGetDB()) == "INFORMIX"
			cChaveIndex := ""
			FOR nPos := 1 TO FCount()
				IF ALLTRIM( FieldName( nPos ) ) $ IndexKey()
					cChaveIndex += (STR( nPos, 2) + ",")
				ENDIF
			NEXT
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Descarta a ultima virgula da ordem gerada                       Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cChaveIndex += SubStr(cChaveIndex,1,Len(cChaveIndex)-1)
		ELSE
			cChaveIndex := SqlOrder(OZ1->(IndexKey()))
			cChaveIndex += ",R_E_C_N_O_"
		ENDIF
		cQuery += " ORDER BY " + cChaveIndex
		cQuery := ChangeQuery( cQuery )
		
		DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),"OZ1TRB", .F., .T.)
		
		DBSelectArea("OZ1TRB")
		FOR nPos := 1 TO LEN( aStruture )
			IF aStruture[ nPos ][2] != "C"
				TCSetField( "OZ1TRB", aStruture[ nPos ][1], aStruture[ nPos ][2], aStruture[ nPos ][3], aStruture[ nPos ][4] )
			ENDIF
		NEXT
		
		aReplica[ rpRECCOUNT ] := 1 // OZ1TRB->RECCOUNT
		
	ENDIF
#ELSE
	
	DBSelectArea("SX3")
	SX3->( DBSetOrder(1) )
	SX3->( MsSeek("OZ1") )
	
	WHILE SX3->( !EOF() ) .And. ( SX3->X3_ARQUIVO == "OZ1")
		AADD( aCamposTRB, { SX3->X3_CAMPO, SX3->X3_TIPO, ;
		SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
		
		SX3->( DBSkip() )
		
	ENDDO

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria e Abre o Arquivo de Trabalho.                           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cArq_TRB := CriaTrab( aCamposTRB, .T.)
	DBUseArea( .T.,, cArq_TRB, "OZ1TRB", Nil, .F. )
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria um Indice Temporario p/ o Arquivo de Trabalho.     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DBSelectArea("OZ1TRB")
	cCondicao := 'OZ1_OK == "' + cMarca + '" .And. OZ1_FILIAL == "' + xFilial('OZ1') + '"'
	IndRegua( "OZ1TRB", GetNextAlias(), OZ1->( IndexKey() ),, cCondicao, OemToAnsi(STR0021),If(IsBlind(),.F.,.T.))

	DBSelectArea("OZ1")
	OZ1->( DBGoTop() )
	
	WHILE OZ1->( !EOF() )
		
		IF OZ1->OZ1_OK == cMarca
			RecLock( "OZ1TRB", .T. )
			FOR nPos := 1 TO OZ1->( FCount() )
				cCampo   := OZ1->( FieldName( nPos ) )
				nPointer := OZ1TRB->( FieldPos( cCampo ) )
				OZ1TRB->( FieldPut( nPointer, OZ1->( FieldGet( nPos ) ) ) )
			NEXT
			MSUnLock()
		ENDIF
		
		OZ1->( DBSkip() )
		
	ENDDO
	
	aReplica[ rpRECCOUNT ] := OZ1TRB->( RecCount() )
	
#ENDIF

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o arquivos de Relacionamento.                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCamposTRB := {{ "ARQTEXTO", "C", 10, 0 },;  // Numero do Arquivo Texto correspondente ao C.R.
               { "ALIAS"   , "C",  3, 0 },;  // Alias do Arquivo Relacionado
               { "RECNO"   , "C", 10, 0 },;  // Recno do Registro
               { "VALIDA"  , "C", 50, 0 },;  // Validacao do Registro no Arquivo Relacionado
               { "FILIAL"  , "C",  2, 0 },;  // Codigo da Filial do C.R.
               { "ALTFIL"  , "C",  1, 0 },;  // Indica se o Codigo da Filial deve ser Alterado
               { "IMPORT"  , "C",  1, 0 },;  // Indica se a Importacao deve ser feita pela Chave ou pelo MS_IDENT
               { "NUMCHA"  , "C",  1, 0 },;  // Numero do Indice p/ Importacao
               { "MATRIZ"  , "C",  1, 0 },;  // Indica se envia para matriz ou nao
               { "RESP"    , "C",  1, 0 },;  // Indica se o responsavel pelo registro deve ser alterado ou nao
               { "NOMEARQ" , "C", 12, 0 },;  // Nome do arquivo de exportacao
               { "NICKCHA" , "C", 10, 0 }}    // Nome do Indice Customizado 

DBSelectArea("OZ1TRB")
OZ1TRB->( DBGoTop() )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atraves do parametro MV_REP_EXC, verifica se a abertura de   Ё
//Ё arquivos e' exclusiva ou compartilhada.                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
IF lArqExcl
	
	WHILE xFilial("OZ1") == OZ1TRB->OZ1_FILIAL .And. OZ1TRB->( !Eof() ) .And. lAbreArq
		
		DBSelectArea("SX2")
		SX2->( DBSetOrder(1) )
		SX2->( MsSeek( OZ1TRB->OZ1_ALIAS ) )
		cArquivo := AllTrim(SX2->X2_PATH) + SX2->X2_ARQUIVO
		
		IF MA280FLock( OZ1TRB->OZ1_ALIAS )
			OpenIndx( OZ1TRB->OZ1_ALIAS )
		ELSE
			lAbreArq := .F.
		ENDIF
		
		DBSelectArea("OZ2")
		OZ2->( MsSeek( xFilial("OZ2") + OZ1TRB->OZ1_ALIAS ) )
		IF Found() .And. lAbreArq
			IF MA280FLock( OZ2->OZ2_CADAST )
				OpenIndx( OZ2->OZ2_CADAST )
			ELSE
				lAbreArq := .F.
			ENDIF
		ENDIF

		(OZ1TRB->OZ1_ALIAS)->(dbCloseArea())//Finaliza area do arquivo
		
		DBSelectArea("OZ1TRB")
		OZ1TRB->( DBSkip() )
		
	ENDDO
	
ENDIF

IF lAbreArq
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁCria o arquivo de Erro.                                            Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aReplica[ rpHISFILE ][1] := "LOGHIS" + SM0->M0_CODFIL + ".TXT"
	IF FILE( aReplica[ rpHISFILE ][1] )
		aReplica[ rpHISFILE ][2] := FOPEN( aReplica[ rpHISFILE ][1], FO_READWRITE + FO_DENYWRITE )
	ELSE
		aReplica[ rpHISFILE ][2] := FCREATE( aReplica[ rpHISFILE ][1], FC_NORMAL )
	ENDIF
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁVerifica se o arquivo para recuperacao de erro foi criado com exito.Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	IF aReplica[ rpHISFILE ][2]	 > 0
		
		DBSelectArea("OZ1TRB")
		OZ1TRB->( DBGoTop() )
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁVerifica se todos os campos foram criados 						  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		IIF( lRep030Auto, Nil, ProcRegua( aReplica[ rpRECCOUNT ] ) )
		
		WHILE OZ1TRB->( ! EOF() ) .And. lCampos
			
			lPrimeira := .T.   // flag de primeira vez de gravacao do arq.de exportacao
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁExibe no console o nome da tabela processada                       Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			ConOut( STR0036 + "(" + OZ1TRB->OZ1_ALIAS + ")" )//"REPA030: Iniciando verificacao de campos na tabela "
			
			IIF( lRep030Auto, Nil, IncProc( OemToAnsi( STR0024 ) + OZ1TRB->OZ1_ALIAS ) )
			
			DBSelectArea("SX3")
			SX3->( DBSetOrder(1) )
			SX3->( MsSeek( OZ1TRB->OZ1_ALIAS ) )
			
			IF AT( "_", SX3->X3_CAMPO ) > 0
				cMSExp  := LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ) -1 ) + "_MSEXP"
				cMSResp := LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ) -1 ) + "_MSRESP"
				cMSIdent := LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ) -1 ) + If( Subs(OZ1TRB->OZ1_ALIAS, 1, 1) == "S","_MSIDENT","_MSIDEN")
			ENDIF
			
			IF (OZ1TRB->OZ1_ALIAS)->(FieldPos( cMSExp )) == 0
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁExibe no console o nome do campo e da tabela onde nЦo foi encontrado o campo para controle Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				ConOut( STR0025 + cMSExp + STR0026 + OZ1TRB->OZ1_ALIAS )
				
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo "" n└o encontrado na tabela ""                            Ё
				//Ё Este deve ser criado conforme instrucoes do manual              Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				WriteLogErr( aReplica, STR0025 + cMSExp + OemToAnsi( STR0026 ) + OZ1TRB->OZ1_ALIAS + CRLF + STR0027 )
				IF !lRep030Auto
					MsgInfo( STR0025 + cMSExp + OemToAnsi( STR0026 ) + OZ1TRB->OZ1_ALIAS + CRLF + OemToAnsi( STR0027 ) )
				EndIf
				lCampos := .F.
			ELSEIF (OZ1TRB->OZ1_ALIAS)->(FieldPos( cMSResp )) == 0
				
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁExibe no console o nome do campo e da tabela onde nЦo foi encontrado o campo para controle Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				ConOut( STR0025 + cMSResp + STR0026 + OZ1TRB->OZ1_ALIAS )
				
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo "" n└o encontrado na tabela ""                            Ё
				//Ё Este deve ser criado conforme instrucoes do manual              Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				WriteLogErr( aReplica, STR0025 + cMSResp + OemToAnsi( STR0026 ) + OZ1TRB->OZ1_ALIAS + CRLF + STR0027 )
				IF !lRep030Auto
					MsgInfo( STR0025 + cMSResp + OemToAnsi( STR0026 ) + OZ1TRB->OZ1_ALIAS + CRLF + OemToAnsi( STR0027 ) )
				EndIf
				lCampos := .F.
			ELSEIF (OZ1TRB->OZ1_ALIAS)->(FieldPos( cMSIdent )) == 0 .AND. OZ1TRB->OZ1_IMPORT == "I"
				
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁExibe no console o nome do campo e da tabela onde nЦo foi encontrado o campo para controle Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				ConOut( STR0025 + cMSIdent + STR0026 + OZ1TRB->OZ1_ALIAS )
				
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo "" n└o encontrado na tabela ""                            Ё
				//Ё Este deve ser criado conforme instrucoes do manual              Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				WriteLogErr( aReplica, STR0025 + cMSIdent + OemToAnsi( STR0026 ) + OZ1TRB->OZ1_ALIAS + CRLF + STR0027 )
				IF !lRep030Auto
					MsgInfo( STR0025 + cMSIdent + OemToAnsi( STR0026 ) + OZ1TRB->OZ1_ALIAS + CRLF + OemToAnsi( STR0027 ) )
				EndIf
				lCampos := .F.
			ENDIF
			
			(OZ1TRB->OZ1_ALIAS)->(dbCloseArea())//Finaliza area do arquivo
			
			DBSelectArea("OZ1TRB")
			OZ1TRB->( DBSkip() )
			
		ENDDO
		
		DBSelectArea("OZ1TRB")
		OZ1TRB->( DBGoTop() )
		
		IF lCampos
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁCria o arquivo de LOG.                                             Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aReplica[ rpLOGFILE ] := "LOGEXP" + SM0->M0_CODFIL + ".TXT"
			IF ( nHdlLog  := FCREATE( aReplica[ rpLOGFILE ], FC_NORMAL ) ) > 0
				
				DBSelectArea("OZ1TRB")
				OZ1TRB->( DBGoTop() )
				
				IIF( lRep030Auto, Nil, ProcRegua( aReplica[ rpRECCOUNT ] ) )
				
				WHILE OZ1TRB->( !Eof() ) .And. lCreatMatriz .And. lCreatArquivo
					
					IIF( lRep030Auto, Nil, IncProc() )
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Cria e Abre o Arquivo de Trabalho.                           Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					cArqTRB := CriaTrab( aCamposTRB, .T.)
					DBUseArea( .T.,, cArqTRB, "TRB_RELAC", Nil, .F. )
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Cria um Indice Temporario p/ o Arquivo de Trabalho.     Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					DBSelectArea("TRB_RELAC")
					cChaveIndex := "ARQTEXTO + ALIAS + RECNO" 
					//Inclui arquivo temporario criado pela indregua no array para limpeza
					//posterior
					aAdd(aArqTmp,{GetNextAlias(),cArqTRB})
					IndRegua( "TRB_RELAC", aArqTmp[len(aArqTmp)][1], cChaveIndex,,, OemToAnsi(STR0021),If(IsBlind(),.F.,.T.))
					
					IF EMPTY( OZ1TRB->OZ1_CONTRO) .And. OZ1TRB->OZ1_ENVMAT == "S"
						bBlock  := {|| cCentro == "ALL" }
					ELSE
						IF !EMPTY( OZ1TRB->OZ1_CONTRO )
							bBlock := {|| cCentro == &( OZ1TRB->OZ1_CONTRO ) }
						ELSE
							bBlock := {|| cCentro == "ALL" }
						ENDIF
						lOnlyMat := .F.
					EndIf
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Pesquisa o SINDEX p/ obter a Chave de Pesquisa.              Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					IF OZ1TRB->OZ1_IMPORT == "C"
						DBSelectArea("SIX")
						SIX->( MsSeek( OZ1TRB->OZ1_ALIAS + OZ1TRB->OZ1_NUMCHA ) )
						IF !EMPTY( OZ1TRB->OZ1_NICKN ) .AND. SIX->NICKNAME != OZ1TRB->OZ1_NICKN
							SIX->( DBGoTop() )
							SIX->( MsSeek( OZ1TRB->OZ1_ALIAS, .T.) )
							WHILE SIX->( !Eof() ) .And. SIX->INDICE == OZ1TRB->OZ1_ALIAS
								IF SIX->NICKNAME == OZ1TRB->OZ1_NICKN
									Exit
								ENDIF
								SIX->( DBSkip() )
							ENDDO
						ENDIF
					ENDIF
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁArmazena no array os cadastros relacionado ao arquivo a ser   Ё
					//Ёexportado                                                     Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aArqCad := {}
					DBSelectarea("OZ2")
					OZ2->( DBSetOrder(1) )
					If OZ2->( MsSeek( xFilial() + OZ1TRB->OZ1_ALIAS ) )
						
						WHILE OZ2->( !Eof() ) .And. OZ2->OZ2_ALIAS == OZ1TRB->OZ1_ALIAS
							IF ASCAN( aArqCad,{ |x| x[1] == OZ2->OZ2_CADAST } ) == 0
								AADD( aArqCad,{ OZ2->OZ2_CADAST, 0, OZ2->OZ2_VALIDA, OZ2->OZ2_CHAVE, SPACE(2), OZ2->OZ2_ALTFIL, OZ2->OZ2_IMPORT, OZ2->OZ2_NUMCHA, OZ1TRB->OZ1_ENVMAT, OZ2->OZ2_ALTRES,"", OZ2->OZ2_NICKN } )
							EndIf
							
							OZ2->( DBSkip() )
						ENDDO
						
					Endif
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддVSIдд©
					//Ё Posiciona o registro no arquivio SX2                   Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					DBSelectArea("SX2")
					SX2->( DBSetOrder(1) )
					SX2->( MsSeek( OZ1TRB->OZ1_ALIAS ) )
					
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддVSIд©
					//Ё Prepara campos de acordo OZ1TRB->OZ1_ALIAS para filtrar  Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					DBSelectArea("SX3")
					SX3->( DBSetOrder(1) )
					SX3->( MsSeek( OZ1TRB->OZ1_ALIAS ) )
					IF AT( "_", SX3->X3_CAMPO ) > 0
						cMSExp := LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO )-1 ) + "_MSEXP"
					ENDIF
					
					IF OZ1TRB->OZ1_ALIAS != "SM2"
						IF AT( "_", SX3->X3_CAMPO ) > 0
							cFil := LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO )-1 ) + "_FILIAL"
						ENDIF
					ELSE
						cFil := ""
					ENDIF
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Filtra os dados que ainda nao foram importados         Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					#IFDEF TOP
						If TCSrvType() != "AS/400"
							
							IF OZ1TRB->OZ1_ALIAS == "SET"
								
								cAliasTmp := OZ1TRB->OZ1_ALIAS
								
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Define a faixa de caracteres ASCII para a criacao de um      Ё
								//Ё alias que nao seja uma palavra reservada do banco.           Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								nPos1 := 64
								nPos2 := 64
								nPos3 := 64
								
								DBSelectArea("SX2")
								SX2->(DBSetOrder(1))
								WHILE SX2->( .NOT. EOF() ) .OR. ( nPos1 <= 90 .AND. nPos2 <= 90 .AND. nPos3 <= 90 )
									WHILE (nPos1++) <= 90
										WHILE (nPos2++) <= 90
											WHILE (nPos3++) <= 90
												cAliasTmp := CHR(nPos1)+CHR(nPos2)+CHR(nPos3)
												IF .NOT. SX2->( DBSeek( cAliasTmp ) )
													nPos1 := 91
													nPos2 := 91
													nPos3 := 91
												ENDIF
											ENDDO
										ENDDO
									ENDDO
								ENDDO
							ELSE
								cAliasTmp := OZ1TRB->OZ1_ALIAS
							ENDIF
							
							DBSelectArea( OZ1TRB->OZ1_ALIAS )
							aStruture := DBStruct()
							
							cQuery := "SELECT "
							FOR nPos := 1 TO LEN( aStruture )
								cQuery += aStruture[ nPos ][1] + ","
							NEXT
							
							cQuery += "R_E_C_N_O_ " + "REC"
							cQuery += ",D_E_L_E_T_ " + "DELETADOS"
							cQuery += " FROM " + RetSqlName( OZ1TRB->OZ1_ALIAS ) + " " + cAliasTmp
							cQuery += " WHERE "
							
							IF SX2->X2_MODO == "E" .And. OZ1TRB->OZ1_ALLFILL == "N" .And. OZ1TRB->OZ1_ALIAS != "SM2"
								cQuery += cFil + " = '" + xFilial( OZ1TRB->OZ1_ALIAS ) + "' AND "
							ENDIF
							cQuery += cMSExp + " = ''"

							
							//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Montagem da ordem para Informix                                 Ё
							//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							IF UPPER(TcGetDB()) == "INFORMIX"
								cChaveIndex := ""
								FOR nPos := 1 TO FCount()
									IF ALLTRIM( FieldName( nPos ) ) $ IIF( EMPTY( OZ1TRB->OZ1_CONTRO ), IndexKey(), OZ1TRB->OZ1_CONTRO)
										cChaveIndex += (STR( nPos, 2) + ",")
									ENDIF
								NEXT
								//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Descarta a ultima virgula da ordem gerada e ordena pelos itens  Ё
								//Ё deletados, dessa forma obriga que os registros deletados sejam  Ё
								//Ё exportados primeiro                                             Ё
								//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					 			cChaveIndex := str(len(aStruture)+2)+" DESC,"+SubStr(cChaveIndex,1,Len(cChaveIndex)-1)							
							ELSE
								//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Monta ordem de exportacao, iniciando pelos registros deletados  Ё
								//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								IF EMPTY( OZ1TRB->OZ1_CONTRO )
									cChaveIndex := "DELETADOS DESC,"+SqlOrder( IndexKey() )
								ELSE
									cChaveIndex := "DELETADOS DESC,"+OZ1TRB->OZ1_CONTRO
								ENDIF
								cChaveIndex += ",R_E_C_N_O_"
							ENDIF
							cQuery += " ORDER BY " + cChaveIndex
							cQuery := ChangeQuery( cQuery )
							
							DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),"TRBTEMP", .F., .T.)
							
							DBSelectArea("TRBTEMP")
							FOR nPos := 1 TO LEN( aStruture )
								IF aStruture[ nPos ][2] != "C"
									TCSetField( "TRBTEMP", aStruture[ nPos ][1], aStruture[ nPos ][2], aStruture[ nPos ][3], aStruture[ nPos ][4] )
								ENDIF
							NEXT
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//ЁConta o numero de registros                             Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							cQuery := "SELECT COUNT(*) RECCOUNT"
							cQuery += " FROM " + RetSqlName( OZ1TRB->OZ1_ALIAS )
							cQuery += " WHERE "
							
							IF SX2->X2_MODO == "E" .And. OZ1TRB->OZ1_ALLFILL == "N" .And. OZ1TRB->OZ1_ALIAS != "SM2"
								cQuery += cFil + " = '" + xFilial( OZ1TRB->OZ1_ALIAS ) + "' AND "
							ENDIF
							cQuery += cMSExp + " = ''"
							cQuery := ChangeQuery( cQuery )
							
							DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),"COUNTEMP", .F., .T.)
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//ЁGuarda os dados da tabela                               Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							aReplica[ rpALIAS    ] := "TRBTEMP"
							aReplica[ rpRECCOUNT ] := COUNTEMP->RECCOUNT // TRBTEMP->RECCOUNT
							COUNTEMP->( DBCloseArea() )
							
						ENDIF
					#ELSE
						
						cCondicao := ""
						
						DBSelectArea( OZ1TRB->OZ1_ALIAS )
						(OZ1TRB->OZ1_ALIAS)->(DBSetOrder(1))
						
						IF SX2->X2_MODO == "E" .And. OZ1TRB->OZ1_ALLFILL == "N" .And. OZ1TRB->OZ1_ALIAS != "SM2"
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//ЁSo avalia a filial quando for modo exclusivo e o campo  Ё
							//ЁOZ1_ALLFIL for = N , caso contrario serao exportados to Ё
							//Ёdos os registros independente da filial                 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							cCondicao += cFil + " == '" + xFilial() + "' .AND. "
						ENDIF
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Aciona os registro deletados.                                Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						SET DELETED OFF
						
						cIndex    := GetNextAlias()
						cKey      := IIF( EMPTY( OZ1TRB->OZ1_CONTRO ), IndexKey(), OZ1TRB->OZ1_CONTRO)
						cCondicao += cMSExp + " == '" + SPACE( TamSX3( cMSExp )[1] ) + "'"
						
						IndRegua( OZ1TRB->OZ1_ALIAS, cIndex, cKey,, cCondicao, OemToAnsi(STR0023) + OZ1TRB->OZ1_ALIAS,If(IsBlind(),.F.,.T.) )
						nIndex := RetIndex( OZ1TRB->OZ1_ALIAS )
						DBSetIndex( cIndex + OrdBagExt() )
						DBSetOrder( nIndex+1 )
						DBGoTop()
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Inibe os registros deletados.                                Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						SET DELETED ON
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁGuarda os indices temporarios para futura remocao       Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						AADD( aReplica[ rpINDEXTMP ], cIndex )
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁGuarda os dados da tabela                               Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						aReplica[ rpALIAS ]    := OZ1TRB->OZ1_ALIAS
						aReplica[ rpRECCOUNT ] := (OZ1TRB->OZ1_ALIAS)->( RecCount() )
						
					#ENDIF
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддVSIдд©
					//Ё Pesquisa o modo no Arquivo SX2 (Cadastros).            Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					DBSelectArea("SX2")
					SX2->( DBSetOrder(1) )
					SX2->( MsSeek( OZ1TRB->OZ1_ALIAS ) )
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁVariaveis que indicam o arquivo que esta sendo exportado e    Ё
					//Ёa quem pertence os dados                                      Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					DBSelectArea("SX3")
					SX3->( DBSetOrder(1) )
					SX3->( MsSeek( OZ1TRB->OZ1_ALIAS ) )
					
					aCampos   := {}
					aStruture := {}
					
					WHILE SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == OZ1TRB->OZ1_ALIAS
						
						IF ( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_USERLGI" ) .And.;
							( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_USERLGA" ) .And.;
							( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_MSIMP" ) .And.;
							( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_MSRESP" ) .And.;
							( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_MSEXP" ) .And.;
							( SX3->X3_CONTEXT != "V" ) .And. ( SX3->X3_TIPO != "M" )
							
							AADD( aStruture,{ SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
							
							if ( nPosAlias := aScan(aCampos, { |x| x[01] == OZ1TRB->OZ1_ALIAS }) ) == 0
								aAdd(aCampos, { OZ1TRB->OZ1_ALIAS, 1 })
							Else
								aCampos[ nPosAlias ][02]++
							Endif
							
						ENDIF
						
						SX3->( DBSkip() )
						
					ENDDO
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica se Altera o Codigo da Filial.                       Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					IF OZ1TRB->OZ1_ALTFIL == "S"
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Pesquisa o Arquivo SX2 (Cadastros).                    Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						DBSelectArea("SX2")
						SX2->( DBSetOrder(1) )
						IF SX2->( MsSeek( OZ1TRB->OZ1_ALIAS ) ) .And. SX2->X2_MODO == "E"
							lAltFil := .T.
						ELSE
							lAltFil := .F.
						ENDIF
					ELSE
						lAltFil := .F.
					ENDIF
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Seta variavel para gravacao do Header                        Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					lHeader := .T.
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Aciona os registro deletados.                                Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					SET DELETED OFF
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Inicia o processamento dos Registros                         Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					DBSelectArea( aReplica[ rpALIAS ] )
					
					IIF( lRep030Auto, Nil, ProcRegua( aReplica[ rpRECCOUNT ], OemToAnsi(STR0023) + OZ1TRB->OZ1_ALIAS ) )
					
					WHILE !( aReplica[ rpALIAS ] )->(EOF()) .AND. lCreatMatriz .AND. lCreatArquivo .AND. lGravaArq
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁExibe a tabela processada na tela do console.           Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						ConOut( STR0037 + "(" + OZ1TRB->OZ1_ALIAS + ")" )//"REPA030: Exportando registros da tabela "
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁCria arquivo da matriz                                  Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						IF OZ1TRB->OZ1_ENVMAT == "S" 
							If ( nPointer := ASCAN( aAlias,{ |x| x[1] == "MA" } ) ) == 0
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//ЁGarante abertura ou criacao do arquivo da matriz        Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								aReplica[ rpARQUIVO ][1] := A030PesqSeq( SM0->M0_CODFIL, ".MAT")
								IF FILE( cDirExp + aReplica[ rpARQUIVO ][1] + ".MAT" )
									aReplica[ rpMATRIZ ][1] := aReplica[ rpARQUIVO ][1] + ".MAT"
									aReplica[ rpMATRIZ ][2] := FOPEN( cDirExp + aReplica[ rpMATRIZ ][1], FO_READWRITE + FO_DENYWRITE )
								Else
									aReplica[ rpMATRIZ ][1] := aReplica[ rpARQUIVO ][1] + ".MAT"
									aReplica[ rpMATRIZ ][2] :=	FCREATE( cDirExp + aReplica[ rpMATRIZ ][1], FC_NORMAL )
								EndIf
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//ЁVerifica se foi possivel a criacao do arquivo           Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								lCreatMatriz := IIF( aReplica[ rpMATRIZ ][2] <= 0, .F., .T. )
								
								If lCreatMatriz
									AADD( aAlias, { "MA", NIL, aReplica[ rpMATRIZ ][2], NIL, aReplica[ rpMATRIZ ][1], 1 })
									AADD( aArqExp, cDirExp + aReplica[ rpMATRIZ ][1] )
								EndIf
							Else
								aReplica[ rpMATRIZ ][1] := aAlias[ nPointer ][5]
								aReplica[ rpMATRIZ ][2] := aAlias[ nPointer ][3]
							EndIf
						ENDIF
						
						IF !lOnlyMat
							IF !EMPTY( OZ1TRB->OZ1_CONTRO )
								DBSelectArea( aReplica[ rpALIAS ] )
								cCentro := Eval( FieldBlock(OZ1TRB->OZ1_CONTRO) )
							ELSE
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//ЁcCentro == ALL , indica que todos os registros do arquivo se- Ё
								//Ёrao enviados,pois nao tem campo de controle , e a terminacao  Ё
								//Ёdo arquivo gerado vai ser ALL pois o usuario deve enviar para Ё
								//Ёtodas as filiais este arquivo.                                Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								cCentro := "ALL"
							ENDIF
							
							IF cCentro != "ALL"
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Acha o numero da filial no arquivo OZ4 ou SID, para montar o Ё
								//Ё nome do arquivo.                                             Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								IF AliasInDic("OZ4")   // Verifica se o arquivo esta aberto.
									cAlias  := "OZ4"
									cCpoFil := "OZ4->OZ4_CODFIL"
								ELSE
									cAlias  := "SID"
									cCpoFil := "SID->ID_CODFIL"
								ENDIF
								
								DBSelectArea( cAlias )
								(cAlias)->( DBSetOrder(1) )                      
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Inclusao da funcao UPPER para centros em alfanumerico com    Ё
								//Ё caracteres minusculos                                        Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды								
								IF (cAlias)->( dbSeek( xFilial() + Upper(cCentro) ) )
									cCodFil := Eval( FieldBlock(cCpoFil) )
								ELSE
									cCodFil := ""
								ENDIF
							ELSE
								cCodFil:= "AL"
							ENDIF
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//ЁCria array com Resultados e seus respectivos codigos de Cria- Ё
							//Ёcao de arquivos                                               Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							IF ( nPointer := ASCAN( aAlias,{ |x| x[1] == cCodFil } ) ) == 0
								IF cCentro != "ALL"
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Acha o numero da filial no arquivo OZ4 ou SID, para montar Ё
									//Ё o nome do arquivo.                                         Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									IF AliasInDic("OZ4")   // Verifica se o arquivo esta aberto.
										cAlias  := "OZ4"
										cCpoFil := "OZ4->OZ4_CODFIL"
									ELSE
										cAlias  := "SID"
										cCpoFil := "SID->ID_CODFIL"
									ENDIF
									
									DBSelectArea( cAlias )
									(cAlias)->( DBSetOrder(1) )
									(cAlias)->( dbSeek( xFilial() + Upper(cCentro) ) )
									IF Eval( FieldBlock(cCpoFil) ) != SM0->M0_CODFIL
										//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Monta o nome do arquivo DDMMAAS.CR                           Ё
										//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
										// cArquivo := SM0->M0_CODFIL + STRZERO( Day( dDataBase ), 2) + STRZERO( MONTH( dDataBase ),2) + cSeqArq + "." + &cCpoFil
										aReplica[ rpARQUIVO ][1]  := A030PesqSeq( SM0->M0_CODFIL, "." + Eval( FieldBlock(cCpoFil) ) )
										cArquivo                  := aReplica[ rpARQUIVO ][1] + "." + Eval( FieldBlock(cCpoFil) )
										nHandle                   := FCREATE( cDirExp + cArquivo, FC_NORMAL )
										cAltFil                   := Eval( FieldBlock(cCpoFil) )
										aReplica[ rpARQUIVO ][2] := nHandle
										aReplica[ rpARQUIVO ][3] := Eval( FieldBlock(cCpoFil) )
										
										AADD( aAlias, { cCodFil, cCentro, nHandle, cAltFil, cArquivo, 0 })
										AADD( aArqExp, cDirExp + cArquivo )
										
										//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//ЁVerifica se foi possivel a criacao do arquivo           Ё
										//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
										lCreatArquivo := IIF( aReplica[ rpARQUIVO ][2] <= 0, .F., .T. )
									ELSE
										//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Verifica se o MSEXP ┌ da filial que est═ exportando, seЁ
										//Ё sim atualiza o campo MSEXP com a data de hoje para nao Ё
										//Ё entrar na proxima exportacao.                          Ё
										//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
										DBSelectArea( aReplica[ rpALIAS ] )
										(aReplica[ rpALIAS ])->(DBSkip())
										Loop
										
									ENDIF
								ELSE
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Monta o nome do arquivo DDMMAAS.ALL                          Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									//	cArquivo := SM0->M0_CODFIL + STRZERO( DAY(dDataBase),2) + STRZERO( MONTH( dDataBase),2) + cSeqArq + ".ALL"
									aReplica[ rpARQUIVO ][1]  := A030PesqSeq( SM0->M0_CODFIL, ".ALL" )
									cArquivo                  := aReplica[ rpARQUIVO ][1] + ".ALL"
									nHandle	                  := FCREATE( cDirExp + cArquivo, FC_NORMAL )
									cAltFil                   := xFilial()
									aReplica[ rpARQUIVO ][2] := nHandle
									aReplica[ rpARQUIVO ][3] := "ALL"
									
									AADD( aAlias,{ cCodFil, cCentro, nHandle, cAltFil, cArquivo, 0 } )
									AADD( aArqExp, cDirExp + cArquivo )
									
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//ЁVerifica se foi possivel a criacao do arquivo           Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									lCreatArquivo := IIF( aReplica[ rpARQUIVO ][2] <= 0, .F., .T. )
								ENDIF
							ELSE
								aReplica[ rpARQUIVO ][2] := aAlias[ nPointer ][3]
								cAltFil                   := aAlias[ nPointer ][4]
								cArquivo                  := aAlias[ nPointer ][5]
							ENDIF
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Armazena no array de arquivos o nome do TXT e o Codigo da Fi-Ё
							//Ё lial associado ao Centro de Resultado.                       Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							FOR nPos := 1 TO LEN( aArqCad )
								aArqCad[ nPos ][ 2] := aReplica[ rpARQUIVO ][2]
								aArqCad[ nPos ][ 5] := cAltFil
								aArqCad[ nPos ][11] := cArquivo
							NEXT
						ENDIF
						
						DBSelectArea( aReplica[ rpALIAS ] )

						lProcAlias := .F.
						
						IF lCreatMatriz .AND. lCreatArquivo
							
							aRecNosFl := {}
							
							WHILE EVAL( bBlock ) .AND. !( aReplica[ rpALIAS ] )->(EOF()) .AND. lGravaArq
								
								nCountRecno := 0
								
								BEGIN TRANSACTION
								WHILE nCountRecno <= aReplica[ rpTRANSACAO ] .AND. !( aReplica[ rpALIAS ] )->(EOF()) .AND. EVAL( bBlock )
									
									lProcessa := .T.
									
									IIF( lRep030Auto, Nil, IncProc( OemToAnsi(STR0022)+ OZ1TRB->OZ1_ALIAS ) )
									
									IF !EMPTY( OZ1TRB->OZ1_VALIDA )
										#IFDEF TOP
											(OZ1TRB->OZ1_ALIAS)->( DBGoTo( TRBTEMP->REC ) )
										#ENDIF
										cMacro    := OZ1TRB->OZ1_VALIDA
										lProcessa := &(cMacro)
									ENDIF
									
									IF lProcessa
										lProcAlias := .T.	
										//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Grava o primeiro byte do registro com D indicando que o mesmoЁ
										//Ё esta deletado, e A indica uma Inclusao/Alteracao             Ё
										//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
										#IFDEF TOP
											IF ASC( TRBTEMP->DELETADOS ) == 42 // ALLTRIM( "*" )
												cGrava    := "D"
												cGravaMat := "D"
											ELSE
												cGrava    := "A"
												cGravaMat := "A"
											ENDIF
										#ELSE
											IF DELETED()
												cGrava    := "D"
												cGravaMat := "D"
											ELSE
												cGrava    := "A"
												cGravaMat := "A"
											ENDIF
										#ENDIF
										
										cConteudo := ""
										
										FOR nPos := 1 TO LEN( aStruture )
											cCampo    := aStruture[ nPos ][1]
											uConteudo := FieldGet( FieldPos(cCampo) )
											
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Verifica se ┌ o Campo Filial.                                Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											IF ALLTRIM( SUBSTR( cCampo, AT( "_", cCampo ), LEN( cCampo ) ) ) == "_FILIAL"
												cConteudo := IIF( lAltFil, cAltFil, uConteudo )
												cContMat  := IIF( lAltFil, cFilMat, uConteudo )
											ELSE
												
												IF     ValType( uConteudo ) == "D"
													cConteudo := GrvData( uConteudo, .T. )
												ELSEIF ValType( uConteudo ) == "N"
													//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
													//Ё Para os campos que possuem 9 casas decimais, o               Ё
													//Ё sistema estava arredondando para 8 casas, nao                Ё
													//Ё obedecendo o comando STR, por isso utilizou TRANSFORM.       Ё
													//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
													IF aStruture[ nPos ][4] == 9
														cMascara := '@r '
														nTamIni  := aStruture[ nPos ][3] - aStruture[ nPos ][4] -1
														FOR nCount := 1 TO nTamIni
															cMascara += '9'
														NEXT
														cMascara += '.999999999'
														cConteudo := TRANSFORM( uConteudo, cMascara)
													ELSE
														cConteudo := STR( uConteudo, aStruture[ nPos ][3], aStruture[ nPos ][4] )
													ENDIF
												ELSEIF ValType( uConteudo ) == "L"
													cConteudo := IIF( uConteudo, "T", "F" )
												//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
												//Ё Implementado validacao atraves do aStruture, para evitar     Ё
												//Ё consultas ao SX3 dentro do laco                              Ё
												//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
												ELSEIF aStruture[ nPos ][2] == "M"
													cConteudo := ""
												ELSE
													cConteudo := uConteudo
												ENDIF
											ENDIF
											
											cGrava += cConteudo
											
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Verifica se ┌ o Campo Filial p/ Gravar a Filial no Arquivo   Ё
											//Ё Texto da Matriz. Isso ┌ necess═rio porque o Codigo da Filial Ё
											//Ё da Empresa Matriz pode ser diferente.                        Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											IF ALLTRIM( SUBSTR( cCampo, AT( "_", cCampo ), LEN( cCampo ) ) ) == "_FILIAL"
												cGravaMat += cContMat
											ELSE
												cGravaMat += cConteudo
											ENDIF
											
										NEXT
										
										//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Acrescenta a Chave de Pesquisa.                              Ё
										//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
										IF OZ1TRB->OZ1_IMPORT == "C"
											
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Inibe os registros deletados.                                Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											SET DELETED ON
											
											DBSelectArea("SIX")
											SIX->( DBSetOrder(1) )
											IF SIX->( MsSeek( OZ1TRB->OZ1_ALIAS + OZ1TRB->OZ1_NUMCHA) )
												IF !EMPTY( OZ1TRB->OZ1_NICKN ) .AND. SIX->NICKNAME != OZ1TRB->OZ1_NICKN
													SIX->( MsSeek( OZ1TRB->OZ1_ALIAS, .T.) )
													WHILE SIX->( !EOF() ) .And. SIX->INDICE == OZ1TRB->OZ1_ALIAS
														IF SIX->NICKNAME == OZ1TRB->OZ1_NICKN
															Exit
														ENDIF
														SIX->( DBSkip() )
													ENDDO
												ENDIF
											ENDIF
											
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Aciona os registro deletados.                                Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											SET DELETED ON
											
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Restaura o arquivo de trabalho                               Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											DBSelectArea( aReplica[ rpALIAS ] )
											
											IF OZ1TRB->OZ1_ALIAS != "SM2"
												cChaveP := IIF( EMPTY( SIX->CHAVE ), "", &( SIX->CHAVE ) )
											ELSE
												cChaveP := IIF( EMPTY( SIX->CHAVE ), "", DTOS( &(SIX->CHAVE) ) )
											ENDIF
											IF lAltFil
												cChaveP := cAltFil + SUBSTR( cChaveP, 3, LEN( cChaveP ) )
											ENDIF
											cGrava     += cChaveP
											cGravaMat  += cChaveP
										ENDIF
										
										//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Calculo do Check Sum ( Somatoria do valor do Caracter )      Ё
										//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
										cGrava += STRZERO( CalcCheckSum( cGrava ), 3 )
										
										//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Calculo do Check Sum ( Somatoria do valor do Caracter ) p/ o Ё
										//Ё Arquivo da Matriz.                                           Ё
										//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
										cGravaMat += STRZERO( CalcCheckSum( cGravaMat ), 3 )
										
										//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Grava no Header o tamanho da linha do alias que esta sendo Ё
										//Ё exportado , o numero de linhas que vai ser exportado       Ё
										//Ё e o numero de campos que esta sendo exportado e se a chave Ё
										//Ё para importacao ┌ o msident ou a chave do sindex, e o nё-  Ё
										//Ё mero do ║ndice.                                            Ё
										//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
										IF lHeader
											//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Grava o Header do arquivo H+Alias()                     Ё
											//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											IF !lOnlyMat
												cHeaderArq := "H" + OZ1TRB->OZ1_ALIAS
											ENDIF
											
											IF OZ1TRB->OZ1_ENVMAT == "S"
												cHeaderMat :=	"H" + OZ1TRB->OZ1_ALIAS
											ENDIF
											
											nTamanho  := LEN( cGrava )- 1
											nCpoChav  := 0
											nPosAlias := ASCAN(aCampos, { |x| x[1] == OZ1TRB->OZ1_ALIAS })
											
											IF OZ1TRB->OZ1_IMPORT == "C"
												nCpoChav := 1
											ENDIF
											
											IF !lOnlyMat
												cHeaderArq += STRZERO( LEN( cGrava )+2, 4)
												cHeaderArq += STRZERO( nTotRegArq, 4)
												cHeaderArq += STRZERO( aCampos[ nPosAlias ][02] + nCpoChav, 3)
												cHeaderArq +=  OZ1TRB->OZ1_IMPORT
												cHeaderArq +=  OZ1TRB->OZ1_NUMCHA
												cHeaderArq +=  CHR(13) + CHR(10)
											ENDIF
											
											IF OZ1TRB->OZ1_ENVMAT == "S"
												cHeaderMat +=	STRZERO( LEN( cGrava )+2, 4)
												cHeaderMat +=	STRZERO( nTotRegArq, 4)
												cHeaderMat +=	STRZERO( aCampos[ nPosAlias ][02] + nCpoChav, 3)
												cHeaderMat +=	OZ1TRB->OZ1_IMPORT
												cHeaderMat +=	OZ1TRB->OZ1_NUMCHA
												cHeaderMat +=	CHR(13) + CHR(10)
											ENDIF
											
											nTotRegArq := 0
											
											nPosInicial := 2
											FOR nPos := 1 TO LEN( aStruture )
												
												IF !lOnlyMat
													cHeaderArq += "X" + aStruture[ nPos ][1] + STR( aStruture[ nPos ][3], 3) + STRZERO( nPosInicial, 6) + CHR(13)+CHR(10)
												ENDIF
												
												IF OZ1TRB->OZ1_ENVMAT == "S"
													cHeaderMat +=	"X" + aStruture[ nPos ][1] + STR( aStruture[ nPos ][3], 3) + STRZERO( nPosInicial, 6) + CHR(13)+CHR(10)
												ENDIF
												
												nPosInicial += aStruture[ nPos ][3]
												
											NEXT
											
											IF OZ1TRB->OZ1_IMPORT == "C"
												
												//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
												//ЁEste campo deve ficar sempre por ultimo para que possamos lo  Ё
												//Ёcaliza-lo na importacao                                       Ё
												//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
												IF !lOnlyMat
													cHeaderArq += "X" + "CHAVE     " + STR( LEN(cChaveP),3) + STRZERO(nPosInicial,6) + Chr(13) + Chr(10)
												ENDIF
												
												IF OZ1TRB->OZ1_ENVMAT == "S"
													cHeaderMat +=	"X" + "CHAVE     " + STR( LEN(cChaveP),3) + STRZERO(nPosInicial,6) + Chr(13) + Chr(10)
												ENDIF
												nPosInicial += LEN( cChaveP )
											ENDIF
											
											IF !lOnlyMat
												IF FWRITE( aReplica[ rpARQUIVO ][2], cHeaderArq, LEN( cHeaderArq ) ) < LEN( cHeaderArq )
													ConOut( STR0040 + aReplica[ rpARQUIVO ][1] )
													IF !lRep030Auto
														MsgInfo( OemToAnsi( STR0040 + aReplica[ rpARQUIVO ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
													ENDIF
													lGravaArq := .F.
												ENDIF
											ENDIF
											
											IF OZ1TRB->OZ1_ENVMAT == "S"
												IF FWRITE( aReplica[ rpMATRIZ ][2], cHeaderMat, LEN( cHeaderMat ) ) < LEN( cHeaderMat )
													ConOut( STR0040 + aReplica[ rpMATRIZ ][1] )
													IF !lRep030Auto
														MsgInfo( OemToAnsi( STR0040 + aReplica[ rpMATRIZ ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
													ENDIF
													lGravaArq := .F.
												ENDIF
											ENDIF
											
											lHeader := .F.
										ENDIF
										
										cGrava    += CHR(13) + CHR(10)
										cGravaMat += CHR(13) + CHR(10)
										
										//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Grava linha de itens                                         Ё
										//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
										IF !lOnlyMat
											IF FWRITE( aReplica[ rpARQUIVO ][2], cGrava, LEN( cGrava ) ) < LEN( cGrava )
												ConOut( STR0040 + aReplica[ rpARQUIVO ][1] )
												IF !lRep030Auto
													MsgInfo( OemToAnsi( STR0040 + aReplica[ rpARQUIVO ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
												ENDIF
												lGravaArq := .F.
											ENDIF
										ENDIF
										
										IF OZ1TRB->OZ1_ENVMAT == "S"
											IF FWRITE( aReplica[ rpMATRIZ ][2], cGravaMat, LEN( cGravaMat ) ) < LEN( cGravaMat )
												ConOut( STR0040 + aReplica[ rpMATRIZ ][1] )
												IF !lRep030Auto
													MsgInfo( OemToAnsi( STR0040 + aReplica[ rpMATRIZ ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
												ENDIF
												lGravaArq := .F.
											ENDIF
										ENDIF
										
										//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Caso a informacao nao foi gerada em arquivo nao atualiza o banco. Ё
										//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
										IF lGravaArq
											
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Inibe os registros deletados.                                Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											SET DELETED ON
											
											DBSelectArea("SX3")
											SX3->( DBSetOrder(1) )
											SX3->( MsSeek( OZ1TRB->OZ1_ALIAS ) )
											
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Aciona os registro deletados.                                Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											SET DELETED OFF
											
											IF AT( "_", SX3->X3_CAMPO ) > 0
												cCampoLGA := OZ1TRB->OZ1_ALIAS + "->" + LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO )-1 ) + "_USERLGA"
												cCampoLGI := OZ1TRB->OZ1_ALIAS + "->" + LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO )-1 ) + "_USERLGI"
												cCampoExp := OZ1TRB->OZ1_ALIAS + "->" + LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO )-1 ) + "_MSEXP"
											ENDIF
											
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Verifica se deve ser alterado o responsavel pelo registro    Ё
											//Ё Quando o campo _MSRESP esta com "N", significa que o registroЁ
											//Ё nao vai poder sofrer alteracoes                              Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											IF OZ1TRB->OZ1_ALTRES == "S"
												IF AT( "_", SX3->X3_CAMPO ) > 0
													cMSResp := OZ1TRB->OZ1_ALIAS + "->" + LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO )-1 ) + "_MSRESP"
												ENDIF
												
												// efetua a gravacao do FLAG
												#IFDEF TOP
													(OZ1TRB->OZ1_ALIAS)->( DBGoto( TRBTEMP->REC ) )
													RecLock( OZ1TRB->OZ1_ALIAS, .F.)
													REPLACE &(cMSResp) WITH "N"
													MSUnlock()
													DBSelectArea( aReplica[ rpALIAS ] )
												#ELSE
													RecLock( OZ1TRB->OZ1_ALIAS, .F.)
													REPLACE &(cMSResp) WITH "N"
													MSUnlock()
												#ENDIF
												
											ENDIF
											
											#IFDEF TOP
												(OZ1TRB->OZ1_ALIAS)->( DBGoTo( TRBTEMP->REC ) )
												RecLock( OZ1TRB->OZ1_ALIAS, .F.)
												REPLACE &(cCampoExp) WITH LEFT( DTOC(dDataBase), 6) + RIGHT( DTOC(dDataBase),2)
												MSUnlock()
												DBSelectArea( aReplica[ rpALIAS    ] )
											#ELSE
												//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
												//Ё Armazena recno para atualizacao no final do processo   Ё
												//Ё pois a flag faz parte da condicao do indice temporario Ё
												//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
												aAdd(aRecNosFl,(OZ1TRB->OZ1_ALIAS)->(RecNo()))
											#ENDIF
											
											IF l030Exp
												ExecBlock("R030EXP",.F.,.F.,{ OZ1TRB->OZ1_ALIAS, OZ1TRB->OZ1_CONTROL } )
											ENDIF
											
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Pesquisa os Arquivos Relacionados.                           Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											FOR nPos := 1 TO LEN( aArqCad )
												//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
												//Ё Armazena a Chave de Pesquisa.                                Ё
												//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
												DBSelectArea( OZ1TRB->OZ1_ALIAS )
												cChave := Iif( Empty(aArqCad[ nPos ][4]), " ", &(aArqCad[ nPos ][4]) )
												
												//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
												//Ё Pesquisa o Arquivo Relacionado.                              Ё
												//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
												DBSelectArea( aArqCad[ nPos ][1])
												DBSetOrder(1)
												
												IF OZ1TRB->OZ1_ALIAS != "SM2"
													MsSeek( xFilial() + cChave )
												ELSE
													MsSeek( cChave )
												ENDIF
												
												IF Found()
													cRecno := STR( RECNO(), 10)
													//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
													//Ё Pesquisa o Arquivo de Trabalho.                              Ё
													//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
													DBSelectArea("TRB_RELAC")
													IF !TRB_RELAC->( dbSeek( STR( aReplica[ rpARQUIVO ][2], 10) + aArqCad[ nPos ][1] + cRecno ) )
														RecLock("TRB_RELAC", .T.)
														TRB_RELAC->ARQTEXTO := STR( aReplica[ rpARQUIVO ][2], 10 )
														TRB_RELAC->ALIAS    := aArqCad[ nPos ][ 1]
														TRB_RELAC->RECNO    := cRecno
														TRB_RELAC->VALIDA   := aArqCad[ nPos ][ 3]
														TRB_RELAC->FILIAL   := aArqCad[ nPos ][ 5]
														TRB_RELAC->ALTFIL   := aArqCad[ nPos ][ 6]
														TRB_RELAC->IMPORT   := aArqCad[ nPos ][ 7]
														TRB_RELAC->NUMCHA   := aArqCad[ nPos ][ 8]
														TRB_RELAC->MATRIZ   := aArqCad[ nPos ][ 9]
														TRB_RELAC->RESP     := aArqCad[ nPos ][10]
														TRB_RELAC->NOMEARQ  := aArqCad[ nPos ][11]
														TRB_RELAC->NICKCHA  := aArqCad[ nPos ][12]
														MsUnLock()
													ENDIF
												ENDIF
											NEXT
											
											IF ( nPointer := ASCAN( aAlias,{ |x| x[3] == aReplica[ rpARQUIVO ][2] } ) ) > 0
												aAlias[ nPointer ][6] += 1
											ENDIF
											
										ENDIF
										
									ENDIF
									
									DBSelectArea( aReplica[ rpALIAS ] )
									DBSkip()
									
									nCountRecno++
									
								ENDDO
								END TRANSACTION
								
							ENDDO
							
							#IFNDEF TOP
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Atualiza flag de exportacao quando o ambiente nao for TOP    Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								dbSelectArea(aReplica[ rpALIAS ])                           
								//зддддддддддддддддддддддддддддддддддддд©
								//Ё Armazena registro atual             Ё
								//юддддддддддддддддддддддддддддддддддддды
								nRecNoCrt := (aReplica[ rpALIAS ])->(RecNo()) 
								//зддддддддддддддддддддддддддддддддддддд©
								//Ё Atualiza flag dos registros         Ё
								//юддддддддддддддддддддддддддддддддддддды
								For nx:=1 to len(aRecNosFl)
									dbGoTo(aRecNosFl[nx])
									RecLock(aReplica[ rpALIAS ],.F.)
									REPLACE &(cCampoExp) WITH LEFT( DTOC(dDataBase), 6) + RIGHT( DTOC(dDataBase),2)
									MsUnlock()
								Next                          
								//зддддддддддддддддддддддддддддддддддддд©
								//Ё Retorna para posicao original       Ё
								//юддддддддддддддддддддддддддддддддддддды
								dbGoTo(nRecNoCrt)
							#ENDIF
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Inibe os registros deletados.                                Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							SET DELETED ON
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Executa o processamento somente se nao houver erro de gravacao.                                Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							IF lGravaArq .And. lProcAlias
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Gravacao de final do arquivo para tratamento de transacao.   Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								IF nCountRecno != 0
									IF ( nPointer := ASCAN( aAlias,{ |x| x[3] == aReplica[ rpARQUIVO ][2] } ) ) > 0
										IF aAlias[ nPointer ][6] != 0
											
											cGrava := "F" + SPACE( nTamanho ) + CHR(13) + CHR(10)
											
											IF !lOnlyMat
												IF FWRITE( aReplica[ rpARQUIVO ][2], cGrava, LEN( cGrava ) ) < LEN( cGrava )
													ConOut( STR0040 + aReplica[ rpARQUIVO ][1] )
													IF !lRep030Auto
														MsgInfo( OemToAnsi( STR0040 + aReplica[ rpARQUIVO ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
													ENDIF
													lGravaArq := .F.
												ENDIF
											ENDIF
											
											IF OZ1TRB->OZ1_ENVMAT == "S"
												IF FWRITE( aReplica[ rpMATRIZ ][2], cGrava, LEN( cGrava ) ) < LEN( cGrava )
													ConOut( STR0040 + aReplica[ rpMATRIZ ][1] )
													IF !lRep030Auto
														MsgInfo( OemToAnsi( STR0040 + aReplica[ rpMATRIZ ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
													ENDIF
													lGravaArq := .F.
												ENDIF
											ENDIF
											
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Como a gravacao foi finalizada, no proximo registro a ser    Ё
											//Ё gravado, ser═ gravado tambem o cabecalho.                    Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											lHeader := .T.
											cGrava  := ""
										ENDIF
									ENDIF
								ENDIF
								
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Grava nome do arquivo de exportacao no log.                  Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								IF lPrimeira
									IF !lOnlyMat
										cGravLog := "A" + aReplica[ rpARQUIVO ][1]
										cGravLog += "." + aReplica[ rpARQUIVO ][3]
										cGravLog += CHR(13) + CHR(10)
										
										IF FWRITE( nHdlLog, cGravLog, LEN( cGravLog ) ) < LEN( cGravLog )
											ConOut( STR0040 + cArqLog )
											IF !lRep030Auto
												MsgInfo( OemToAnsi( STR0040 + cArqLog ) )//"REPA030: Nao foi possivel gravar o arquivo "
											ENDIF
											lGravaArq := .F.
										ENDIF
										
									ENDIF
									
									IF OZ1TRB->OZ1_ENVMAT == "S"
										cGravLog := "A" + aReplica[ rpMATRIZ ][1]
										cGravLog += ".MAT" + CHR(13) + CHR(10)
										
										IF FWRITE( nHdlLog, cGravLog, LEN( cGravLog ) ) < LEN( cGravLog )
											ConOut( STR0040 + cArqLog )
											IF !lRep030Auto
												MsgInfo( OemToAnsi( STR0040 + cArqLog ) )//"REPA030: Nao foi possivel gravar o arquivo "
											ENDIF
											lGravaArq := .F.
										ENDIF
										
									ENDIF
									lPrimeira := .F.
								ENDIF
								
								//здддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Gravacao do arquivo de log da transacao.         Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддды
								cGravLog := "OK" + STR( nCountRecno, 4) + " - "+ OZ1TRB->OZ1_ALIAS + CHR(13) + CHR(10)
								IF FWRITE( nHdlLog, cGravLog, LEN( cGravLog ) ) < LEN( cGravLog )
									ConOut( STR0040 + cArqLog )
									IF !lRep030Auto
										MsgInfo( OemToAnsi( STR0040 + cArqLog ) )//"REPA030: Nao foi possivel gravar o arquivo "
									ENDIF
									lGravaArq := .F.
								ENDIF
								
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Grava o Footer do arquivo                                    Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								IF !EMPTY( cGrava )
									cGrava := "F" + SPACE( nTamanho ) + CHR(13) + CHR(10)
									
									IF !lOnlyMat
										IF FWRITE( aReplica[ rpARQUIVO ][2], cGrava, LEN( cGrava ) ) < LEN( cGrava )
											ConOut( STR0040 + aReplica[ rpARQUIVO ][1] )
											IF !lRep030Auto
												MsgInfo( OemToAnsi( STR0040 + aReplica[ rpARQUIVO ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
											ENDIF
											lGravaArq := .F.
										ENDIF
									ENDIF
									
									IF OZ1TRB->OZ1_ENVMAT == "S"
										IF FWRITE( aReplica[ rpMATRIZ ][2], cGrava, LEN( cGrava ) ) < LEN( cGrava )
											ConOut( STR0040 + aReplica[ rpMATRIZ ][1] )
											IF !lRep030Auto
												MsgInfo( OemToAnsi( STR0040 + aReplica[ rpMATRIZ ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
											ENDIF
											lGravaArq := .F.
										ENDIF
									ENDIF
									
									cGrsigarepava := ""
									
									//здддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Gravacao do arquivo de log da transacao.         Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддды
									cGravLog := "FIM" + CHR(13) + CHR(10)
									IF FWRITE( nHdlLog, cGravLog, LEN( cGravLog ) ) < LEN( cGravLog )
										ConOut( STR0040 + cArqLog )
										IF !lRep030Auto
											MsgInfo( OemToAnsi( STR0040 + cArqLog ) )//"REPA030: Nao foi possivel gravar o arquivo "
										ENDIF
										lGravaArq := .F.
									ENDIF
									
								ENDIF
								
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Exporta os Arquivos Relacionados.                            Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								IF .Not. A030ExpCa( aReplica )
									lGravaArq := .F.
								ENDIF
								
							ENDIF
							
						ENDIF
						
					ENDDO
					
					IF !lCreatMatriz
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁExibe no console a mensagem de que nao foi possivel criar o arquivo da Matriz.  Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						ConOut( STR0038 + cDirExp + aReplica[ rpARQUIVO ][1] )//"REPA030: Nao foi possivel criar o arquivo para envio para a Matriz"
						WriteLogErr( aReplica, STR0038 )//"REPA030: Nao foi possivel criar o arquivo para envio para a Matriz"
						IF !lRep030Auto
							MsgInfo( OemToAnsi( STR0038 ) )//"REPA030: Nao foi possivel criar o arquivo para envio para a Matriz"
						EndIf
						
					ELSEIF !lCreatArquivo
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁExibe no console a mensagem de que nao foi possivel criar o arquivo de Exportacao.  Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						ConOut( STR0039 + cDirExp + aReplica[ rpMATRIZ ][1] )//"REPA030: Nao foi possivel criar o arquivo para exportacao"
						WriteLogErr( aReplica, STR0039 )//"REPA030: Nao foi possivel criar o arquivo para exportacao"
						IF !lRep030Auto
							MsgInfo( OemToAnsi( STR0039 ) )//"REPA030: Nao foi possivel criar o arquivo para exportacao"
						EndIf
					ENDIF
					
					IF SELECT("TRBTEMP") > 0
						DBSelectArea("TRBTEMP")
						TRBTEMP->( DBCloseArea() )
					ENDIF
					
					IF SELECT("TRB_RELAC") > 0
						DBSelectArea("TRB_RELAC")
						DBCLoseArea()
					Endif
					
					(OZ1TRB->OZ1_ALIAS)->(dbCloseArea())//Finaliza area do arquivo
					
					DBSelectArea("OZ1TRB")
					OZ1TRB->( DBSkip() )
					
				ENDDO
				
				FOR nPos := 1 TO LEN( aAlias )
					FCLOSE( aAlias[ nPos ][3] )
					IF aAlias[ nPos ][6] == 0
						FERASE( cDirExp + aAlias[ nPos ][5] )
					ENDIF
				NEXT

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Exclui arquivos temporarios criados durante a exportacao para cada item    Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды				
				For nPos := 1 To Len(aArqTmp)
					FErase(aArqTmp[nPos][1]+OrdBagExt())
	 				FErase(aArqTmp[nPos][2]+GetDbExtension())
  				Next nPos	
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Fecha o arquivo gerado para os dados da Matriz                             Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				IF aReplica[ rpMATRIZ ][2] > 0
					FCLOSE( aReplica[ rpMATRIZ ][2] )
				ENDIF
				
				IF aReplica[ rpARQUIVO ][2] > 0           
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Grava arquivo de finalizacao da exportacao, flag de export., extensao .OK  Ё
					//Ё de acordo com o parametro                                                  Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If GetNewPar("MV_REPOK")
						cArqOK := aReplica[ rpARQUIVO ][1] + ".OK"
						nHdlOK := FCREATE( cDirExp + cArqOK, FC_NORMAL )
						FWRITE( nHdlOK, cArqOK, LEN( cArqOK ) )
						FClOSE( nHdlOK )
					EndIf
				   
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Gera historico de finalizacao                                              Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					cHistory := "<FILE>" + aReplica[ rpARQUIVO ][1]
					cHistory += "<DATA>" + DTOS( dDataBase )
					cHistory += "<STAT>" + "OK"
					cHistory += CHR(13) + CHR(10)
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Posiciona no final do arquivo                                              Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					FSEEK( aReplica[ rpHISFILE ][2], 0, FS_END )
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Efetua a gravacao dos dados no arquivo                                     Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
					
					IF FWRITE( aReplica[ rpHISFILE ][2], cHistory, LEN( cHistory ) ) < LEN( cHistory )
						ConOut( STR0040 + aReplica[ rpHISFILE ][1] )
						IF !lRep030Auto
							MsgInfo( OemToAnsi( STR0040 + aReplica[ rpHISFILE ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
						ENDIF
						lGravaArq := .F.
					ENDIF
				ENDIF
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Fecha e Apaga o arquivo de log de transacao.                 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				FCLOSE(nHdlLog)
				IF FILE( aReplica[ rpLOGFILE ] )
					FERASE( aReplica[ rpLOGFILE ] )
				ENDIF
				
				DBSelectArea("OZ1")
				IF ExistBlock("R030REN")
					ExecBlock("R030REN", .F., .F., aArqExp )
				ENDIF
				
			ELSE
				
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁExibe no console a mensagem de que nao foi possivel criar o arquivo de log.  Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				ConOut( STR0032 ) // REPA030: Impossivel criar o arquivo de log
				WriteLogErr( aReplica, STR0032 )
				IF !lRep030Auto
					MsgInfo( OemToAnsi( STR0032 ) )
				ENDIF
			ENDIF
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Fecha todos os arquivios utilizados na exportacao e abre os  Ё
			//Ё da empresa corrente.                                         Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			IF !lRep030Auto
				DBCloseAll()
				OpenFile( SUBSTR( cNumEmp, 1, 2 ) )
				DBSelectArea("OZ1")
				
				//здддддддддддддддддддддддддддддддд©
				//Ё Inibe os registros deletados.  Ё
				//юдддддддддддддддддддддддддддддддды
				SET DELETED ON
			ENDIF
			
		ENDIF
		
		//зддддддддддддддддддддддддддддддддддддддд©
		//Ё Fecha o arquivo de geracao de Erro.   Ё
		//юддддддддддддддддддддддддддддддддддддддды
		IF FILE( aReplica[ rpHISFILE ][1] )
			FCLOSE( aReplica[ rpHISFILE ][2] )
		ENDIF
		
	ELSE
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁExibe no console a mensagem de que nao foi possivel criar o arquivo de recuperacao. Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		ConOut( STR0033 ) // REPA030: Impossivel criar o arquivo de recuperacao
		WriteLogErr( aReplica, STR0033 )
		IF !lRep030Auto
			MsgInfo( OemToAnsi( STR0033 ) ) // REPA030: Impossivel criar o arquivo de recuperacao
		ENDIF
	ENDIF
	
	FOR nPos := 1 TO LEN( aReplica[ rpINDEXTMP ] )
		IF FILE( aReplica[ rpINDEXTMP ][ nPos ] + OrdBagExt() )
			FERASE( aReplica[ rpINDEXTMP ][ nPos ] + OrdBagExt() )
		ENDIF
	NEXT
	
ELSE
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fecha todos os arquivos e reabre-os de forma compartilhada   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	IF !lRep030Auto
		DBCloseAll()
		OpenFile( SUBSTR( cNumEmp, 1, 2 ) )
	ENDIF
ENDIF

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha o arquivo temporario.                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
IF SELECT("OZ1TRB") > 0
	DBSelectArea("OZ1TRB")
	OZ1TRB->( DBCLoseArea() )
Endif

		
RETURN( Nil )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁCalcCheckSumЁ Autor ЁEdilson Mendes       Ё Data Ё 10/09/96 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Calcula o CheckSum para gravacao                           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CalcCheckSum(ExpC1)                                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpC1 := String para calculo do CheckSum                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё REPA030                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
FUNCTION CalcCheckSum( cGrava )

Local nRetValue := 0
Local nPos

FOR nPos := 1 TO Len( cGrava )
	nRetValue += ASC( SUBSTR( cGrava, nPos, 1 ) )
NEXT

nRetValue -= Int( nRetValue / 255) * 255

RETURN( nRetValue )


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁA030PesqSeqЁ Autor ЁEdilson Mendes        Ё Data Ё 06/09/96 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Determinado forma de grava┤└o para campo data.             Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A030PesqSeq(ExpC1)                                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpD1 := Codigo da filial                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё REPA030                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
STATIC Function A030PesqSeq( cCodFilial, cExtensao )

 Local cSequencia := "01"
 Local cRetValue  := cCodFilial + STRZERO( Day( dDataBase ), 2) + STRZERO( Month( dDataBase ), 2) + cSequencia

 Default cExtensao := ".*"
 
 WHILE FILE( RPMaker(SuperGetMV("MV_DIREXP")) + cRetValue  + cExtensao )
	cSequencia := STRZERO( VAL( cSequencia )+ 1, 2 )
	cRetValue := cCodFilial + STRZERO( Day( dDataBase ), 2) + STRZERO( Month( dDataBase ), 2) + cSequencia
 ENDDO

 RETURN( cRetValue ) 


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё GrvData  Ё Autor ЁHenry Fila             Ё Data Ё 26/08/96 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Determinado forma de grava┤└o para campo data.             Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё GravaData(ExpD1,ExpL1,ExpN1)                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpD1 := Data a ser convertida                             Ё╠╠
╠╠Ё          Ё ExpL1 := Tipo(Se .T. com Barra, se .F., sem Barra          Ё╠╠
╠╠Ё          Ё ExpN1 := Formato (1,2,3)                                   Ё╠╠
╠╠Ё          Ё  Formato 1 := ddmmaa                                       Ё╠╠
╠╠Ё          Ё          2 := mmddaa                                       Ё╠╠
╠╠Ё          Ё          3 := aaddmm                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё BUSA110                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
STATIC Function GrvData( dData, lBarra, nFormato )

Local cSepar
Local dRetValue := dData

dData    := Iif(dData == Nil, dDataBase, dData)
lBarra   := Iif(lBarra == Nil, .T., lBarra)
nFormato := Iif(nFormato == Nil, 1, nFormato)
cSepar   := Iif(lBarra, "/", "")

If lBarra
	Do Case
	Case nFormato == 1
		dRetValue := StrZero(Day(dData),2)+cSepar+StrZero(Month(dData),2)+cSepar+Subs(StrZero(Year(dData),4),3,2)
	Case nFormato == 2
		dRetValue := StrZero(Month(dData),2)+cSepar+StrZero(Day(dData),2)+cSepar+Subs(StrZero(Year(dData),4),3,2)
	OtherWise
		dRetValue := Subs(StrZero(Year(dData),4),3,2)+cSepar+StrZero(Day(dData),2)+cSepar+StrZero(Month(dData),2)
	EndCase
End

RETURN( dRetValue )

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A030MarcaЁ Autor Ё Henry Fila             Ё Data Ё 08/06/98 Ё╠╠
╠╠цддддддддддеддддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Monta regua para indicar que os Pedidos estao sendo marcadosЁ╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ <ExpL1> = Expressao logica indicando chamada pela rotina    Ё╠╠
╠╠Ё          Ё           Automatica.                                       Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё REPA030                                                     Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
STATIC Function A030Marca( lRep030Auto )

DBSelectarea("OZ1")
OZ1->( DBGoTop() )
IIF( lRep030Auto, Nil, ProcRegua( OZ1->( RECCOUNT() ) ) )

WHILE OZ1->( !Eof() )
	IIF( lRep030Auto, Nil, IncProc() )
	
	RecLock( "OZ1",.F.)
	REPLACE OZ1->OZ1_OK WITH cMarca
	MSUnLock()

	OZ1->( DBSkip() )
ENDDO
IF ExistBlock("R030SEL")
	ExecBlock("R030SEL",.F.,.F.)
ENDIF
RETURN( Nil )


/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A030ExpCaЁ Autor Ё Henry Fila             Ё Data Ё 08/06/98 Ё╠╠
╠╠цддддддддддеддддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Exporta Cadastros adicionais                                Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A030ExpCa()                                                 Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                             Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё REPA030                                                     Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
STATIC Function A030ExpCa( aReplica )

Local aStruture

Local nPos
Local nCount
Local nTamanho
Local nPointer
Local lProcessa
Local lPrimeira
Local cAliasAnt   := Alias()
Local nSavReg     := Recno()
Local lExport     := ExistBlock("R030EXP")
Local cArqCad     := ""
Local cMacro
Local nCountRecno := 0
Local aCampos     := {}
Local nPosAlias   := 0
Local lRetValue   := .T.  
Local lGravaArq   := .T.
Local cTemp
Local cFilMat     := SuperGetMV("MV_FILMATR")//Filial Matriz


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё L┬ o Arquivo contendo os Registros dos Arquivos Relacionados Ё
//Ё que devem ser Exportados.                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DBSelectArea("TRB_RELAC")             

IF TRB_RELAC->( DBSeek( STR( aReplica[ rpARQUIVO ][2], 10), .T. ) )
	
	WHILE TRB_RELAC->( !Eof() ) .AND. VAL(TRB_RELAC->ARQTEXTO) == aReplica[ rpARQUIVO ][2] .AND. lGravaArq
		
		lPrimeira := .T.
		
		IF TRB_RELAC->MATRIZ == "S"
			IF ASCAN( aArqMat, TRB_RELAC->ALIAS ) == 0
				AADD( aArqMat, TRB_RELAC->ALIAS )
			ENDIF
		ENDIF
		
		cAlias     := TRB_RELAC->ALIAS
		nTotRegArq := 0
		lFirst     := .T.
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pesquisa o SINDEX p/ obter a Chave de Pesquisa.              Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		IF TRB_RELAC->IMPORT == "C"
			DBSelectArea("SIX")
			SIX->( DBSetOrder(1) )
			IF SIX->( MsSeek( cAlias + TRB_RELAC->NUMCHA ) )
				IF !EMPTY( TRB_RELAC->NICKCHA) .And. SIX->NICKNAME != TRB_RELAC->NICKCHA
					SIX->( MsSeek( cAlias, .T.) )
					WHILE SIX->( !EOF() ) .And. SIX->INDICE == cAlias
						IF SIX->NICKNAME == TRB_RELAC->NICKCHA
							Exit
						ENDIF
						SIX->( DBSkip() )
					ENDDO
				ENDIF
			ENDIF
		ENDIF
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se Altera o Codigo da Filial.                       Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		IF TRB_RELAC->ALTFIL == "S"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pesquisa o Arquivo SX2 (Cadastros).                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			DBSelectArea("SX2")
			SX2->( DBSetOrder(1) )
			SX2->( MsSeek( cAlias ) )
			
			lAltFil := IIF( Found() .And. SX2->X2_MODO == "E", .T., .F.)
		ELSE
			lAltFil := .F.
		ENDIF
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Quebra por Numero do Arquivo Texto e Alias do Arquivo Relacionado. Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		DBSelectArea("TRB_RELAC")
		
		IIF( lRep030Auto, Nil, ProcRegua( TRB_RELAC->( RecCount() ) ) )
		
		WHILE TRB_RELAC->( !Eof() ) .And. ;
			VAL(TRB_RELAC->ARQTEXTO) == aReplica[ rpARQUIVO ][2] .And. ;
			TRB_RELAC->ALIAS == cAlias .AND. lGravaArq
			
			nCountRecno := 0
			
			BEGIN TRANSACTION
			WHILE nCountRecno <= aReplica[ rpTRANSACAO ] .AND. TRB_RELAC->( !EOF() ) .AND. ;
				VAL(TRB_RELAC->ARQTEXTO) == aReplica[ rpARQUIVO ][2] .AND. TRB_RELAC->ALIAS == cAlias .AND. lGravaArq
				
				lProcessa := .T.
				
				IIF( lRep030Auto, Nil, IncProc( OemToAnsi( STR0022 ) + TRB_RELAC->ALIAS ) )
								cAlias  := TRB_RELAC->ALIAS
				cArqCad := TRB_RELAC->NOMEARQ
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Posiciona o Registro ┘ ser Exportado.                        Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				DBSelectArea(cAlias)
				(cAlias)->(DBGoto( VAL( TRB_RELAC->RECNO ) ) )
				
				IF !EMPTY(TRB_RELAC->VALIDA)
					cMacro    := OZ1TRB->OZ1_VALIDA
					lProcessa := &(cMacro)
				ENDIF
				
				IF lProcessa
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁVariaveis que indicam o arquivo que esta sendo exportado e    Ё
					//Ёa quem pertence os dados                                      Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					DBSelectArea("SX3")
					SX3->( DBSetOrder(1) )
					SX3->( MsSeek( cAlias ) )
					
					aCampos   := {}
					aStruture := {}
					
					WHILE SX3->( !Eof() ) .And. SX3->X3_ARQUIVO == cAlias
						
						IF ( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_USERLGI" ) .And.;
							( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_USERLGA" ) .And.;
							( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_MSIMP" ) .And.;
							( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_MSRESP" ) .And.;
							( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_MSEXP" ) .And.;
							( SX3->X3_CONTEXT != "V" ) .And. ( SX3->X3_TIPO != "M" )
							
							AADD( aStruture, { SX3->X3_CAMPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_TIPO } )
							
							If ( nPosAlias := aScan(aCampos, { |x| x[01] == cAlias }) ) == 0
								aAdd(aCampos, { cAlias, 1 })
							Else
								aCampos[ nPosAlias ][02]++
							EndIf
							
						ENDIF
						
						SX3->( DBSkip() )
					ENDDO
					
					IF lFirst
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Grava o Header do arquivo H+Alias()                          Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						cGrava := "H" + cAlias
						
						IF !lOnlyMat
							IF FWRITE( aReplica[ rpARQUIVO ][2], cGrava, LEN( cGrava ) ) < LEN( cGrava )
								ConOut( STR0040 + aReplica[ rpARQUIVO ][1] )
								IF !lRep030Auto
									MsgInfo( OemToAnsi( STR0040 + aReplica[ rpARQUIVO ][1] )  )// "REPA030: Nao foi possivel gravar o arquivo "
								ENDIF
								lGravaArq := .F.
							ENDIF
						ENDIF
						
						IF TRB_RELAC->MATRIZ == "S" .AND. ASCAN( aArqMat, TRB_RELAC->ALIAS ) != 0
							IF FWRITE( aReplica[ rpMATRIZ ][2], cGrava, LEN( cGrava ) ) < LEN( cGrava )
								ConOut( STR0040 + aReplica[ rpMATRIZ ][1] )
								IF !lRep030Auto
									MsgInfo( OemToAnsi( STR0040 + aReplica[ rpMATRIZ ][1] ) ) // "REPA030: Nao foi possivel gravar o arquivo "
								ENDIF
								lGravaArq := .F.
							ENDIF
						ENDIF
						
					ENDIF
					
					IF lGravaArq
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Grava o primeiro byte do registro com D indicando que o mesmoЁ
						//Ё 	esta deletado, e A indica uma Inclusao/Alteracao           Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						IF (cAlias)->( Deleted() )
							cGrava    := "D"
							cGravaMat := "D"
						ELSE
							cGrava    := "A"
							cGravaMat := "A"
						ENDIF
						
						cConteudo := ""
						
						DBSelectArea(cAlias)
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Monta uma String (cGrava) com todos os dados do registro     Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						FOR nPos := 1 TO LEN( aStruture )
							cCampo    := aStruture[ nPos ][1]
							uConteudo := Eval( FieldBlock(cCampo) )
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Verifica se ┌ o Campo Filial.                                Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							If ALLTRIM( SUBSTR( cCampo, AT( "_", cCampo ), LEN( cCampo ) ) ) == "_FILIAL"
								cConteudo := IIF( lAltFil, TRB_RELAC->FILIAL  , uConteudo )
								cContMat  := IIF( lAltFil, cFilMat            , uConteudo )
							Else
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		 						//Ё Implementado pesquisa pelo aStruture, para evitar consultas  Ё
	 							//Ё ao SX3                                                       Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								IF     VALTYPE( uConteudo ) == "D"
									cConteudo := GrvData( uConteudo, .T.)
								ELSEIF VALTYPE( uConteudo ) == "N"
									// Para os campos que possuem 9 casas decimais, o
									// sistema estava arredondando para 8 casas, nao
									// obedecendo o comando STR, por isso utilizou TRANSFORM.
									IF aStruture[ nPos ][3] == 9
										cMascara := '@r '
										nTamIni  := aStruture[ nPos ][2] - aStruture[ nPos ][3]- 1
										FOR nCount := 1 TO nTamIni
											cMascara += '9'
										NEXT
										cMascara += '.999999999'
										cConteudo := TRANSFORM( uConteudo, cMascara)
									ELSE
										cConteudo := STR( uConteudo, aStruture[ nPos ][2], aStruture[ nPos ][3])
									ENDIF
								ELSEIF ValType( uConteudo ) == "L"
									cConteudo := IIF( uConteudo, "T", "F")
								ELSEIF aStruture[ nPos ][4] == "M"
										cConteudo := ""
								ELSE
									cConteudo := uConteudo
								ENDIF
							ENDIF
							
							cGrava += cConteudo
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Verifica se ┌ o Campo Filial p/ Gravar a Filial no Arquivo   Ё
							//Ё Texto da Matriz. Isso ┌ necess═rio porque o Codigo da Filial Ё
							//Ё da Empresa Matriz pode ser diferente.                        Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							IF ALLTRIM( SUBSTR( cCampo, AT( "_", cCampo ), LEN( cCampo ) ) ) == "_FILIAL"
								cGravaMat := cGravaMat + cContMat
							ELSE
								cGravaMat := cGravaMat + cConteudo
							ENDIF
						NEXT
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Acrescenta a Chave de Pesquisa.                              Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						IF TRB_RELAC->IMPORT == "C"
							DBSelectArea("SIX")
							SIX->( DBSetOrder(1) )
							IF SIX->( MsSeek( cAlias + TRB_RELAC->NUMCHA) )
								If !EMPTY(TRB_RELAC->NICKCHA) .And. SIX->NICKNAME != TRB_RELAC->NICKCHA
									SIX->( MsSeek( cAlias, .T.) )
									WHILE SIX->( !EOF() ) .And. SIX->INDICE == cAlias
										IF SIX->NICKNAME == TRB_RELAC->NICKCHA
											Exit
										ENDIF
										SIX->( DBSkip() )
									ENDDO
								ENDIF
							ENDIF   
						                  
							DBSelectArea(cAlias)
							
						  	IF cAlias != "SM2"
								cChaveP := IIF( EMPTY(SIX->CHAVE), "", &(SIX->CHAVE))
							ELSE
								cChaveP := IIF( EMPTY(SIX->CHAVE), "", DTOS(&(SIX->CHAVE)))
							ENDIF
							
							IF lAltFil
								cChaveP := TRB_RELAC->FILIAL + SUBSTR(cChaveP,3,LEN(cChaveP))
							ENDIF
							cGrava     := cGrava    + cChaveP
							cGravaMat  := cGravaMat + cChaveP
						ENDIF
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Calculo do Check Sum ( Somatoria do valor do Caracter )      Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						cGrava += STRZERO( CalcCheckSum( cGrava ), 3 )
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Calculo do Check Sum ( Somatoria do valor do Caracter ) p/ o Ё
						//Ё Arquivo Texto da Matriz.                                     Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						cGravaMat += STRZERO( CalcCheckSum( cGravaMat ), 3 )
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Grava no Header o tamanho da linha do alias que esta sendo   Ё
						//Ё exportado , o numero de linhas que vai ser exportado         Ё
						//Ё e o numero de campos que esta sendo exportado, o tipo de impoЁ
						//Ё tacao e o numero do sindex                                   Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						IF lFirst
							nTamanho := LEN( cGrava )- 1
							
							nCpoChav := 0
							IF TRB_RELAC->IMPORT == "C"
								nCpoChav := 1
							ENDIF
							
							nPosAlias := aScan(aCampos, { |x| x[01] == cAlias })
							
							IF !lOnlyMat
								cTemp := STRZERO( LEN( cGrava )+ 2, 4)
								cTemp += STRZERO( nTotRegArq, 4)
								cTemp += STRZERO( aCampos[ nPosAlias ][02] + nCpoChav, 3)
								cTemp += TRB_RELAC->IMPORT
								cTemp += TRB_RELAC->NUMCHA
								cTemp += CHR(13) + CHR(10)
								
								IF FWRITE( aReplica[ rpARQUIVO ][2], cTemp, LEN( cTemp ) ) < LEN( cTemp )
									ConOut( STR0040 + aReplica[ rpARQUIVO ][1] )
									IF !lRep030Auto
										MsgInfo( OemToAnsi( STR0040 + aReplica[ rpARQUIVO ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
									ENDIF
									lGravaArq := .F.
								ENDIF
							ENDIF
							
							IF TRB_RELAC->MATRIZ == "S" .AND. ASCAN( aArqMat, TRB_RELAC->ALIAS ) != 0
								cTemp := STRZERO( LEN( cGrava )+ 2, 4)
								cTemp += STRZERO( nTotRegArq, 4)
								cTemp += STRZERO( aCampos[nPosAlias][02] + nCpoChav, 3)
								cTemp += TRB_RELAC->IMPORT
								cTemp += TRB_RELAC->NUMCHA
								cTemp += CHR(13) + CHR(10)
								
								IF FWRITE( aReplica[ rpMATRIZ ][2], cTemp, LEN( cTemp ) ) < LEN( cTemp )
									ConOut( STR0040 + aReplica[ rpMATRIZ ][1] )
									IF !lRep030Auto
										MsgInfo( OemToAnsi( STR0040 + aReplica[ rpMATRIZ ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
									ENDIF
									lGravaArq := .F.
								ENDIF
								
							ENDIF
							
							nTotRegArq := 0
							
							DBSelectArea("SX3")
							SX3->( DBSetOrder(1) )
							SX3->( MsSeek( cAlias ) )
							nRegSX3 := SX3->( Recno() )
							nPosInicial := 2
							
							WHILE SX3->( !EOF() ) .And. SX3->X3_ARQUIVO == cAlias
								
								IF ( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_USERLGI" ) .And.;
									( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_USERLGA" ) .And.;
									( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_MSIMP" ) .And.;
									( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_MSRESP" ) .And.;
									( ALLTRIM( SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), LEN( SX3->X3_CAMPO ) ) ) != "_MSEXP" ) .And.;
									( SX3->X3_CONTEXT != "V" ) .And. ( SX3->X3_TIPO != "M" )
									
									IF !lOnlyMat
										cTemp := "X"
										cTemp += SX3->X3_CAMPO
										cTemp += STR( SX3->X3_TAMANHO, 3)
										cTemp += STRZERO( nPosInicial, 6)
										cTemp += CHR(13) + CHR(10)
										
										IF FWRITE( aReplica[ rpARQUIVO ][2], cTemp, LEN( cTemp ) ) < LEN( cTemp )
											ConOut( STR0040 + aReplica[ rpARQUIVO ][1] )
											IF !lRep030Auto
												MsgInfo( OemToAnsi( STR0040 + aReplica[ rpARQUIVO ][1] ) ) // "REPA030: Nao foi possivel gravar o arquivo "
											ENDIF
											lGravaArq := .F.
										ENDIF
									ENDIF
									
									IF TRB_RELAC->MATRIZ == "S" .AND. ASCAN( aArqMat, TRB_RELAC->ALIAS ) != 0
										
										cTemp := "X"
										cTemp += SX3->X3_CAMPO
										cTemp += STR( SX3->X3_TAMANHO, 3)
										cTemp += STRZERO( nPosInicial, 6)
										cTemp += CHR(13) + CHR(10)
										
										IF FWRITE( aReplica[ rpMATRIZ ][2], cTemp, LEN( cTemp ) ) < LEN( cTemp )
											ConOut( STR0040 + aReplica[ rpMATRIZ ][1] )
											IF !lRep030Auto
												MsgInfo( OemToAnsi( STR0040 + aReplica[ rpMATRIZ ][1] ) ) // "REPA030: Nao foi possivel gravar o arquivo "
											ENDIF
											lGravaArq := .F.
										ENDIF
										
									ENDIF
									
									nPosInicial += SX3->X3_TAMANHO
									
								ENDIF
								
								SX3->( DBSkip() )
							ENDDO
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Acrescenta a Chave de Pesquisa.                              Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							IF TRB_RELAC->IMPORT == "C"
								If !lOnlyMat
									cTemp := "X"
									cTemp += "CHAVE     "
									cTemp += STR( Len( cChaveP ),3)
									cTemp += STRZERO( nPosInicial, 6)
									cTemp += CHR(13) + CHR(10)
									
									IF FWRITE( aReplica[ rpARQUIVO ][2], cTemp, LEN( cTemp ) ) < LEN( cTemp )
										ConOut( STR0040 + aReplica[ rpARQUIVO ][1] )
										IF !lRep030Auto
											MsgInfo( OemToAnsi( STR0040 + aReplica[ rpARQUIVO ][1] ) ) // "REPA030: Nao foi possivel gravar o arquivo "
										ENDIF
										lGravaArq := .F.
									ENDIF
									
								ENDIF
								
								IF TRB_RELAC->MATRIZ == "S" .AND. ASCAN( aArqMat, TRB_RELAC->ALIAS ) != 0
									cTemp := "X"
									cTemp += "CHAVE     "
									cTemp += STR( Len( cChaveP ),3)
									cTemp += STRZERO( nPosInicial, 6)
									cTemp += CHR(13) + CHR(10)
									
									IF FWRITE( aReplica[ rpMATRIZ ][2], cTemp, LEN( cTemp ) ) < LEN( cTemp )
										ConOut( STR0040 + aReplica[ rpMATRIZ ][1] )
										IF !lRep030Auto
											MsgInfo( OemToAnsi( STR0040 + aReplica[ rpMATRIZ ][1] ) ) // "REPA030: Nao foi possivel gravar o arquivo "
										ENDIF
										lGravaArq := .F.
									ENDIF
									
								ENDIF
								
								nPosInicial += LEN( cChaveP )
							ENDIF
							
							lFirst := .F.
						ENDIF
						
						cGrava    += CHR(13) + CHR(10)
						cGravaMat += CHR(13) + CHR(10)
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Grava linha de itens                                         Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						IF !lOnlyMat
							
							IF FWRITE( aReplica[ rpARQUIVO ][2], cGrava, LEN( cGrava ) ) < LEN( cGrava )
								ConOut( STR0040 + aReplica[ rpARQUIVO ][1] )
								IF !lRep030Auto
									MsgInfo( OemToAnsi( STR0040 + aReplica[ rpARQUIVO ][1] ) ) // "REPA030: Nao foi possivel gravar o arquivo "
								ENDIF
								lGravaArq := .F.
							ENDIF
							
						ENDIF
						
						IF TRB_RELAC->MATRIZ == "S" .AND. ASCAN( aArqMat, TRB_RELAC->ALIAS ) != 0
							
							IF FWRITE( aReplica[ rpMATRIZ ][2], cGravaMat, LEN( cGravaMat ) ) < LEN( cGravaMat )
								ConOut( STR0040 + aReplica[ rpMATRIZ ][1] )
								IF !lRep030Auto
									MsgInfo( OemToAnsi( STR0040 + aReplica[ rpMATRIZ ][1] ) ) // "REPA030: Nao foi possivel gravar o arquivo "
								ENDIF
								lGravaArq := .F.
							ENDIF
							
						ENDIF
						                                                           
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Caso a informacao nao foi gerada em arquivo nao atualiza o banco. Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						IF lGravaArq
							
							
							DBSelectArea("SX3")
							SX3->( DBSetOrder(1) )
							SX3->( MsSeek(cAlias) )
							
							IF AT( "_", SX3->X3_CAMPO ) > 0
								cCampoLGA :=  LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO )-1 ) + "_USERLGA"
								cCampoLGI :=  LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO )-1 ) + "_USERLGI"
								cCampoExp :=  LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO )-1 ) + "_MSEXP"
							ENDIF
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Verifica se deve ser alterado o responsavel pelo registro    Ё
							//Ё Quando o campo _MSRESP esta com "N", significa que o registroЁ
							//Ё nao vai poder sofrer alteracoes                              Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							IF TRB_RELAC->RESP == "S"
								IF SUBSTR( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ), 1 ) == "_"
									cMSResp := LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO )-1 ) + "_MSRESP"
								ENDIF
								RecLock(cAlias,.F.)
								REPLACE &(cMSResp) WITH "N"
								MSUnLock()
							ENDIF
							
							RecLock(cAlias,.F.)      
							REPLACE &(cCampoExp) WITH LEFT( DTOC( dDataBase ),6) + RIGHT( DTOC( dDataBase ),2)
							MSUnLock()
							
						ENDIF
						
						IF lExport
							ExecBlock("R030EXP",.F.,.F.,{ cAlias, OZ1->OZ1_CONTROL } )
						ENDIF
						
					ENDIF
					
				ENDIF
				
				TRB_RELAC->( DBSkip() )
				
				nCountRecno++
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Grava nome do arquivo de exportacao no log.                  Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				IF lPrimeira
					
					IF !lOnlyMat
						cGravLog := "A" + cArqCad + CHR(13) + CHR(10)
						IF FWRITE( nHdlLog, cGravLog, LEN( cGravLog ) ) < LEN( cGravLog )
							ConOut( STR0040 + cArqLog )
							IF !lRep030Auto
								MsgInfo( OemToAnsi( STR0040 + cArqLog ) )//"REPA030: Nao foi possivel gravar o arquivo "
							ENDIF
							lGravaArq := .F.
						ENDIF
					ENDIF
					
					IF TRB_RELAC->MATRIZ == "S" .AND. ( nPointer := ASCAN( aArqMat, TRB_RELAC->ALIAS ) ) > 0
						cGravLog := "A" + aArqMat[ nPointer ] + CHR(13) + CHR(10)
						IF FWRITE( nHdlLog, cGravLog, LEN( cGravLog ) ) < LEN( cGravLog )
							ConOut( STR0040 + cArqLog )
							IF !lRep030Auto
								MsgInfo( OemToAnsi( STR0040 + cArqLog ) )//"REPA030: Nao foi possivel gravar o arquivo "
							ENDIF
							lGravaArq := .F.
						ENDIF
					ENDIF
					lPrimeira := .F.
				ENDIF
				
			ENDDO
			END TRANSACTION
			
		ENDDO
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Gravacao de final do arquivo para tratamento de transacao.   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		IF nCountRecno != 0
			
			cGrava := "F" + SPACE( nTamanho ) + CHR(13) + CHR(10)
			
			IF !lOnlyMat
				IF FWRITE( aReplica[ rpARQUIVO ][2], cGrava, LEN( cGrava ) ) < LEN( cGrava )
					ConOut( STR0040 + aReplica[ rpARQUIVO ][1] )
					IF !lRep030Auto
						MsgInfo( OemToAnsi( STR0040 + aReplica[ rpARQUIVO ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
					ENDIF
					lGravaArq := .F.
				ENDIF
			ENDIF
			
			IF TRB_RELAC->MATRIZ == "S" .AND. ASCAN( aArqMat, TRB_RELAC->ALIAS ) != 0
				IF FWRITE( aReplica[ rpMATRIZ ][2], cGrava, LEN( cGrava ) ) < LEN( cGrava )
					ConOut( STR0040 + aReplica[ rpMATRIZ ][1] )
					IF !lRep030Auto
						MsgInfo( OemToAnsi( STR0040 + aReplica[ rpMATRIZ ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
					ENDIF
					lGravaArq := .F.
				ENDIF
			ENDIF
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Como a gravacao foi finalizada, no proximo registro a ser    Ё
			//Ё gravado, ser═ gravado tambem o cabecalho.                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			lFirst := .T.
			cGrava := ""
		ENDIF
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Gravacao do arquivo de log da transacao.         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддды
		cGravLog := "OK" + STR( nCountRecno,4) + " - " + cAlias + CHR(13) + CHR(10)
		IF FWRITE( nHdlLog, cGravLog, LEN( cGravLog ) ) < LEN( cGravLog )
			ConOut( STR0040 + cArqLog )
			IF !lRep030Auto
				MsgInfo( OemToAnsi( STR0040 + cArqLog ) )//"REPA030: Nao foi possivel gravar o arquivo "
			ENDIF
			lGravaArq := .F.
		ENDIF
		
		IF !lFirst
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Grava o Footer do arquivo                                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			IF !EMPTY( cGrava )
				cGrava := "F" + SPACE( nTamanho ) + CHR(13) + CHR(10)
				
				IF !lOnlyMat
					IF FWRITE( aReplica[ rpARQUIVO ][2], cGrava, LEN( cGrava ) ) < LEN( cGrava )
						ConOut( STR0040 + aReplica[ rpARQUIVO ][1] )
						IF !lRep030Auto
							MsgInfo( OemToAnsi( STR0040 + aReplica[ rpARQUIVO ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
						ENDIF
						lGravaArq := .F.
					ENDIF
				ENDIF
				
				IF TRB_RELAC->MATRIZ == "S" .AND. ASCAN( aArqMat, TRB_RELAC->ALIAS ) != 0
					IF FWRITE( aReplica[ rpMATRIZ ][2], cGrava, LEN( cGrava ) ) < LEN( cGrava )
						ConOut( STR0040 + aReplica[ rpMATRIZ ][1] )
						IF !lRep030Auto
							MsgInfo( OemToAnsi( STR0040 + aReplica[ rpMATRIZ ][1] ) )//"REPA030: Nao foi possivel gravar o arquivo "
						ENDIF
						lGravaArq := .F.
					ENDIF
				ENDIF
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Gravacao do arquivo de log da transacao.         Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддды
				cGravLog := "FIM" + CHR(13) + CHR(10)
				IF FWRITE( nHdlLog, cGravLog, LEN( cGravLog ) ) < LEN( cGravLog )
					ConOut( STR0040 + cArqLog )
					IF !lRep030Auto
						MsgInfo( OemToAnsi( STR0040 + cArqLog ) )//"REPA030: Nao foi possivel gravar o arquivo "
					ENDIF
					lGravaArq := .F.
				ENDIF
			ENDIF
			
		ENDIF
		
		DBSelectArea("TRB_RELAC")
		
	ENDDO
	
ENDIF

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorna o alias corrente do processamento.                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DBSelectarea( cAliasAnt )
DBGoto( nSavReg )

RETURN( lRetValue )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁRA030VerX6Ё AutoraЁ Elizabeth A.E.Tamaoki Ё Data Ё 22/06/99 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Verifica se o parametro esta cadastrado.                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ExpC1 := RA030VerX6(ExpC2)                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpC1 - retorna o conteudo do parametro                    Ё╠╠
╠╠Ё          Ё ExpC2 - parametro a ser procurado                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё REPA030, REPA050                                           Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
FUNCTION RA030VerX6( cParamet )
Local xRetValue := ""
Local aArea     := GetArea()  
Local nTamFil   := Len(xFilial("SX6"))

DBSelectArea("SX6")
SX6->( DBSetOrder(1) )
IF SX6->( MsSeek( cFilAnt + cParamet ) ) .OR. SX6->( MsSeek( Space(nTamFil) + cParamet ) )
	IF SX6->X6_TIPO = "C"
		xRetValue := ALLTRIM( SX6->X6_CONTEUD )
	ELSEIF SX6->X6_TIPO = "N"
		xRetValue := VAL( ALLTRIM( SX6->X6_CONTEUD ) )
	ELSEIF SX6->X6_TIPO = "L"
		xRetValue := IIF( ALLTRIM( SX6->X6_CONTEUD ) == "F", .F., .T. )
	ELSEIF SX6->X6_TIPO = "D"
		xRetValue := CTOD( ALLTRIM( SX6->X6_CONTEUD ) )
	ENDIF
ENDIF

RestArea( aArea )

RETURN( xRetValue )


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁRA030RollBЁ AutoraЁ Elizabeth A.E.Tamaoki Ё Data Ё 11/06/99 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё RollBack do arq. texto da exportacao que teve interrupcao. Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё RA030RollB()                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Repa030                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
STATIC Function RA030RollB()
       
Local nInd
Local nI
Local nAux

Local aNomeArq := {}
Local nCampos  := 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAbri o arquivo a ser Importado                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nHdlLog := FOpen(cArqLog)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁVerifica o tamanho total do arquivo                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nTotal  := FSeek(nHdlLog,0,2)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁPosiciona o arquivo no inicio                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
FSeek(nHdlLog,0,0)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Le os nomes de arquivos gerados na replica e ate qual regis- Ё
//Ё tro esta OK.                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aNomeArq := {}
nRegisOK := 0
nLinTot := 0
nTotReg := 0
aArqOK := {}
lFim := .T.
cAliasExp := ""
lApaga := .F.

While nLinTot < nTotal
	xBuffer := Space(1)
	FRead(nHdlLog,@xBuffer,1)
	nLinTot += 1
	
	If xBuffer == "A"
		If lApaga
			aNomeArq := {}
			lApaga := .F.
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё xBuffer == A, nome do arquivo de exportacao.                 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cNomArq := ""
		While xBuffer != Chr(13) .And. xBuffer != Chr(10)
			xBuffer := " "
			FRead(nHdlLog,@xBuffer,1)
			If xBuffer != Chr(13) .And. xBuffer != Chr(10)
				cNomArq += xBuffer
			Endif
			nLinTot++
		End
		Aadd( aNomeArq, AllTrim(cNomArq) )   // Nome do arquivo
	ElseIf xBuffer == "O"
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё xBuffer == O, numero de registros OK e o alias.              Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		xBuffer := Space(13)
		FRead(nHdlLog,@xBuffer,13)
		nRegisOK := Val(Substr(xBuffer,2,4))
		nLinTot += 13
		cAliasExp := Substr(xBuffer,9,3)
		
		lFim := .F.
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё aArqOK - nome do arquivo, alias e numero de registros OK.    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For nAux := 1 To Len(aNomeArq)
			Aadd( aArqOK, { aNomeArq[nAux], cAliasExp, nRegisOK, StrZero(nLinTot,6) } )
			nTotReg += nRegisOK
		Next
		
		lApaga := .T.
		nRegisOK := 0
		lFim := .T.
	Endif
End

If !lFim
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё aArqOK - nome do arquivo, alias e numero de registros OK.    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nAux := 1 To Len(aNomeArq)
		Aadd( aArqOK, { aNomeArq[nAux], cAliasExp, nRegisOK, StrZero(nLinTot,6) } )
		nTotReg += nRegisOK
	Next
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Le os nomes de arquivos gerados na replica e ate qual regis- Ё
//Ё tro esta OK.                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
// regrava o arquivo de exportacao da replica, somente com as informacoes
// que estao OK.

ASort( aArqOK,,,{ | x, y | x[1]+x[4] < y[1]+y[4] } )
cArqExp := ""
nLinTot := 0
xBuffer := " "
nHdlArq := 0
nHdlNew := 0

ProcRegua(nTotReg)

For nInd := 1 To Len( aArqOK )
	
	cAlias := aArqOK[nInd,2]
	nRegOK := aArqOK[nInd,3]

	If cArqExp != aArqOK[nInd,1]
		If cArqExp != ""
			FClose(nHdlArq)
			FClose(nHdlNew)
			
			FErase(cArquivo)
		Endif
		
		cArqExp := aArqOK[nInd,1]
		cArquivo := RPMaker(SuperGetMV("MV_DIREXP")) + cArqExp
		cArqNovo := RPMaker(SuperGetMV("MV_DIREXP")) + Substr(cArqExp,1,2) + "ROLLBK" + Substr(cArqExp,9,4)

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Cria o novo arquivo.                                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nHdlNew := FCreate( cArqNovo, FC_NORMAL )
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Abre o arquivo a ser re-gravado.                             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nHdlArq := FOpen(cArquivo)
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁVerifica o tamanho total do arquivo                           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nTotal := FSeek(nHdlArq,0,2)
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁPosiciona o arquivo no inicio                                 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		FSeek(nHdlArq,0,0)
	Endif
	
	While nLinTot < nTotal
		IncProc()

		xBuffer := Space(19)
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Determina o tamanho de cada linha                            Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		FRead(nHdlArq,@xBuffer,19)
	
		nTamLinha := Val(Subs(xBuffer,5,4))
		cAlias    := Subs(xBuffer,2,3)
		nLinTot   := nTamLinha+19
		nCampos   := Subs(xBuffer,13,3)
		nRegArq   := Subs(xBuffer,9,4)
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Grava o novo arquivo.                                        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Fwrite(nHdlNew,xBuffer)

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Le as linhas que indicam quais campos foram importados e a   Ё
		//Ё ordem para importacao                                        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For nI:= 1 to Val(nCampos)
			xBuffer := Space(22)
			FRead(nHdlArq,@xBuffer,22)
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Grava o novo arquivo.                                        Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Fwrite(nHdlNew,xBuffer)
			nLinTot     += 22
		Next nI

		For nI := 1 To nRegOK
			IncProc()
			nLinTot += nTamLinha
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Le o arquivo,joga no xBuffer, de quanto em quanto esta lendo Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			xBuffer := Space(nTamLinha)
			FRead(nHdlArq,@xBuffer,nTamLinha)
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Grava o novo arquivo.                                        Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Fwrite(nHdlNew,xBuffer)
		Next
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Le o arquivo,joga no xBuffer, de quanto em quanto esta lendo Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		xBuffer := Space(1)
		FRead(nHdlArq,@xBuffer,1)
		
		If xBuffer == "F"
			xBuffer := Space(nTamLinha-1)
			FRead(nHdlArq,@xBuffer,nTamLinha-1)
		Else
			xBuffer := Space(nTamLinha - 3) + Chr(13) + Chr(10)
		Endif
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Grava o novo arquivo.                                        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Fwrite(nHdlNew,"F"+xBuffer)

		FClose(nHdlArq)
		FClose(nHdlNew)

		Exit
	End
Next

FClose(nHdlArq)
FClose(nHdlNew)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Renomeia os arquivos ROLLBK para os originais.               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nInd := 1 To Len( aArqOK )
	
	cArqExp  := aArqOK[nInd,1]
	cArqNovo := RPMaker(SuperGetMV("MV_DIREXP")) + Substr(cArqExp,1,2) + "ROLLBK" + Substr(cArqExp,9,4)

	If File(cArqNovo)
		cArquivo := RPMaker(SuperGetMV("MV_DIREXP")) + AllTrim(cArqExp)
		COPY FILE &cArqNovo TO &cArquivo
		FErase(cArqNovo)
	EndIf
Next

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Apaga o arquivo de log de transacao.                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
FClose(nHdlLog)
IF FILE(cArqLog)
	FERASE( cArqLog )
ENDIF

Return( Nil )


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё RA030OpenЁ AutoraЁ Elizabeth A.E.Tamaoki Ё Data Ё 02/07/00 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Determina os alias de arquivo a serem abertos.             Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё RA030Open(cCodEmp,cCodFilial)                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Repa030                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
FUNCTION RA030Open( cCodEmp, cCodFilial )
Local aRetValue := {}

DBSelectArea("OZ1")
OZ1->( DBGoTop() )
WHILE OZ1->( !Eof() )
	IF ASCAN( aRetValue, { |x| x == OZ1->OZ1_ALIAS } ) == 0
		AADD( aRetValue, OZ1->OZ1_ALIAS )
	ENDIF
	OZ1->( DBSkip() )
ENDDO

DBSelectArea("OZ2")
OZ2->( DBGoTop() )
WHILE OZ2->( !Eof() )
	IF ASCAN( aRetValue, { |x| x == OZ2->OZ2_CADAST } ) == 0
		AADD( aRetValue, OZ2->OZ2_CADAST )
	ENDIF
	OZ2->( DBSkip() )
ENDDO

RETURN( aRetValue )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё RA030CriaЁ AutoraЁ Edilson Mendes        Ё Data Ё 11/03/03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Cria o vetor aReplica.                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё RA030Cria                                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Repa030                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
STATIC Function RA030Cria()

Local aRetValue := {}

AADD( aRetValue, ""            )  // Alias
AADD( aRetValue, ""            )  // Buffer
AADD( aRetValue, 0             )  // Numero de Registros
AADD( aRetValue, {}            )  // Indice temporario
AADD( aRetValue, 0             )  // Numero de Transacoes
AADD( aRetValue, { "", 0 }     ) // Nome do Arquivo e Handle
AADD( aRetValue, { "", 0, "" } )  // Nome do Arquivo, Handle e Codigo do CR
AADD( aRetValue, { "", 0 }     )  // Nome do arquivo de Log e Handle
AADD( aRetValue, { "", 0 }     )  // Nome do arquivo de Erro e Handle

Return( aRetValue )

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё WriteLog Ё Autor Ё Cesar Eduardo Valadao Ё Data Ё02/05/2002Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Exibe e Grava o Log das Consistencias.                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё FrontLoja                                                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function WriteLogErr( aReplica, cString )
Local cBuffer := MemoRead( "LJGRV" + cFilAnt + ".ERR")
Local cError  := STR0030 + cEmpAnt + STR0031 + cFilAnt + "  " + DTOC( dDataBase ) + "  " + Time() + Chr(10) + cString + Chr(10)  // "Empresa:" ### " Filial:"

MemoWrite( "LJGRV" + cFilAnt + ".ERR", cError + REPLICATE( "*", 40) + Chr(10) + Chr(10) + cBuffer )
ConOut( REPLICATE( "*", 40 ) +Chr(10) + Chr(10) + cError )

RETURN( Nil )



/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁRA030Mrk  ╨Autor  ЁFernando Salvatori  ╨ Data Ё  19/08/03   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё MarkBrowse                                                 ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё REPA030                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function RA030Mrk()

If IsMark("OZ1_OK",cMarca)
	dbSelectArea("OZ1")
	RecLock("OZ1",.F.)
	Replace OZ1_OK With Space( 2 )
	MsUnLock()
Else
	dbSelectArea("OZ1")
	RecLock("OZ1",.F.)
	Replace OZ1_OK With cMarca
	MsUnLock()
EndIf

Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁRA030MrkAl╨Autor  ЁFernando Salvatori  ╨ Data Ё  19/08/03   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Mark Browser All                                           ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё REPA030                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function RA030MrkAll()
Local nRecno := Recno()

CursorWait()

dbSelectArea("OZ1")
dbGotop()
Do While !Eof()
	RecLock( "OZ1" , .F. )
	Replace OZ1_OK With IIf( Empty( OZ1_OK ), cMarca, Space( 2 ) )
	MsUnlock()
	dbSkip()
EndDo
dbGoto(nRecno)

CursorArrow()

Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁRPMaker   ╨Autor  ЁMarcos Alves        ╨ Data Ё  28/01/04   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Verifica se os diretorios do caminho existe, senao cria e  ╨╠╠
╠╠╨          Ё retorna o caminho                                          ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё REPA030                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static function RPMaker( cPath )

Local aDir
Local cDrive
Local nPos
Local cRetValue := cPath

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verificando se no path tem unidade de drive.                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
IF SUBSTR( cPath, 2, 2) == ":\"

	cDrive    := LEFT( cPath, 2 )
	cRetValue := ALLTRIM( SUBSTR( cPath, 3 ) )
	cRetValue += IIF( RIGHT( cRetValue, 1 ) != "\", "\", "" )
	nPos      := AT( "\", cRetValue )

	WHILE (nPos++) <= LEN( cRetValue )
		IF SUBSTR( cRetValue, nPos, 1) == "\"
			IF LEN( aDir := DIRECTORY( LEFT( cRetValue, nPos -1 ), "D" ) ) == 0
				MakeDir( cDrive + LEFT( cRetValue, nPos ) )
			ENDIF
		ENDIF
		
	ENDDO
	
	cRetValue := cDrive + LEFT( cRetValue, nPos )
	
ELSEIF LEFT( cPath, 1 ) != "\"

	cRetValue := ALLTRIM( SUBSTR( cPath, AT( "\", cPath ), LEN( cPath )  ) )
	cRetValue += IIF( RIGHT( cRetValue, 1 ) != "\", "\", "" )
	nPos      := AT( "\", cRetValue ) - 1

	WHILE (nPos++) <= LEN( cRetValue )
		IF SUBSTR( cRetValue, nPos, 1) == "\"
			IF LEN( aDir := DIRECTORY( LEFT( cRetValue, nPos -1 ), "D" ) ) == 0
				MakeDir( LEFT( cRetValue, nPos ) )
			ENDIF
		ENDIF
		
	ENDDO
	
ENDIF

RETURN( cRetValue )        

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁProcLimp  ╨Autor  ЁMarcelo Custodio    ╨ Data Ё  11/01/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Processa a limpeza dos arquivos selecionados               ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function ProcLimp(dtReenvio)
Local cArq_TRB   := ""
Local cAliasTmp  := ""
Local cQuery     := ""
Local cFil       := ""
Local cMSExp     := ""
Local cChaveIndex:= ""
Local aCamposTRB := {}
Local aStruture  := {}
Local nPos       := 0
Local nPos1      := 0
Local nPos2      := 0
Local nPos3      := 0
Local nPointer   := 0

DBSelectArea("SX3")
SX3->( DBSetOrder(1) )
SX3->( MsSeek("OZ1") )

WHILE SX3->( !EOF() ) .And. ( SX3->X3_ARQUIVO == "OZ1")
	AADD( aCamposTRB, { SX3->X3_CAMPO, SX3->X3_TIPO, ;
	SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
	SX3->( DBSkip() )
ENDDO

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria e Abre o Arquivo de Trabalho.                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cArq_TRB := CriaTrab( aCamposTRB, .T.)
DBUseArea( .T.,, cArq_TRB, "OZ1TRB", Nil, .F. )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria um Indice Temporario p/ o Arquivo de Trabalho.     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DBSelectArea("OZ1TRB")
cCondicao := 'OZ1_OK == "' + cMarca + '" .And. OZ1_FILIAL == "' + xFilial('OZ1') + '"'
IndRegua( "OZ1TRB", GetNextAlias(), OZ1->( IndexKey() ),, cCondicao, OemToAnsi(STR0021),If(IsBlind(),.F.,.T.))

DBSelectArea("OZ1")
OZ1->( DBGoTop() )

WHILE OZ1->( !EOF() )
	
	IF OZ1->OZ1_OK == cMarca
		RecLock( "OZ1TRB", .T. )
		FOR nPos := 1 TO OZ1->( FCount() )
			cCampo   := OZ1->( FieldName( nPos ) )
			nPointer := OZ1TRB->( FieldPos( cCampo ) )
			OZ1TRB->( FieldPut( nPointer, OZ1->( FieldGet( nPos ) ) ) )
		NEXT
	EndIf
	OZ1->(dbSkip())
End

DBSelectArea("OZ1TRB")
OZ1TRB->( DBGoTop() )
WHILE OZ1TRB->( !EOF() )
	MSUnLock()
	DBSelectArea("SX3")
	SX3->( DBSetOrder(1) )
	SX3->( MsSeek( OZ1TRB->OZ1_ALIAS ) )
	
	IF AT( "_", SX3->X3_CAMPO ) > 0
		cMSExp  := LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO ) -1 ) + "_MSEXP"
	ENDIF

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Seleciona campo da filial                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
	IF OZ1TRB->OZ1_ALIAS != "SM2"
		IF AT( "_", SX3->X3_CAMPO ) > 0
			cFil := LEFT( SX3->X3_CAMPO, AT( "_", SX3->X3_CAMPO )-1 ) + "_FILIAL"
		ENDIF
	ELSE
		cFil := ""
	ENDIF
	
	IF (OZ1TRB->OZ1_ALIAS)->(FieldPos( cMSExp )) == 0
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁExibe no console o nome do campo e da tabela onde nЦo foi encontrado o campo para controle Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		ConOut( STR0025 + cMSExp + STR0026 + OZ1TRB->OZ1_ALIAS )
		MsgInfo( STR0025 + cMSExp + OemToAnsi( STR0026 ) + OZ1TRB->OZ1_ALIAS + CRLF + OemToAnsi( STR0046 ) )
	ELSE
		#IFDEF TOP
			If TCSrvType() != "AS/400"
				
				IF OZ1TRB->OZ1_ALIAS == "SET"
					
					cAliasTmp := OZ1TRB->OZ1_ALIAS
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Define a faixa de caracteres ASCII para a criacao de um      Ё
					//Ё alias que nao seja uma palavra reservada do banco.           Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					nPos1 := 64
					nPos2 := 64
					nPos3 := 64
					
					DBSelectArea("SX2")
					SX2->(DBSetOrder(1))
					WHILE SX2->( .NOT. EOF() ) .OR. ( nPos1 <= 90 .AND. nPos2 <= 90 .AND. nPos3 <= 90 )
						WHILE (nPos1++) <= 90
							WHILE (nPos2++) <= 90
								WHILE (nPos3++) <= 90
									cAliasTmp := CHR(nPos1)+CHR(nPos2)+CHR(nPos3)
									IF .NOT. SX2->( DBSeek( cAliasTmp ) )
										nPos1 := 91
										nPos2 := 91
										nPos3 := 91
									ENDIF
								ENDDO
							ENDDO
						ENDDO
					ENDDO
				ELSE
					cAliasTmp := OZ1TRB->OZ1_ALIAS
				ENDIF
				
				DBSelectArea( OZ1TRB->OZ1_ALIAS )
				aStruture := DBStruct()
				
				cQuery := "SELECT "
				FOR nPos := 1 TO LEN( aStruture )
					cQuery += aStruture[ nPos ][1] + ","
				NEXT
				
				cQuery += "R_E_C_N_O_ " + "REC"
				cQuery += ",D_E_L_E_T_ " + "DELETADOS"
				cQuery += " FROM " + RetSqlName( OZ1TRB->OZ1_ALIAS ) + " " + cAliasTmp
				cQuery += " WHERE "
				
				IF SX2->X2_MODO == "E" .And. OZ1TRB->OZ1_ALLFILL == "N" .And. OZ1TRB->OZ1_ALIAS != "SM2"
					cQuery += cFil + " = '" + xFilial( OZ1TRB->OZ1_ALIAS ) + "' AND "
				ENDIF
				cQuery += cMSExp + " = '"+ DTOC(dtReenvio) +"'"//Filtra pela data de reinicio
				
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Montagem da ordem para Informix                                 Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				IF UPPER(TcGetDB()) == "INFORMIX"
					cChaveIndex := ""
					FOR nPos := 1 TO FCount()
						IF ALLTRIM( FieldName( nPos ) ) $ IIF( EMPTY( OZ1TRB->OZ1_CONTRO ), IndexKey(), OZ1TRB->OZ1_CONTRO)
							cChaveIndex += (STR( nPos, 2) + ",")
						ENDIF
					NEXT
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Descarta a ultima virgula da ordem gerada e ordena pelos itens  Ё
					//Ё deletados, dessa forma obriga que os registros deletados sejam  Ё
					//Ё exportados primeiro                                             Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 			cChaveIndex := str(len(aStruture)+2)+" DESC,"+SubStr(cChaveIndex,1,Len(cChaveIndex)-1)							
				ELSE
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Monta ordem pelos registros deletados                           Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					IF EMPTY( OZ1TRB->OZ1_CONTRO )
						cChaveIndex := "DELETADOS DESC,"+SqlOrder( IndexKey() )
					ELSE
						cChaveIndex := "DELETADOS DESC,"+OZ1TRB->OZ1_CONTRO
					ENDIF
					cChaveIndex += ",R_E_C_N_O_"
				ENDIF
				cQuery += " ORDER BY " + cChaveIndex
				cQuery := ChangeQuery( cQuery )
				
				DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),"TRBTEMP", .F., .T.)
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Configura campos especiais                                   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				DBSelectArea("TRBTEMP")
				FOR nPos := 1 TO LEN( aStruture )
					IF aStruture[ nPos ][2] != "C"
						TCSetField( "TRBTEMP", aStruture[ nPos ][1], aStruture[ nPos ][2], aStruture[ nPos ][3], aStruture[ nPos ][4] )
					ENDIF
				NEXT
		
				While !TRBTEMP->(Eof())
					(OZ1TRB->OZ1_ALIAS)->(dbGoTo(TRBTEMP->REC))
					RecLock( OZ1TRB->OZ1_ALIAS, .F.)
					REPLACE &(cMSExp) WITH ""//Limpa campo com a data
					MSUnlock()
					TRBTEMP->(dbSkip())				
				EndDo
				
				TRBTEMP->(dbCloseArea())
			ENDIF
		#ELSE
			cCondicao := ""
			
			//зддддддддддддддддддддддддддддддд©
			//ЁInicia leitura na tabela       Ё
			//юддддддддддддддддддддддддддддддды
			DBSelectArea( OZ1TRB->OZ1_ALIAS )
			(OZ1TRB->OZ1_ALIAS)->(DBSetOrder(1))
			
			IF SX2->X2_MODO == "E" .And. OZ1TRB->OZ1_ALLFILL == "N" .And. OZ1TRB->OZ1_ALIAS != "SM2"
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁSo avalia a filial quando for modo exclusivo e o campo  Ё
				//ЁOZ1_ALLFIL for = N , caso contrario serao exportados to Ё
				//Ёdos os registros independente da filial                 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cCondicao += cFil + " == '" + xFilial() + "' .AND. "
			ENDIF
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Aciona os registro deletados.                                Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			SET DELETED OFF
			
			cIndex    := GetNextAlias()
			cKey      := IIF( EMPTY( OZ1TRB->OZ1_CONTRO ), IndexKey(), OZ1TRB->OZ1_CONTRO)
			cCondicao += cMSExp + " == '" + DTOC(dtReenvio) + "'"  //Filtra pela data
			
			IndRegua( OZ1TRB->OZ1_ALIAS, cIndex, cKey,, cCondicao, OemToAnsi(STR0023) + OZ1TRB->OZ1_ALIAS,If(IsBlind(),.F.,.T.) )
			nIndex := RetIndex( OZ1TRB->OZ1_ALIAS )
			DBSetIndex( cIndex + OrdBagExt() )
			DBSetOrder( nIndex+1 )
			DBGoTop()
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Inibe os registros deletados.                                Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			SET DELETED ON
			
			WHILE !(OZ1TRB->OZ1_ALIAS)->(EOF())
				RecLock( OZ1TRB->OZ1_ALIAS, .F.)
				REPLACE &(cMSExp) WITH ""//Limpa campo com a data
				MSUnlock()
				(OZ1TRB->OZ1_ALIAS)->(dbSkip())
			End
			(OZ1TRB->OZ1_ALIAS)->(DBCLoseArea())//Fecha tabela
		#ENDIF
	EndIf
	
	OZ1TRB->( DBSkip() )
ENDDO

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha o arquivo temporario.                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
IF SELECT("OZ1TRB") > 0
	DBSelectArea("OZ1TRB")
	OZ1TRB->( DBCLoseArea() )
Endif

Return
                          

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁA030LiDlg ╨Autor  ЁMarcelo Custodio    ╨ Data Ё  11/01/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Limpeza dos arquivos                                       ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function A030Limpa(dtReenvio)
Local cMens := ""
Local cCondicao := ""

cMens := OemToAnsi(STR0045) + Chr(13)//"Confirma a limpeza dos arquivos?"

If MsgYesNo(cMens,OemToAnsi(STR0011))//"ATENCAO"                                         
	Processa({|lEnd| ProcLimp(dtReenvio)},OemToAnsi(STR0044),OemToAnsi(STR0019),.F.)//"Limpeza de Arquivos"###"Aguarde ..."
EndIf

Return (.T.)      

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁA030LiDlg ╨Autor  ЁMarcelo Custodio    ╨ Data Ё  11/01/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Tela responsavel pela insercao da data utilizada na limpeza╨╠╠
╠╠╨          Ё dos arquivos                                               ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function A030LiDlg()
Local oDlg
Local dtReenvio := Ctod("  /  /  ")     
Local cMSExp := "" 
              
cTitulo := STR0042
                   
DEFINE MSDIALOG oDlg TITLE OemtoAnsi(cTitulo) FROM  165,115 TO 245,430 PIXEL         
	@ 5,10 SAY OemToAnsi(cTitulo) SIZE 70, 8 OF oDlg PIXEL
	@ 4,85 MSGet dtReenvio Valid (NaoVazio(dtReenvio)) SIZE 40, 8 OF oDlg PIXEL       
	DEFINE SBUTTON FROM 25, 93 TYPE 1 ACTION (Processa({|lEnd| A030Limpa(dtReenvio)},OemToAnsi(STR0044),OemToAnsi(STR0019),.F.),oDlg:End())	ENABLE OF oDlg
	DEFINE SBUTTON FROM 25, 123 TYPE 2 ACTION (oDlg:End())	ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg           
                        
Return