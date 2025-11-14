#Include 'Protheus.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} ExtInfoExp

Realiza a geracao do registro T066 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@author Rodrigo Aguilar
@since  26/12/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function ExtInfoExp( aWizard, aArqGer, cTxtSys, cTpSaida, aArqGer, aLisFil, lTabComp, aParSX6 )

local cAlias   as Character
local cFilDe   as Character 
local cFilAte  as Character 

Local lSigaEEC as Logical
local lEECSPED as Logical
local lEnd     as Logical  

local nCtdFil  as Number
local nI       as Number   
local ny       as Number   
local nZ       as Number
local nIniReg  as Number      

local aReg0200 as Array      
local aReg0190 as Array 
local aReg0220 as Array 
local aReg0150 as Array 
local aRegT066 as Array 
local aRegT066AA as Array 
local aRegT066AB as Array  

local bWhileSM0 as ExecBlock  

cAlias   := '' 

lEnd     := .F.  
lSigaEEC := aParSX6[43] 
lEECSPED := aParSX6[44] 

nCtdFil  := 1 ; nI := 1 ; nIniReg := 0 ; nY := 0  ; nZ := 0

aReg0200 := {} ; aReg0190 := {} ; aReg0220 := {} ; aReg0150 := {}   
aRegT066 := {} ; aRegT066AA := {} ; aRegT066AB := {}

//-----------------------------------------------------------------------------------------------
//se o usuário selecionou as filiais de processamento eu preciso setar de "" a "zz" as filiais de
//processamento, visto que o controle de qual filial será processada ficara a cargo do aLisFil 
//-----------------------------------------------------------------------------------------------
if !empty( aLisFil )
	cFilDe	:=	PadR("",FWGETTAMFILIAL)
	cFilAte	:=	Repl("Z",FWGETTAMFILIAL)

//-------------------------------------------------------------------------------
//Caso contrário considero apenas a filial corrente para processamento do Bloco G                
//-------------------------------------------------------------------------------
else
	cFilDe  := cFilAnt  
	cFilAte := cFilAnt  
endif            

//----------------------------------------------------------------------------------------------------
//Executo somente para a filial que esta sendo processada dentro do laço, cada filial terá seus dados
//----------------------------------------------------------------------------------------------------
bWhileSM0	:= {|| !SM0->(Eof ()) .and. ( ( !"1" $ aWizard[1][5] .and. cEmpAnt == SM0->M0_CODIGO .And. cFilAnt == cFilAte ) .Or. ( "1" $ aWizard[1][5] .and. len( aLisFil ) > 0 .And. cEmpAnt == SM0->M0_CODIGO ) ) }

if lSigaEEC .and. lEECSPED 

	Reg1100Av( cAlias,  aReg0200, aReg0190, aReg0220, aReg0150,;
	           aWizard, cFilDe, cFilAte, aLisFil, @oProcess, nCtdFil,;
	           lEnd, bWhileSM0, 1, 1, .T., @aRegT066, @aRegT066AA, @aRegT066AB )	
	           
elseif lTabComp 

	Reg1100Spd( cAlias, aReg0200, aReg0190, aReg0220, aReg0150,;
	            aWizard, cFilDe, cFilAte, aLisFil, @oProcess, nCtdFil,;
	            lEnd, bWhileSM0, 1, 1, .T., @aRegT066, @aRegT066AA, @aRegT066AB )
	
endif

