$gdxin '%data_dir%/%input_gdx%.gdx'
$load H,I,J,K,L,M,N,O,R_ALL,R,INT,ME,MG,MQ,MR,M_MR,MR_INT,M_MG,M_MQ,M_ME,M_N,M_O,ML,M_ML,MK,M_MK,ML_RT,YEAR,Y5,K_EXRES,ELE_CAP_VRE,L_CAPDEC
$load FL_IL,FL_ILJ,FL_ILK,FL_IK,FL_IJ,FL_INJ,FL_ILO,FL_ILR,FL_RP,FL_INTK,FL_INTJ,FL_NOTINT_K,FL_NOTINT_J,FL_DMPG,FL_DMPG2
$load serv_t,ge_t,gas_t,emax_t,emin_t,qmax_t,an_t,en_t,gam_t,sc_base,bn_t,br_t,bp_t,go_t,thmx_t
$load thmn_t,chmx_t,chmn_t,ommx_t,ommn_t,sgmx_t,sgmn_t,tumx_t,tumn_t,romx_t,romn_t,kamx_t,kamn_t
$load phi_t,xi_t,scn_t,scr_t,scp_t,v_year,alpha,tn,emtax_t,res_end_up,essc,tumx_dec,carpri_add
$if %gen_band%==on $load EG,M_EG,egmx_t,egmn_t,eg_shr,eg_pen,eg_adjmax,eg_adj_t,MK_EG,eg_relax_t,M_EGCAP,eg_idc
$if %cap_band%==on $load cpmx_t,cpmn_t,cp_on_t,cp_pen,cp_adjmax,cp_adj_t
$if %prd_band%==on $load PG,M_PG,pgmx_t,pgmn_t,pg_on_t,pg_pen,pg_adjmax,pg_norm,pg_adj_t
$if %fsh_band%==on $load FG,M_FG,L_FGREL,fgmx_t,fgmn_t,fg_on_t,fg_pen,fg_adjmax,fg_adj_t
$if %gen_eff%==on $load M_EGK,M_EGL,K_EGCO2,eg_eff_t,eg_effw_t,eg_effref
$if %bld_band%==on $load BG,M_BG,BGF,L_BGBAN,I_BG,bgmx_t,bgmn_t,bg_on_t,bg_pen,bg_adjmax,bg_adj_t
$if %trs_ban%==on $load L_TRBAN,trban_on_t
$if %en_adj%==on $load en_mul_t,en_add_t
$gdxin

$setglobal T_INT 1
$if %interval5%==on $ife %calc_year%>%interval5start% $setglobal T_INT 5

$evalGlobal.Set start_year YEAR.firsttl

$ifthen.load_prevyr %calc_year%==%start_year%
sc_load(R,I,L,H)$FL_IL(R,I,L)=0;
emax_ex_load(ME,MK)$K_EXRES(MK)=0;
emax_ex_y_load(ME,MK)$K_EXRES(MK)=0;
ve_p(R,I,K)$FL_IK(R,I,K)=0;
vq_p(R,I,M)=0;
vs_p(R,I,L)$FL_IL(R,I,L)=0;
vx_p(R,I,L)$FL_IL(R,I,L)=0;
vr_p(R,I,L)$FL_IL(R,I,L)=0;
vserv_p(R,I,J)$FL_IJ(R,I,J)=0;
res_occ_p(R,I,L)$FL_IL(R,I,L)=0;
res_end_p(MR,INT)$MR_INT(MR,INT)=0;
res_serv_p(R,I,J)$FL_IJ(R,I,J)=0;
dvpg_p(R,I,L,J,dummy2)$FL_ILJ(R,I,L,J)=0;
$if %gen_band%==on egadj_p(R,EG)=0;
$if %gen_band%==on egref_p(R,EG)=0;
$if %gen_band%==on egidle_p(R,EG)=0;
$if %cap_band%==on cpadj_p(R,EG)=0;
$if %cap_band%==on cpref_p(R,EG)=0;
$if %prd_band%==on pgadj_p(R,PG)=0;
$if %prd_band%==on pgref_p(R,PG)=0;
$if %fsh_band%==on fgadj_p(R,FG)=0;
$if %fsh_band%==on fgref_p(R,FG)=0;
$if %fsh_band%==on thref_p(R,I,L,J)=0;
$if %gen_eff%==on egmul_p(R,EG)=0;
$if %gen_eff%==on vg_p(R,EG)=0;
$if %bld_band%==on bgadj_p(R,BG)=0;
$if %bld_band%==on bgref_p(R,BG)=0;
$else.load_prevyr
$eval prev_year %calc_year%-%T_INT%
$gdxin '%outputdir%/gams_output/gdx_primary/%scen_name%/%prev_year%.gdx'
$load sc_load=sc,emax_ex_load=emax_ex,emax_ex_y_load=emax_ex_y
$load ve_p=ve_l,vq_p=vq_l,vs_p=vs_l,vx_p=vx_l,vr_p=vr_l,vserv_p=vserv_l,res_occ_p=res_occ_l,res_end_p=res_end_l,res_serv_p=res_serv_l,dvpg_p=dvpg_l
$if %gen_band%==on $load egadj_p=egadj,egref_p=egref,egidle_p=egidle
$if %cap_band%==on $load cpadj_p=cpadj,cpref_p=cpref
$if %prd_band%==on $load pgadj_p=pgadj,pgref_p=pgref
$if %fsh_band%==on $load fgadj_p=fgadj,fgref_p=fgref,thref_p=thref
$if %gen_eff%==on $load egmul_p=egmul,vg_p=vg_l
$if %bld_band%==on $load bgadj_p=bgadj,bgref_p=bgref
$gdxin
;
$endif.load_prevyr