//---------------------------------------------------------------
//Somente sigo a geração se houver  movimentação do registro T066	    	
//---------------------------------------------------------------
if len( aRegT066 ) > 0

   	nHdlTxt := IIf( cTpSaida == "1" , MsFCreate( cTxtSys + "T066.TXT" ) , 0 )     
   	Aadd(aArqGer, ( cTxtSys + "T066.TXT" ) )
        		
	for nI := 1 to len( aRegT066 )
		
		//--------------------------
		//Geração do registro T066
		//--------------------------
		RegT066( nHdlTxt, aRegT066[nI] ) 

		//------------------------------------
		//Laço para Geração do registro T066AA
		//------------------------------------
		nIniReg := aScan( aRegT066AA, {|x| x[1] == nI })		
		if nIniReg > 0

			for nY := nIniReg to len( aRegT066AA )
			  
				if aRegT066AA[ny][1] == nI
					
					RegT066AA( nHdlTxt, aRegT066AA[nY] )						

					//------------------------------------
					//Laço para Geração do registro T066AB
					//------------------------------------
					nIniReg := aScan( aRegT066AB, {|x| x[1] == nY })		
					if nIniReg > 0
						for nZ := nIniReg to len( aRegT066AB )   
						
							if aRegT066AB[nZ][1] == nY
								RegT066AB( nHdlTxt, aRegT066AB[nZ] )						
							else
								exit
							endif
							
						next
					endif						
				else
					exit
				endif					
			next
		endif	
		
		//-----------------------------------
		//Grava o registro na TABELA TAFST1 
		//-----------------------------------
		If cTpSaida == "2"
			FConcST1()
		EndIf
							
	next 
	
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf	

endif   
	
Return ( Nil )
                      
//-------------------------------------------------------------------
/*/{Protheus.doc} RegT066
Realiza a geracao do registro T066 do TAF

@Param nHdlTxt   -> Handle de geracao do Arquivo
		aregT066 -> Array com informacoes do registro T066

@Return ( Nil )

@author Rodrigo Aguilar
@since  26/12/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT066( nHdlTxt, aRegT066 )
			
aRegs := {}
Aadd( aRegs, {  'T066',;
				aRegT066[02],;
				aRegT066[03],;
				dToS( aRegT066[04] ),;
				aRegT066[05],;
				aRegT066[06],;
				dToS( aRegT066[07] ),;		
				aRegT066[08],;				
				dToS( aRegT066[09] ),;		
				dToS( aRegT066[10] ),;										
				aRegT066[11],;	
				aRegT066[12],;
				"",;
				"" } )
								
FConcTxt( aRegs, nHdlTxt )
	
Return ( Nil )     

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT066AA
Realiza a geracao do registro T066AA do TAF

@Param nHdlTxt    -> Handle de geracao do Arquivo
		aRegT066AA -> Array com informacoes do registro T066AA

@Return ( Nil )

@author Rodrigo Aguilar
@since  26/12/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT066AA( nHdlTxt, aRegT066AA )
			
aRegs := {}
Aadd( aRegs, {  'T066AA',;
				aRegT066AA[03],;
				aRegT066AA[04],;				
				aRegT066AA[05],;				
				aRegT066AA[06],;
				dToS( aRegT066AA[07] ),;				
				aRegT066AA[08],;								
				"" } )
								
FConcTxt( aRegs, nHdlTxt )
	
Return ( Nil )
                        

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT066AB
Realiza a geracao do registro T066AB do TAF

@Param nHdlTxt     -> Handle de geracao do Arquivo
		aRegT066AB -> Array com informacoes do registro T066AB

@Return ( Nil )

@author Rodrigo Aguilar
@since  26/12/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegT066AB( nHdlTxt, aRegT066AB )
			
aRegs := {}
Aadd( aRegs, {  'T066AB',;
				aRegT066AB[03],;
				aRegT066AB[04],;				
				aRegT066AB[05],;				
				aRegT066AB[06],;
				dToS( aRegT066AB[07] ),;				
				aRegT066AB[08],;								
				aRegT066AB[09],;												
				Val2Str( aRegT066AB[10], 16, 3 ),;												
				aRegT066AB[11],;				
				Val2Str( 0, 16, 2 ),;																
				Val2Str( 0, 16, 2 ) } )
								
FConcTxt( aRegs, nHdlTxt )
	
Return ( Nil )

