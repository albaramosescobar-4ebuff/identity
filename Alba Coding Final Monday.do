* Displays country frequencies
tabulate country

* Defines the survey design for the full dataset
svyset [pweight=weight], strata(country) psu(psu) singleunit(scaled)


* Creates a binary variable for Latin American countries
gen is_latam = inlist(country, 32, 68, 76, 152, 170, 188, 214, 218, 222, 320, 340, 484, 558, 591, 600, 604, 858, 862)

keep if is_latam == 1

* Redefines the survey design for the filtered dataset
svyset [pweight=weight], strata(country) psu(psu) singleunit(scaled)


*Dependent Variable: local identity

alpha seeself_local close_local, item
correlate seeself_local close_local
egen local_identity01 = rowmean (seeself_local close_local)
summarize local_identity01
histogram local_identity01

*Distribution of DV
sort country

tabulate country local_identity01, missing 

	
*Independent Variables

* 1. Governance Trust (Index)
		alpha conf_reggov01 conf_gov01 conf_civil01, item 
		egen governance_trust_index01 = rowmean (conf_reggov01 conf_gov01 conf_civil01)
		summarize governance_trust_index01
		histogram governance_trust_index01

* 2. Membership Engagement (Indexes)
		alpha mem_sport01 mem_art01 mem_union01 mem_env01 mem_prof01 mem_charit01 mem_consumer01 mem_selfhelp01 mem_womens01 mem_other01, item
		alpha mem_sport01 mem_art01 mem_union01 mem_church01 mem_env01 mem_prof01 mem_charit01 mem_consumer01 mem_selfhelp01 mem_womens01 mem_other01, item 

		*Create an index of at least one item and then another of many groups. 

		egen memeng_onegroup01 = rowmax (mem_sport01 mem_art01 mem_union01 mem_env01 mem_prof01 mem_charit01 mem_consumer01 mem_selfhelp01 mem_womens01 mem_other01)
		egen memeng_manygroups01 = rowmean (mem_sport01 mem_art01 mem_union01 mem_church01 mem_env01 mem_prof01 mem_charit01 mem_consumer01 mem_selfhelp01 mem_womens01 mem_other01)
		summarize memeng_onegroup01
		histogram memeng_onegroup01
		summarize memeng_manygroups01
		histogram memeng_manygroups01

* 3. Social Trust (Index)
*********VB - these are measuring different things 

* use these: trust_different01 trustpeopleyouknow01 trust01
		pwcorr trust01 trust_fam01 trust_nei01 trust_know01 trust_meet01 trust_rel01 trust_noncit01
		alpha trust01 trust_fam01 trust_nei01 trust_know01 trust_meet01 trust_rel01 trust_noncit01, item detail
		egen social_trust_index01 = rowmean(trust01 trust_fam01 trust_nei01 trust_know01 trust_meet01 trust_rel01 trust_noncit01)
		summarize social_trust_index01
		histogram social_trust_index01

* 4. Nationalism (Index)
		alpha seeself_reg01 nat_pride01
		rename seeself_reg seeself_nat01
		correlate seeself_nat01 nat_pride01
		egen nationalism_index01 = rowmean (seeself_nat01 nat_pride01)
		summarize nationalism_index01
		histogram nationalism_index01


* Stuff I added 

gen not_trust_noncit01 = ( trust_noncit01*-1) +1 
gen not_trust_rel01 = ( trust_rel01*-1) +1 
 
*BIG CONCEPT: values 



****************VB - make sure to do this 
	*I think perhaps you should separate these as different concepts and put them in the Personality and values section 
		
	*5. Importance of personal network
		pwcorr imp_family01 imp_friends01
		alpha imp_family01 imp_friends01, item
		egen imp_personal_network01 = rowmean (imp_family01 imp_friends01)
		histogram imp_personal_network01
 
	*6. Tolerance/intolerance of difference
		pwcorr nei_imm01 nei_gay01 nei_reldif01 nei_langdif01
		alpha nei_imm01 nei_gay01 nei_reldif01 nei_langdif01, item
		egen nei_tolerance01 = rowmean (nei_imm01 nei_gay01 nei_reldif01 nei_langdif01)

	*7. Valuing work - I would think that people who value work would be more likely to value the community where they work. 
		pwcorr work_duty01 workfirst01 notwork_lazy01
		alpha work_duty01 workfirst01 notwork_lazy01, item 
		egen value_work01 = rowmean (work_duty01 workfirst01 notwork_lazy01)
		summarize value_work01
		histogram value_work01

*BIG CONCEPT: Personal life circumstances  

		*8. Happiness
		pwcorr happy01 satlife01
		alpha happy01 satlife01, item
		egen happysat_life01 = rowmean (happy01 satlife01)
		summarize happysat_life01
		histogram happysat_life01
	

		*9. External locus of control
		summarize ext_loc_control01
		histogram ext_loc_control01

		*10. Health
		summarize health01 
		histogram health01
 
 
*BIG CONCEPT: Economic factors (control)
 
	* 11. Economic worries 
		pwcorr worry_job01 worry_kidseduc01
		alpha worry_job01 worry_kidseduc01, item
		egen econ_worr01 = rowmean(worry_job01 worry_kidseduc01)
		summarize econ_worr01
		histogram econ_worr01
		
	* 12. Economic Strain (Index) - 
		alpha econbad_food01  econbad_med01 econbad_cash01 econbad_home01, item detail
		pwcorr econbad_food01  econbad_med01 econbad_cash01 econbad_home01
		egen economic_strain_index01 = rowmean(econbad_food01  econbad_med01 econbad_cash01 econbad_home01)
		summarize economic_strain_index01
		histogram economic_strain_index01

	*13. Relative deprivation 
		alpha savings01 class01 income01, item
		egen fin_cond01 = rowmean (savings01 class01 income01)
		summarize fin_cond01
		histogram fin_cond01


*BIG CONCEPT: Crime, perceptions of crime, and security 
	
	* 14. Neighborhood insecuity  
		alpha econbad_crime01 nei_sec01 nei_rob01 nei_alc01 nei_drugs01 nei_viol01 nei_harass01, item
		egen crimeworries01 = rowmean (econbad_crime01 nei_sec01 nei_rob01 nei_alc01 nei_drugs01 nei_viol01 nei_harass01)
		summarize crimeworries01
		histogram crimeworries01
		
	* 14. Crime victimization 
		alpha victim_self01 victim_fam01, item
		pwcorr victim_self01 victim_fam01
		egen crime_vict01 = rowmean (victim_self01 victim_fam01)
		summarize crime_vict01
		histogram crime_vict01
 

*BIG CONCEPT: Confidence in government and civil organizations 
 
	* 16. Confidence in Intitutions
		pwcorr conf_gov01 conf_parties01 conf_parl01 conf_civil01  conf_elec01
		alpha conf_gov01 conf_parties01 conf_parl01 conf_civil01  conf_elec01, item
		egen general_conf_inst01 = rowmean (conf_gov01 conf_parties01 conf_parl01 conf_civil01  conf_elec01)
		summarize general_conf_inst01
		histogram general_conf_inst01
		
	* 17. Confidence in regional government
		summarize conf_reggov01
		histogram conf_reggov01
 
	* 18. Confidence in civil society
		alpha conf_press01 conf_tv01 conf_univ01 conf_womens01 conf_charit01, item
		egen conf_civilsoc01 = rowmean (conf_press01 conf_tv01 conf_univ01 conf_womens01 conf_charit01)
		summarize conf_civilsoc01
		histogram conf_civilsoc01

	* Perceptions of corruption: 
	
		*19. Corruption Perception: Civil Service: you can't put local in both items - since civil service is generally local, I am gong to keep it below 
		alpha corr_state01 corr_bus01   corr_journ01, item
		egen corruption_per01 = rowmean(corr_state01 corr_bus01 corr_local01 corr_civil01 corr_journ01)
		summarize corruption_per01
		histogram corruption_per01
		
		*20. Corruption Perception: Local
		pwcorr corr_local01 corr_civil01
		alpha corr_local01 corr_civil01 , item
		egen corruption_local01 = rowmean(corr_local01 corr_civil01)
		summarize corruption_per01
		histogram corruption_per01

Test scale = mean(unstandardized items)

                                                            Average
                             Item-test     Item-rest       interitem
Item         |  Obs  Sign   correlation   correlation     covariance      alpha
-------------+-----------------------------------------------------------------
corr_bus01   | 15252   +       0.7979        0.5457        .0511773      0.6981
corr_local01 | 15245   +       0.8418        0.6269        .0410782      0.6039
corr_civil01 | 15258   +       0.8083        0.5543        .0489177      0.6893
-------------+-----------------------------------------------------------------
Test scale   |                                              .047057      0.7486
-------------------------------------------------------------------------------

. corr corr_state01 corr_journ01
(obs=15,237)

             | corr_s~1 corr_j~1
-------------+------------------
corr_state01 |   1.0000
corr_journ01 |   0.3254   1.0000

 
*BIG CONCEPT: religiosity, traditional values, and religious dogmatism 
	*21. Religious dogmatism
		pwcorr rel_right01 rel_mine01
		alpha rel_right01 rel_mine01, item
		egen rel_dogm01 = rowmean(rel_right01 rel_mine01)
		summarize rel_dogm01
		histogram rel_dogm01

	*22. Tolerance of morality of nontraditional values or moral traditionalism 
		alpha morals_gay01 morals_prost01 morals_abor01 morals_div01 morals_sex01 morals_suic01 morals_letdie01, item
		egen tolerance_ntv01 = rowmean(morals_gay01 morals_prost01 morals_abor01 morals_div01 morals_sex01 morals_suic01 morals_letdie01)
		summarize tolerance_ntv01
		histogram tolerance_ntv01
		
		label variable tolerance_ntv01 "Moral traditionalism"
 
	*23.Religiosity
		pwcorr mem_church01 imp_rel01 val_rel01 rel_godimp01 rel_god01 rel_life01 rel_hell01 rel_heaven01  rel_attend01 rel_pray01 rel_pers01
		alpha mem_church01 imp_rel01 val_rel01 rel_godimp01 rel_god01 rel_life01 rel_hell01 rel_heaven01  rel_attend01 rel_pray01 rel_pers01, item
		egen religiosity_index01 = rowmean(mem_church01 imp_rel01 val_rel01 rel_godimp01 rel_god01 rel_life01 rel_hell01 rel_heaven01 rel_attend01 rel_pray01 rel_pers01)
		summarize religiosity_index01
		histogram religiosity_index01
 
 
*CONTROL: attributes of family 
		pwcorr forborn01 ma_forborn01 pa_forborn01
		alpha forborn01 ma_forborn01 pa_forborn01, item
		egen foreign_born01 = rowmean (forborn01 ma_forborn01 pa_forborn01)
		summarize foreign_born01
		histogram foreign_born01
 
 
  tab hh_kidsnum

      Number of children |      Freq.     Percent        Cum.
-------------------------+-----------------------------------
                  0.None |      4,264       28.19       28.19
             1.One child |      2,714       17.94       46.14
          2.Two children |      3,386       22.39       68.53
        3.Three children |      2,290       15.14       83.67
         4.Four children |      1,166        7.71       91.38
         5.Five children |        579        3.83       95.21
          6.Six children |        344        2.27       97.48
7.Seven or more children |        381        2.52      100.00
-------------------------+-----------------------------------
                   Total |     15,124      100.00

	 tab hh_parents

     Live with your |
  parents or inlaws |      Freq.     Percent        Cum.
--------------------+-----------------------------------
               0.No |     10,036       65.68       65.68
1.Live with parents |      4,666       30.54       96.22
2.Live with in laws |        578        3.78      100.00
--------------------+-----------------------------------
              Total |     15,280      100.00


			  tab mar_nom

     Marital status |      Freq.     Percent        Cum.
--------------------+-----------------------------------
          1.Married |      5,153       33.86       33.86
2.Living as married |      3,379       22.20       56.06
         3.Divorced |        434        2.85       58.91
        4.Separated |        978        6.43       65.34
          5.Widowed |        771        5.07       70.40
           6.Single |      4,505       29.60      100.00
--------------------+-----------------------------------
              Total |     15,220      100.00

			  
gen hh_num_not_self = 	hh_num-1		
gen hh_adults =  hh_num-hh_kidsnum
tab hh_kidsnum 
tab hh_adults
gen hh_type = 1 if 	hh_num ==1

gen partner = 0 
replace partner = 1  if mar_nom==1 | mar_nom==0



replace hh_type = 1 if 	hh_num ==1 
tab hh_type 
replace hh_type = 2 if 	partner ==0 & hh_kidsnum>0 
tab hh_type
	* This takes from above anyone who has more than a single adult with kids 
		replace hh_type = 3 if 	partner ==0 & hh_kidsnum>0 & (hh_parents>0 | hh_num>hh_kidsnum)
		tab hh_type

		replace hh_type = 4 if 	hh_kidsnum>0 & hh_parents==0 & partner ==1 
		tab hh_type

		replace hh_type = 5 if 	hh_kidsnum>0 & partner ==1 & hh_parents>0
		tab hh_type



replace hh_type = 6 if 	partner==1 & hh_kidsnum==0 
tab hh_type


replace hh_type = 7 if 	hh_num_not_self>1 & hh_kidsnum==0 
tab hh_type, miss

label values hh_type hh_type


label define hh_type 1 "Live alone"	2 "Single parent, no other adults" 3 "Single parent, other adults" ///
4 "Two adult household, plus children" 5 "Multigenerational, partnered adult" 6 "Two married adults, no children"	///
 7 "Just adults" 
 
*CONTROL: Attributes of town 
 
 
. tab towntype - not sure maybe use towntype with an i. 

  WV: Political power |
              of town |      Freq.     Percent        Cum.
----------------------+-----------------------------------
            1.Village |      2,050       13.39       13.39
2.Not district center |      2,206       14.41       27.80
    3.District center |      2,912       19.02       46.81
    4.Regional center |      4,545       29.68       76.50
       5.Capital city |      3,599       23.50      100.00
----------------------+-----------------------------------
                Total |     15,312      100.00

 * also townsize - I bet smaller places have more local pride - but this may depend on how traditional the person is. 
 townsize801
 
 
svy: regr local_identity01 conf_civilsoc01	crime_vict01 economic_strain_index01 econ_worr01 health01 ext_loc_control01 happysat_life01	value_work01 nei_tolerance01	imp_family01 imp_friends01  social_trust_index01 memeng_onegroup01 memeng_manygroups01 corruption_local01 ///
crime_vict01 general_conf_inst01 rel_dogm01 tolerance_ntv01 religiosity_index01 foreign_born01 towntype townsize801 

 sum local_identity01 conf_civilsoc01	crime_vict01 economic_strain_index01 econ_worr01 health01 ext_loc_control01 happysat_life01	value_work01 nei_tolerance01	imp_family01 imp_friends01  social_trust_index01 memeng_onegroup01 memeng_manygroups01 corruption_local01 ///
crime_vict01 general_conf_inst01 rel_dogm01 tolerance_ntv01 religiosity_index01 foreign_born01 towntype townsize801
 
   mfpigen, select(0.05) dfdefault(3) alpha(1) : regress local_identity01 conf_civilsoc01 ///
   crime_vict01 economic_strain_index01 econ_worr01 health01 ext_loc_control01 happysat_life01 ///
   value_work01 nei_tolerance01	imp_family01 imp_friends01 social_trust_index01 ///
   memeng_onegroup01 memeng_manygroups01 corruption_local01 ///
crime_vict01 general_conf_inst01 rel_dogm01 tolerance_ntv01 religiosity_index01 foreign_born01 towntype  
   
   
* These seems to all suggest that embeddedness in a community can be buffering 

svy: regr local_identity01 c.conf_civilsoc01##c.ext_loc_control01
margins, at (conf_civilsoc01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)ext_loc_control01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Confidence in Civil Society", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci2opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci3opts(fcolor(%50) lcolor(gs16%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low" 5 "Med"  6  "High"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace


svy: regr local_identity01 c.conf_civilsoc01##c.trust_different01 
margins, at (conf_civilsoc01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)social_trust_index01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci2opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci3opts(fcolor(%50) lcolor(gs16%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace

	
	
svy: regr local_identity01 c.conf_civilsoc01##c.trustpeopleyouknow01 
margins, at (conf_civilsoc01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)social_trust_index01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci2opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci3opts(fcolor(%50) lcolor(gs16%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace	
	
svy: regr local_identity01 c.economic_strain_index01##c.religiosity_index01
margins, at (economic_strain_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)religiosity_index01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Economic Strain", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci2opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci3opts(fcolor(%50) lcolor(gs16%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low" 5 "Med"  6  "High"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace

svy: regr local_identity01 c.economic_strain_index01##c.foreign_born01
margins, at (economic_strain_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)foreign_born01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci2opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci3opts(fcolor(%50) lcolor(gs16%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace

svy: regr local_identity01 c.ext_loc_control01##c.social_trust_index01
margins, at (ext_loc_control01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)social_trust_index01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci2opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci3opts(fcolor(%50) lcolor(gs16%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace

svy: regr local_identity01 c.ext_loc_control01##c.memeng_manygroups01
margins, at (ext_loc_control01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)memeng_manygroups01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci2opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci3opts(fcolor(%50) lcolor(gs16%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace

svy: regr local_identity01 c.ext_loc_control01##c.religiosity_index01
margins, at (ext_loc_control01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)religiosity_index01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci2opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci3opts(fcolor(%50) lcolor(gs16%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace

svy: regr local_identity01 c.social_trust_index01##c.foreign_born01
margins, at (social_trust_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)foreign_born01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci2opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci3opts(fcolor(%50) lcolor(gs16%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace


svy: regr local_identity01 c.social_trust_index01##c.rel_dogm01
margins, at (social_trust_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)rel_dogm01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci2opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci3opts(fcolor(%50) lcolor(gs16%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace
	
	
	
	
	
	
	
	
	
	
	
	
	
	

* Could be intersteing - not sure?

svy: regr local_identity01 c.imp_family01##c.rel_attend01
margins, at (imp_family01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)rel_attend01=(0 .5 1     )  )
marginsplot
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci2opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci3opts(fcolor(%50) lcolor(gs16%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low attend" 5 "Med attend"  6  "High attend"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace


* Let me know if you can make heads or tails of this - something about the suburbs being very different ?

svy: regr identcentlocal01 c.economic_strain_index01##i.towntype
margins, at (economic_strain_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1) towntype=( 1  2 3 4 5    )  )
marginsplot


* These might be interesting - not sure 

svy: regr identcentlocal01 c.economic_strain_index01##c.tolerance_ntv01
margins, at (economic_strain_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)tolerance_ntv01=(0 .5 1     )  )
marginsplot
	

svy: regr identcentlocal01 c.economic_strain_index01##c.corruption_local01
margins, at (economic_strain_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)corruption_local01=(0 .5 1     )  )
marginsplot

svy: regr identcentlocal01 c.conf_civilsoc01##c.religiosity_index01
margins, at (conf_civilsoc01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)religiosity_index01=(0 .5 1     )  )
marginsplot

svy: regr identcentlocal01 c.crime_vict01##c.nei_tolerance01
margins, at (crime_vict01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)nei_tolerance01=(0 .5 1     )  )
marginsplot

svy: regr identcentlocal01 c.crime_vict01##c.trust_thin01
margins, at (crime_vict01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)trust_thin01=(0 .5 1     )  )
marginsplot

svy: regr identcentlocal01 c.economic_strain_index01##c.tolerance_ntv01
margins, at (economic_strain_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)tolerance_ntv01=(0 .5 1     )  )
marginsplot

* NOTHING 
svy: regr identcentlocal01 c.econ_worr01##c.corruption_local01
margins, at (econ_worr01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)corruption_local01=(0 .5 1     )  )
marginsplot


svy: regr identcentlocal01 c.ext_loc_control01##c.corruption_local01
margins, at (ext_loc_control01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)corruption_local01=(0 .5 1     )  )
marginsplot

svy: regr identcentlocal01 c.value_work01##c.nei_tolerance01
margins, at (value_work01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)nei_tolerance01=(0 .5 1     )  )
marginsplot


svy: regr identcentlocal01 c.trust_thick01##c.tolerance_ntv01
margins, at (trust_thick01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)tolerance_ntv01=(0 .5 1     )  )
marginsplot

pwcorr conf_civilsoc01	crime_vict01 economic_strain_index01 econ_worr01 health01 ///
 ext_loc_control01 happysat_life01	value_work01 nei_tolerance01	////
 imp_family01 imp_friends01  trust_thin01 trust_thick01 memeng_onegroup01 memeng_manygroups01 corruption_local01 ///
crime_vict01 general_conf_inst01 rel_dogm01 tolerance_ntv01 religiosity_index01 foreign_born01 towntype01  
 
 * Also, you have quite a bit of variation at the country level 
 
 mixed  local_identity01 [pweight=weight] || country:  , pweight(pwght)
 estat icc 
 
 * I was thinking that something about equality of access to government jobs and resources based on 
 * social class, other types of groups, and gender would make the average person feel connected to those
 * communities. State jobs are local and public services are local. And gender inequality in general
 * helps the women improve and therefore feel connected to their local communities. 
 
 
sum gender_ineq
gen gender_ineq01 = (( gender_ineq- `r(min)') / (`r(max)' - `r(min)')) 
	    
gen gender_eq01rc =  (gender_ineq01*-1)+1


sum v2_pubservequal
gen v2_pubservequal01rc = (( v2_pubservequal- `r(min)') / (`r(max)' - `r(min)')) 

sum v2_statejobsequal
gen v2_statejobsequal01rc = (( v2_statejobsequal- `r(min)') / (`r(max)' - `r(min)')) 
		

egen access_equal01rc = rowmean (v2_statejobsequal01 v2_pubservequal01 gender_eq01 )

svyset [pweight=weight], strata(country) psu(psu) singleunit(scaled)


mixed   local_identity01  [pweight=weight] || country: , pweight(pwght)
estat icc 

mixed   local_identity01 townsize801 [pweight=weight] || country: access_equal01, pweight(pwght)
estat icc 
 
 
 svy: regr  local_identity01 townsize801 
 
 
mixed  local_identity01 fin_cond01  c.access_equal01#c.fin_cond01  [pweight=weight] || country: access_equal01, pweight(pwght)
estat icc 
 
margins, at ( fin_cond01  = (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1) access_equal01 =(0 .5 1     )  )
   marginsplot,  																	///
graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci2opts(fcolor(%50) lcolor(gs16%0)) 									///
		ci3opts(fcolor(%50) lcolor(gs16%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace

*interactions
mfp, select(0.05) dfdefault(3) alpha(1) : regress *variables*
	
*INTERACTION 

regress local_identity01 c.access_equal01rc##c.nationalism_index01
margins, at(access_equal01rc=(0(0.1)1) nationalism_index01=(0 0.5 1))
marginsplot, title("Predicted Interaction Effects with nationalism_index01") legend(order(1 "governance_trust_index01: 0" 2 "0.5" 3 "1")) xtitle("Access Equality") ytitle("Predicted Local Identity") scheme(s2color)

*CI PLOT INTERACTIONS (shade)

regress local_identity01 c.access_equal01rc##c.governance_trust_index01
margins, at(access_equal01rc=(0(0.1)1) governance_trust_index01=(0 0.5 1))
marginsplot, title("Interaction Effects with Shaded Confidence Intervals") xtitle("Access Equality") ytitle("Predicted Local Identity") recastci(rarea) ciopts(color(gs12)) legend(order(1 "governance_trust_index01 = 0" 2 "0.5" 3 "1"))scheme(s2color)
 
 
 *******************POSTER CODING*******************
 *******************POSTER CODING*******************
 *******************POSTER CODING*******************
 *******************POSTER CODING*******************
 *******************POSTER CODING*******************
 
* Civil society x external locus of control
svy: regr local_identity01 c.conf_civilsoc01##c.ext_loc_control01
margins, at(conf_civilsoc01=(0(.1)1) ext_loc_control01=(0 .5 1))
marginsplot, ///
    graphregion(ifcolor(white) fcolor(white)) ///
    ysc(range(3 5)) ylabel(3(0.5)5, nogrid) /// Adjust range and label spacing
    ymtick(none) /// Removes minor ticks
    ytitle("Local Identity", color(black) size(medsmall)) ///
    xsc(range(0 1)) xtick(0(.2)1, nogrid) ///
    xmtick(#20, tstyle(none) grid) ///
    xtitle("Confidence in Civil Society", color(black) size(medsmall) margin(tiny)) ///
    title("Impact of Confidence in Civil Society and External Locus of Control on Local Identity", ///
        color(black) size(medsmall) margin(medium)) ///
    recastci(rarea) ///
    ci1opts(fcolor(blue%30) lcolor(blue%0)) ///
    ci2opts(fcolor(red%30) lcolor(red%0)) ///
    ci3opts(fcolor(green%30) lcolor(green%0)) ///
    legend(pos(6) size(small) rows(1) region(fcolor(white)) colgap(tiny) ///
    order(4 "Low External Control" 5 "Moderate External Control" 6 "High External Control") ///
    margin(tiny))
    name(pid_out, replace)
graph export conf_civil_society_with_title.png, replace

*Economic Strain x religiosity
svy: regr local_identity01 c.economic_strain_index01##c.religiosity_index01
margins, at(economic_strain_index01=(0(.1)1) religiosity_index01=(0 .5 1))
marginsplot, ///
    graphregion(ifcolor(white) fcolor(white)) ///
    ysc(range(3.2 4.8)) ylabel(3.2(0.4)4.8, nogrid) /// Adjust Y-axis labels and range
    ymtick(none) ///
    ytitle("Local Identity", color(black) size(medsmall)) ///
    xsc(range(0 1)) xtick(0(.2)1, nogrid) ///
    xmtick(#20, tstyle(none) grid) ///
    xtitle("Economic Strain", color(black) size(medsmall) margin(tiny)) ///
    title("Effect of Economic Strain and Religiosity on Local Identity", ///
        color(black) size(medsmall) margin(medium)) ///
    recastci(rarea) ///
    ci1opts(fcolor(blue%30) lcolor(blue%0)) /// Low religiosity shading
    ci2opts(fcolor(red%30) lcolor(red%0)) /// Medium religiosity shading
    ci3opts(fcolor(green%30) lcolor(green%0)) /// High religiosity shading
    legend(pos(6) size(small) rows(1) region(fcolor(white)) colgap(tiny) ///
        order(4 "Least Religious" 5 "Moderately Religious" 6 "Most Religious") margin(tiny)) ///
    name (pid_out, replace)
graph export economic_strain_religiosity_with_title.png, replace
 
 *external locus of control x religiosity
svy: regr local_identity01 c.ext_loc_control01##c.religiosity_index01
margins, at (religiosity_index01=(0(.1)1) ext_loc_control01=(0 .5 1 ))
marginsplot, ///
    graphregion(ifcolor(white) fcolor(white)) ///
    ysc(range(3.2 4.8)) ylabel(3.2(0.4)4.8, nogrid) /// Adjust Y-axis labels and range
    ymtick(none) ///
    ytitle("Local Identity", color(black) size(medsmall)) ///
    xsc(range(0 1)) xtick(0(.2)1, nogrid) ///
    xmtick(#20, tstyle(none) grid) ///
    xtitle("External Locus of Control", color(black) size(medsmall) margin(tiny)) ///
    title("Effect of External Locus of Control and Religiosity on Local Identity", ///
        color(black) size(medsmall) margin(medium)) ///
    recastci(rarea) ///
    ci1opts(fcolor(blue%30) lcolor(blue%0)) /// Low religiosity shading
    ci2opts(fcolor(red%30) lcolor(red%0)) /// Medium religiosity shading
    ci3opts(fcolor(green%30) lcolor(green%0)) /// High religiosity shading
    legend(pos(6) size(small) rows(1) region(fcolor(white)) colgap(tiny) ///
        order(4 "Least Religious" 5 "Moderately Religious" 6 "Most Religious") margin(tiny)) ///
    name (pid_out, replace)
graph export economic_strain_religiosity_with_title.png, replace

*Coefplott
* Bivariate Regressions
foreach var in local_identity01 conf_civilsoc01 economic_strain_index01 ///
    econ_worr01 health01 ext_loc_control01 happysat_life01 value_work01 ///
    nei_tolerance01 imp_family01 imp_friends01 social_trust_index01 ///
    memeng_onegroup01 memeng_manygroups01 corruption_local01 crime_vict01 ///
    general_conf_inst01 rel_dogm01 tolerance_ntv01 religiosity_index01 ///
    foreign_born01 towntype townsize801 {
    svy: regress local_identity01 `var'
    estimates store `var'_biv
}

* Multiple Regression
svy: regress local_identity01 conf_civilsoc01 crime_vict01 economic_strain_index01 ///
    econ_worr01 health01 ext_loc_control01 happysat_life01 value_work01 ///
    nei_tolerance01 imp_family01 imp_friends01 social_trust_index01 ///
    memeng_onegroup01 memeng_manygroups01 corruption_local01 ///
    general_conf_inst01 rel_dogm01 tolerance_ntv01 religiosity_index01 ///
    foreign_born01 towntype01 townsize801
estimates store basic








**********VB models 

* Note: If you don't have towntype01 then create it 

 mixed  local_identity01 [pweight=weight] || country: access_equal01 , pweight(pwght)

  mixed  local_identity01 [pweight=weight] || country: access_equal01 , pweight(pwght)

 

*Coefplott
* Bivariate Regressions
foreach var in  conf_civilsoc01  ///
     health01 ext_loc_control01 happysat_life01  /// Life circumstances 
	 value_work01 nei_tolerance01 rel_dogm01 tolerance_ntv01 religiosity_index01 /// Values 
     imp_family01 imp_friends01 trust_different01 trustpeopleyouknow01 trust01 memeng_manygroups01 ///
      corruption_local01 crime_vict01 ///
    general_conf_inst01  ///
	economic_strain_index01 econ_worr01 /// Economic situation
     towntype01 townsize801 age01 female educ01 {
    mixed  local_identity01   `var' [pweight=weight] || country: access_equal01 , pweight(pwght)
    estimates store `var'_biv
}



foreach var in    ///
     health01 ext_loc_control01 happysat_life01 crime_vict01 /// Life circumstances 
	 value_work01 nei_tolerance01 rel_dogm01 tolerance_ntv01 religiosity_index01 /// Values 
     imp_family01 imp_friends01 trust_different01 trustpeopleyouknow01 trust01 memeng_manygroups01 /// Social capital 
    corruption_local01 general_conf_inst01 conf_civilsoc01 /// Trust in institutions - maybe 
	economic_strain_index01 econ_worr01 /// Economic situation
     towntype01  age01 female educ01 { /// Demographics 
    mixed  local_identity01   `var' [pweight=weight] || country:  , pweight(pwght)
    estimates store `var'_biv
}



    mixed  local_identity01    [pweight=weight] || country: access_equal01 , pweight(pwght)
    estimates store access_equal01_biv



* Multiple Regression - this is my new one 


    mixed local_identity01  health01 ext_loc_control01 happysat_life01 crime_vict01 /// Life circumstances 
	 value_work01 nei_tolerance01 rel_dogm01 tolerance_ntv01 religiosity_index01 /// Values 
     imp_family01 imp_friends01 trust_different01 trustpeopleyouknow01 trust01 memeng_manygroups01 /// Social capital 
    corruption_local01 general_conf_inst01 conf_civilsoc01 /// Trust in institutions - maybe 
	economic_strain_index01 econ_worr01 /// Economic situation
     towntype01  age01 female educ01  [pweight=weight] || country: access_equal01 , pweight(pwght)


estimates store basic_vb

    svy: regr   local_identity01  health01 ext_loc_control01 happysat_life01 crime_vict01 /// Life circumstances 
	 value_work01 nei_tolerance01 rel_dogm01 tolerance_ntv01 religiosity_index01 /// Values 
     imp_family01 imp_friends01 trust_different01 trustpeopleyouknow01 trust01 memeng_manygroups01 /// Social capital 
    corruption_local01 general_conf_inst01 conf_civilsoc01 /// Trust in institutions - maybe 
	economic_strain_index01 econ_worr01 /// Economic situation
     towntype01  age01 female educ01    


estimates store basic_vb_regr

* Removed 
memeng_manygroups01 rel_dogm01 tolerance_ntv01 towntype01 economic_strain_index01 trust01 nei_tolerance01 crime_vict01

    svy: regr   local_identity01  ext_loc_control01 health01  happysat_life01  /// Life circumstances 
	     religiosity_index01 value_work01 /// Values 
     trust_different01 imp_friends01  trustpeopleyouknow01  imp_family01 /// Social capital 
    corruption_local01 general_conf_inst01 conf_civilsoc01 /// Trust in institutions - maybe 
	 fin_cond01 /// Economic situation
      female age01  educ01    


estimates store basic_vb_regr_red

foreach var in  conf_civilsoc01 economic_strain_index01 ///
    econ_worr01 health01 ext_loc_control01 happysat_life01 value_work01 ///
    nei_tolerance01 imp_family01 imp_friends01 trust_different01 trustpeopleyouknow01 trust01 ///
    memeng_onegroup01 memeng_manygroups01 corruption_local01 crime_vict01 ///
    general_conf_inst01 rel_dogm01 tolerance_ntv01 religiosity_index01 ///
    foreign_born01 towntype townsize801  ///
	 fin_cond01 /// Economic situation
      female age01  educ01  {
    regr local_identity01 `var'
    estimates store `var'_biv
}

* Multiple Regression
svy: regress local_identity01 conf_civilsoc01 crime_vict01 economic_strain_index01 ///
    econ_worr01 health01 ext_loc_control01 happysat_life01 value_work01 ///
    nei_tolerance01 imp_family01 imp_friends01 social_trust_index01 ///
    memeng_onegroup01 memeng_manygroups01 corruption_local01 ///
    general_conf_inst01 rel_dogm01 tolerance_ntv01 religiosity_index01 ///
    foreign_born01 towntype01 townsize801
estimates store basic



* Graph Style Settings
grstyle clear
set scheme s2color
grstyle init

* Basic appearance settings
grstyle color background white
grstyle color plotregion gs14
grstyle linewidth plotregion medium
grstyle color plotregion_line black

* Grid and axis settings
grstyle set imesh, horizontal minor compact
grstyle yesno draw_major_hgrid yes
grstyle yesno grid_draw_min yes
grstyle yesno grid_draw_max yes
grstyle set horizontal
grstyle set compact
grstyle set noextend

* Size settings
grstyle set size small: subheading axis_title
grstyle set size vsmall: small_body
grstyle gsize axis_title_gap small

* Line width settings
grstyle set linewidth medthick: major_grid
grstyle set linewidth medium: tick
grstyle set linewidth thin: axisline
grstyle set linewidth vthin: xyline

* Symbol settings
grstyle symbol p diamond
grstyle symbol p1 square
grstyle symbol p2 diamond
grstyle symbol p3 triangle
grstyle symbol p4 circle
grstyle symbolsize p medium

* Color settings
grstyle color p "0 46 104"
grstyle color p2 "132 132 98"
grstyle color pmarkfill "0 46 104 %80"
grstyle color p2markfill "132 132 98 %80"
grstyle color pline "0 46 104"
grstyle color p2line "132 132 98"
grstyle color pbar "0 46 104 %80"
grstyle color p2bar "132 132 98 %80"
grstyle color pmarkline "0 46 104"
grstyle color p2markline "132 132 98"

* Legend settings
grstyle set legend 6, nobox
graph set window fontface "Arial"


*Create Coefficient Plot
*eliminated from visualization but kept in the model: nei_tolerance01, memeng_manygroups01, memeng_onegroup01, tolerance_ntv01, econ_worr01, rel_dogm01



    svy: regr   local_identity01  ext_loc_control01 health01  happysat_life01  /// Life circumstances 
	     religiosity_index01 value_work01 /// Values 
     trust_different01 imp_friends01  trustpeopleyouknow01  imp_family01 /// Social capital 
    corruption_local01 general_conf_inst01 conf_civilsoc01 /// Trust in institutions - maybe 
	 female fin_cond01 /// Demographics
       age01  educ01    


estimates store basic_vb_regr_red


	  
label var 	 ext_loc_control01 "External locus of control"
label var 	 	 health01  "Health"
label var 	 	 happysat_life01  "Happiness" 
label var 	 	     religiosity_index01 "Religiosity"
label var 	 		 value_work01 "Values work"
 label var 	     trust_different01 "Trust in people who are different" 
label var 	 	 imp_friends01  "Importance of friends" 
label var 	 	 trustpeopleyouknow01  "Trust in family and neighbors" 
label var 	 	 imp_family01 "Importance of family" 
label var 	     corruption_local01 "Corruption in locality"
label var 	 	general_conf_inst01 "Government" 
label var 	 	conf_civilsoc01 "Civil society" 
label var 	 	 fin_cond01 "Income"
label var 	       female "Female"
label var 	 	  age01  "Age"
label var 	 	  educ01  "Education"
	  
	 	
grstyle clear
  set scheme white_tableau 	// You should choose a scheme 
grstyle init
  grstyle plotregion dimgray	
grstyle set imesh, horizontal   minor 
grstyle color ci_arealine c2_arealine gs16%0
grstyle gsize axis_title_gap medium
grstyle yesno draw_major_hgrid yes
grstyle yesno grid_draw_min yes
grstyle yesno grid_draw_max yes
grstyle color background white		
grstyle set imesh, horizontal compact minor
grstyle set horizontal     							// set tick labels horizontal  
grstyle set compact     							// overall design compact 
grstyle set noextend 
grstyle set size small: subheading axis_title 		// subtitle and axis title set to small 
grstyle set size vsmall: small_body   				// margin around notes 
grstyle set legend 6, nobox   						//legend position on 6 o'clock, removes box  
grstyle set linewidth medthick: major_grid   			// set grid line thickness to thin 
grstyle set linewidth medium: tick          			// set tick thickness to thin 
grstyle set linewidth thin: axisline         		// set axislines thickness to thin 
grstyle set linewidth vthin: xyline    				// reference line at 0 
graph set window fontface       "Arial"
grstyle color background white 
grstyle color plotregion gs14 
grstyle linewidth plotregion medium
grstyle color plotregion_line black
grstyle gsize axis_title_gap small											
grstyle symbol p diamond
grstyle symbol p1 square
grstyle symbol p2 diamond
grstyle symbol p3 triangle 
grstyle symbol p4 circle
grstyle symbol p5 triangle
grstyle anglestyle p5symbol 180
grstyle clockdir legend_position     6
grstyle linewidth p   medthick

grstyle color p2 erose
grstyle color p1 teal
grstyle color p teal 

grstyle color p  	teal	
grstyle color p2 erose		
grstyle color p1    	teal	
grstyle color pmarkfill "teal %80"			
grstyle color p2markfill "erose %80" 		  
grstyle color p1markfill "teal %80" 		  
grstyle color pline teal			 
grstyle color p1line teal			 
grstyle color p2line erose 		
grstyle color pbar "teal %80"		
grstyle color p1bar "teal %80"		
grstyle color p2bar "erose %80" 	
grstyle color pmarkline teal			
grstyle color p1markline teal			
grstyle color p2markline erose		
grstyle symbolsize p medium

coefplot ///
    (basic_vb_regr_red, ///
        keep(ext_loc_control01 health01 happysat_life01 ///
             religiosity_index01 value_work01 ///
             trust_different01 imp_friends01 trustpeopleyouknow01 imp_family01 ///
             corruption_local01 general_conf_inst01 conf_civilsoc01 ///
             fin_cond01 female age01 educ01) ///
        label("Multiple regression")) ///
    (ext_loc_control01_biv health01_biv happysat_life01_biv ///
     religiosity_index01_biv value_work01_biv ///
     trust_different01_biv imp_friends01_biv trustpeopleyouknow01_biv imp_family01_biv ///
     corruption_local01_biv general_conf_inst01_biv conf_civilsoc01_biv ///
     fin_cond01_biv female_biv age01_biv educ01_biv, ///
     label("Bivariate")) ///
    , drop(_cons) ///
    graphregion(fcolor(white) margin(l=1)) ///
    xline(0, lcolor(cranberry) lwidth(medthick)) ///
    xscale(range(-.3(.1).3)) ///
    xlabel(-.3(.1).3) ///
    xline(.25, lpattern(longdash) lwidth(medium) lcolor(cranberry%50)) ///
    xline(-.25, lpattern(longdash) lwidth(medium) lcolor(cranberry%50)) ///
    coeflabels(, labsize(vsmall) notick) ///
    cismooth(intensity((20 75)) n(100) lwidth(2 8)) ///
    headings( ///
        ext_loc_control01 = "{bf:Life circumstances}" ///
        religiosity_index01 = "{bf:Values}" ///
        trust_different01 = "{bf:Social capital}" ///
        corruption_local01 = "{bf:Trust in institutions}" ///
        female = "{bf:Demographics}", ///
        labsize(medsmall)) ///
    legend(size(medium)) ///
    name(locident, replace)
graph export locident.png, replace
 
  
  
  
  
  
  
  
  * Even more reduced but only things missing from graph - not analysis 
  
  
  	 	
grstyle clear
  set scheme white_tableau 	// You should choose a scheme 
grstyle init
  grstyle plotregion dimgray	
grstyle set imesh, horizontal   minor 
grstyle color ci_arealine c2_arealine gs16%0
grstyle gsize axis_title_gap medium
grstyle yesno draw_major_hgrid yes
grstyle yesno grid_draw_min yes
grstyle yesno grid_draw_max yes
grstyle color background white		
grstyle set imesh, horizontal compact minor
grstyle set horizontal     							// set tick labels horizontal  
grstyle set compact     							// overall design compact 
grstyle set noextend 
grstyle set size small: subheading axis_title 		// subtitle and axis title set to small 
grstyle set size vsmall: small_body   				// margin around notes 
grstyle set legend 6, nobox   						//legend position on 6 o'clock, removes box  
grstyle set linewidth medthick: major_grid   			// set grid line thickness to thin 
grstyle set linewidth medium: tick          			// set tick thickness to thin 
grstyle set linewidth thin: axisline         		// set axislines thickness to thin 
grstyle set linewidth vthin: xyline    				// reference line at 0 
graph set window fontface       "Arial"
grstyle color background white 
grstyle color plotregion gs14 
grstyle linewidth plotregion medium
grstyle color plotregion_line black
grstyle gsize axis_title_gap small											
grstyle symbol p diamond
grstyle symbol p1 square
grstyle symbol p2 diamond
grstyle symbol p3 triangle 
grstyle symbol p4 circle
grstyle symbol p5 triangle
grstyle anglestyle p5symbol 180
grstyle clockdir legend_position     6
grstyle linewidth p   medthick

grstyle color p2 erose
grstyle color p1 teal
grstyle color p teal 

grstyle color p  	teal	
grstyle color p2 erose		
grstyle color p1    	teal	
grstyle color pmarkfill "teal %80"			
grstyle color p2markfill "erose %80" 		  
grstyle color p1markfill "teal %80" 		  
grstyle color pline teal			 
grstyle color p1line teal			 
grstyle color p2line erose 		
grstyle color pbar "teal %80"		
grstyle color p1bar "teal %80"		
grstyle color p2bar "erose %80" 	
grstyle color pmarkline teal			
grstyle color p1markline teal			
grstyle color p2markline erose		
grstyle symbolsize p medium

 coefplot       (basic_vb_regr_red, keep (  ext_loc_control01 health01  happysat_life01  /// Life circumstances 
	     religiosity_index01 value_work01 /// Values 
     trust_different01 imp_friends01  trustpeopleyouknow01  imp_family01 /// Social capital 
    corruption_local01 general_conf_inst01 conf_civilsoc01 /// Trust in institutions - maybe 
         ) label (Multiple regression) )          							///
       (  ext_loc_control01_biv health01_biv  happysat_life01_biv  /// Life circumstances 
	     religiosity_index01_biv value_work01_biv /// Values 
     trust_different01_biv imp_friends01_biv  trustpeopleyouknow01_biv  imp_family01_biv /// Social capital 
    corruption_local01_biv general_conf_inst01_biv conf_civilsoc01_biv /// Trust in institutions - maybe 
         , label(Bivariate))          							///
      ,  drop(_cons )            																	///
         graphregion(ifcolor(white)          														/// 
         fcolor(white) margin(l=1 ))         														///
         xline(0, lcolor(cranberry) lwidth (medthick))  											///
         xscale(range(-.3(.1).3))            														///
         xlabel(-.3(.1).3)    																		///
         xline(.25, lpattern(longdash) lwidth (medium) lcolor(cranberry %50))    					///
         xline(-.25, lpattern(longdash) lwidth (medium) lcolor(cranberry %50))   					///
         coeflabels ( ,   labsize(vsmall) notick )               									///
         cismooth(intensity(20 75) n(100)   lwidth(2 8) )      										///
         headings (         						///
    ext_loc_control01 = "{bf: Life circumstances}"     												///
    religiosity_index01 = "{bf: Values}"           											///     
    trust_different01 = "{bf: Social capital}"  																	///
    corruption_local01 = "{bf: Trust in institutions}"  																	///
	 , labsize(medsmall) ) legend (size (medium))       			/// 
         name(locident, replace)
         graph export locident.png , replace 

  
  
  
	  
	 
	 
	 
	* Making the graph narrower from the ranges of the impact  
	 
	 
	 
	grstyle clear
  set scheme white_tableau 	// You should choose a scheme 
grstyle init
  grstyle plotregion dimgray	
grstyle set imesh, horizontal   minor 
grstyle color ci_arealine c2_arealine gs16%0
grstyle gsize axis_title_gap medium
grstyle yesno draw_major_hgrid yes
grstyle yesno grid_draw_min yes
grstyle yesno grid_draw_max yes
grstyle color background white		
grstyle set imesh, horizontal compact minor
grstyle set horizontal     							// set tick labels horizontal  
grstyle set compact     							// overall design compact 
grstyle set noextend 
grstyle set size small: subheading axis_title 		// subtitle and axis title set to small 
grstyle set size vsmall: small_body   				// margin around notes 
grstyle set legend 6, nobox   						//legend position on 6 o'clock, removes box  
grstyle set linewidth medthick: major_grid   			// set grid line thickness to thin 
grstyle set linewidth medium: tick          			// set tick thickness to thin 
grstyle set linewidth thin: axisline         		// set axislines thickness to thin 
grstyle set linewidth vthin: xyline    				// reference line at 0 
graph set window fontface       "Arial"
grstyle color background white 
grstyle color plotregion gs14 
grstyle linewidth plotregion medium
grstyle color plotregion_line black
grstyle gsize axis_title_gap small											
grstyle symbol p diamond
grstyle symbol p1 square
grstyle symbol p2 diamond
grstyle symbol p3 triangle 
grstyle symbol p4 circle
grstyle symbol p5 triangle
grstyle anglestyle p5symbol 180
grstyle clockdir legend_position     6
grstyle linewidth p   medthick

grstyle color p2 erose
grstyle color p1 teal
grstyle color p teal 

grstyle color p  	teal	
grstyle color p2 erose		
grstyle color p1    	teal	
grstyle color pmarkfill "teal %80"			
grstyle color p2markfill "erose %80" 		  
grstyle color p1markfill "teal %80" 		  
grstyle color pline teal			 
grstyle color p1line teal			 
grstyle color p2line erose 		
grstyle color pbar "teal %80"		
grstyle color p1bar "teal %80"		
grstyle color p2bar "erose %80" 	
grstyle color pmarkline teal			
grstyle color p1markline teal			
grstyle color p2markline erose		
grstyle symbolsize p medium


grstyle color p3 lavender		
grstyle color p3markfill "lavender %80" 		  		 
grstyle color p3line lavender 				
grstyle color p3bar "lavender %80" 				
grstyle color p3markline lavender		

 coefplot       (basic_vb_regr_red, keep (  ext_loc_control01 health01  happysat_life01  /// Life circumstances 
	     religiosity_index01 value_work01 /// Values 
     trust_different01 imp_friends01  trustpeopleyouknow01  imp_family01 /// Social capital 
    corruption_local01 general_conf_inst01 conf_civilsoc01 /// Trust in institutions - maybe 
         ) label (Multiple regression) )          							///
       (  ext_loc_control01_biv health01_biv  happysat_life01_biv  /// Life circumstances 
	     religiosity_index01_biv value_work01_biv /// Values 
     trust_different01_biv imp_friends01_biv  trustpeopleyouknow01_biv  imp_family01_biv /// Social capital 
    corruption_local01_biv general_conf_inst01_biv conf_civilsoc01_biv /// Trust in institutions - maybe 
         , label(Bivariate))          							///
      ,  drop(_cons )            																	///
         graphregion(ifcolor(white)          														/// 
         fcolor(white) margin(l=1 ))         														///
         xline(0, lcolor(cranberry) lwidth (medthick))  											///
         xscale(range(-.2(.1).2))            														///
         xlabel(-.2(.1).2)    																		///
        coeflabels ( ,   labsize(vsmall) notick )               									///
         cismooth(intensity(20 75) n(100)   lwidth(2 8) )      										///
         headings (         						///
    ext_loc_control01 = "{bf: Life circumstances}"     												///
    religiosity_index01 = "{bf: Values}"           											///     
    trust_different01 = "{bf: Social capital}"  																	///
    corruption_local01 = "{bf: Trust in institutions}"  																	///
	 , labsize(medsmall) ) legend (size (medium))       			/// 
         name(locident, replace)
         graph export locident.png , replace 

   
	 
	 
	 
	 
	 
	 
	  
	  
	  
	  
	  
	  
	  mixed  local_identity01 fin_cond01  c.access_equal01#c.fin_cond01  [pweight=weight] || country: access_equal01, pweight(pwght)
estat icc 
 
margins, at ( fin_cond01  = (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1) access_equal01 =(0 .5 1     )  )
   marginsplot,  																	///
graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(teal%50) lcolor(teal%0)) 									///
		ci2opts(fcolor(erose%50) lcolor(erose%0)) 									///
		ci3opts(fcolor(lavender%50) lcolor(lavender%0)) 									///
		legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace


 
 *******************POSTER CODING*******************
 *******************POSTER CODING*******************
 *******************POSTER CODING*******************
 *******************POSTER CODING*******************
 *******************POSTER CODING*******************
 	grstyle clear
  set scheme white_tableau 	// You should choose a scheme 
grstyle init
  grstyle plotregion dimgray	
grstyle set imesh, horizontal   minor 
grstyle color ci_arealine c2_arealine gs16%0
grstyle gsize axis_title_gap medium
grstyle yesno draw_major_hgrid yes
grstyle yesno grid_draw_min yes
grstyle yesno grid_draw_max yes
grstyle color background white		
grstyle set imesh, horizontal compact minor
grstyle set horizontal     							// set tick labels horizontal  
grstyle set compact     							// overall design compact 
grstyle set noextend 
grstyle set size small: subheading axis_title 		// subtitle and axis title set to small 
grstyle set size vsmall: small_body   				// margin around notes 
grstyle set legend 6, nobox   						//legend position on 6 o'clock, removes box  
grstyle set linewidth medthick: major_grid   			// set grid line thickness to thin 
grstyle set linewidth medium: tick          			// set tick thickness to thin 
grstyle set linewidth thin: axisline         		// set axislines thickness to thin 
grstyle set linewidth vthin: xyline    				// reference line at 0 
graph set window fontface       "Arial"
grstyle color background white 
grstyle color plotregion gs14 
grstyle linewidth plotregion medium
grstyle color plotregion_line black
grstyle gsize axis_title_gap small											
grstyle symbol p diamond
grstyle symbol p1 square
grstyle symbol p2 diamond
grstyle symbol p3 triangle 
grstyle symbol p4 circle
grstyle symbol p5 triangle
grstyle anglestyle p5symbol 180
grstyle clockdir legend_position     6
grstyle linewidth p   medthick

grstyle color p2 erose
grstyle color p1 teal
grstyle color p teal 

grstyle color p  	teal	
grstyle color p2 erose		
grstyle color p1    	teal	
grstyle color pmarkfill "teal %80"			
grstyle color p2markfill "erose %80" 		  
grstyle color p1markfill "teal %80" 		  
grstyle color pline teal			 
grstyle color p1line teal			 
grstyle color p2line erose 		
grstyle color pbar "teal %80"		
grstyle color p1bar "teal %80"		
grstyle color p2bar "erose %80" 	
grstyle color pmarkline teal			
grstyle color p1markline teal			
grstyle color p2markline erose		
grstyle symbolsize p medium


grstyle color p3 lavender		
grstyle color p3markfill "lavender %80" 		  		 
grstyle color p3line lavender 				
grstyle color p3bar "lavender %80" 				
grstyle color p3markline lavender
 
 
 
 
 

 


svy: regr local_identity01 c.ext_loc_control01##c.religiosity_index01
margins, at (religiosity_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)ext_loc_control01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(teal%50) lcolor(teal%0)) 									///
		ci2opts(fcolor(erose%50) lcolor(erose%0)) 									///
		ci3opts(fcolor(lavender%50) lcolor(lavender%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Internal locus of control" 5 "Neither"  6  "External locus of control"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (loc_rel, replace )
	graph export loc_rel.png , replace

	
	
	 * The story here is that economic strain is not negative if people are religious  , but terrible if people are not 

svy: regr local_identity01 c.economic_strain_index01##c.religiosity_index01
margins, at (economic_strain_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)religiosity_index01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Economic Strain", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(teal%50) lcolor(teal%0)) 									///
		ci2opts(fcolor(erose%50) lcolor(erose%0)) 									///
		ci3opts(fcolor(lavender%50) lcolor(lavender%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low religiosity" 5 "Med religiosity"  6  "High religiosity"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (strain_rel, replace )
	graph export strain_rel.png , replace

	
	
	
	* This is not about attendance - this is actually about religiosity 
	
	
svy: regr local_identity01 c.economic_strain_index01##c.rel_attend01
margins, at (economic_strain_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1) rel_attend01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Economic Strain", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(teal%50) lcolor(teal%0)) 									///
		ci2opts(fcolor(erose%50) lcolor(erose%0)) 									///
		ci3opts(fcolor(lavender%50) lcolor(lavender%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low attend" 5 "Med attend"  6  "High attend"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace

		
	
	
	




svy: regr local_identity01 c.social_trust_index01##c.rel_dogm01
margins, at (social_trust_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)rel_dogm01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
			ci1opts(fcolor(teal%50) lcolor(teal%0)) 									///
		ci2opts(fcolor(erose%50) lcolor(erose%0)) 									///
		ci3opts(fcolor(lavender%50) lcolor(lavender%0)) 									///	
legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace
	
	
 
 
 
 
 
 
 
 * not significant 
 
 svy: regr local_identity01 c.conf_civilsoc01##c.trust_different01 
margins, at (conf_civilsoc01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1) trust_different01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(teal%50) lcolor(teal%0)) 									///
		ci2opts(fcolor(erose%50) lcolor(erose%0)) 									///
		ci3opts(fcolor(lavender%50) lcolor(lavender%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace

	
	
svy: regr local_identity01 c.conf_civilsoc01##c.trustpeopleyouknow01 
margins, at (conf_civilsoc01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)social_trust_index01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(teal%50) lcolor(teal%0)) 									///
		ci2opts(fcolor(erose%50) lcolor(erose%0)) 									///
		ci3opts(fcolor(lavender%50) lcolor(lavender%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace	

 
 
 
 foreign_born01 - not that many people are foreign born, so while sig, does not describe many 
 
svy: regr local_identity01 c.social_trust_index01##c.foreign_born01
margins, at (social_trust_index01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)foreign_born01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(teal%50) lcolor(teal%0)) 									///
		ci2opts(fcolor(erose%50) lcolor(erose%0)) 									///
		ci3opts(fcolor(lavender%50) lcolor(lavender%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace
 
 
 
 * This you will have to run because I don't have the variable - and I am not sure I trust this variable, but that is up to you 
 
 svy: regr local_identity01 c.ext_loc_control01##c.social_trust_index01
margins, at (ext_loc_control01= (0 .1 .2 .3 .4  .5  .6 .7 .8 .9 1)social_trust_index01=(0 .5 1     )  )
marginsplot, ///
	graphregion ( ifcolor(white)  fcolor(white)  )   								/// 
	ysc(range(.5 .9)) ylabel( .5 (.2) .9  )  ymtick(#20, tstyle(none) grid )  	/// This command creates the minor white graph lines 
	ytitle("Local identity", color(black) size(medsmall) ) 				///
	xsc(range(0 1)) xtick(0 .2 .4 .6 .8 1)  xmtick(#20, tstyle(none) grid)    	/// 
	xtitle("Financial condition", ///
		color(black) size (medsmall) margin(tiny) bexpand) 							///
	title ("")																	///
	recastci(rarea)  															/// 
		ci1opts(fcolor(teal%50) lcolor(teal%0)) 									///
		ci2opts(fcolor(erose%50) lcolor(erose%0)) 									///
		ci3opts(fcolor(lavender%50) lcolor(lavender%0)) 									///	
	legend(pos(6) size(small) rows(1)  region(fcolor(white)) colgap(tiny) 								///
		order ( 4 "Low equality" 5 "Med equality"  6  "High equality"  ) 				/// 
			margin(tiny)  bexpand subtitle("", size(vsmall))) 					///
		name (pid_out, replace )
	graph export local_access_equality.png , replace

 

 
* Civil society x external locus of control


svy: regr local_identity01 c.conf_civilsoc01##c.ext_loc_control01
margins, at(conf_civilsoc01=(0(.1)1) ext_loc_control01=(0  1))
marginsplot, ///
    graphregion(ifcolor(white) fcolor(white)) ///
    ysc(range( .4 1)) ylabel(.4(.2)1) /// Adjust range and label spacing
    ymtick(none) /// Removes minor ticks
    ytitle("Local Identity", color(black) size(medsmall)) ///
    xsc(range(0 1)) xtick(0(.2)1, nogrid) ///
    xmtick(#20, tstyle(none) grid) ///
    xtitle("Confidence in Civil Society", color(black) size(medsmall) margin(tiny)) ///
    title("Interaction between confidence in civil society and external locus of control", ///
        color(black) size(medsmall) margin(medium)) ///
    recastci(rarea) ///
    ci1opts(fcolor(teal%30) lcolor(teal%0)) ///
    ci2opts(fcolor(erose%30) lcolor(erose%0)) ///
    legend(pos(6) size(small) rows(1) region(fcolor(white)) colgap(tiny) ///
    order(3 "Internal locus)" 4 "External locus)") ///
    margin(tiny)) ///
    name(civsoc_ext, replace)
graph export civsoc_ext.png, replace

*External locus of control and religiosity
svy: regr local_identity01 c.ext_loc_control01##c.religiosity_index01
margins, at (religiosity_index01=(0(.1)1) ext_loc_control01=(0 .5 1 ))
marginsplot, ///
    graphregion(ifcolor(white) fcolor(white)) ///
    ysc(range( .4 1)) ylabel(.4(.2)1) /// Adjust range and label spacing
    ymtick(none) /// Removes minor ticks
    ytitle("Local Identity", color(black) size(medsmall)) ///
    xsc(range(0 1)) xtick(0(.2)1, nogrid) ///
    xmtick(#20, tstyle(none) grid) ///
    xtitle("External Locus of Control", color(black) size(medsmall) margin(tiny)) ///
    title("Interaction between external locus of control and religiosity", ///
        color(black) size(medsmall) margin(medium)) ///
    recastci(rarea) ///
    ci1opts(fcolor(teal%30) lcolor(teal%0)) ///
    ci2opts(fcolor(erose%30) lcolor(erose%0)) ///
    legend(pos(6) size(small) rows(1) region(fcolor(white)) colgap(tiny) ///
    order(3 "Internal locus)" 4 "External locus)") ///
    margin(tiny)) ///
    name(civsoc_ext, replace)
graph export civsoc_ext.png, replace




*Economic Strain x religiosity
svy: regr local_identity01 c.economic_strain_index01##c.religiosity_index01
margins, at(economic_strain_index01=(0(.1)1) religiosity_index01=(0 .5 1))
marginsplot, ///
    graphregion(ifcolor(white) fcolor(white)) ///
    ysc(range( .4 1)) ylabel(.4(.2)1) /// Adjust range and label spacing
    ymtick(none) /// Removes minor ticks
    ytitle("Local Identity", color(black) size(medsmall)) ///
    xsc(range(0 1)) xtick(0(.2)1, nogrid) ///
    xmtick(#20, tstyle(none) grid) ///
    xtitle("Economic Strain", color(black) size(medsmall) margin(tiny)) ///
    title("Interaction between economic strain and religiosity", ///
        color(black) size(medsmall) margin(medium)) ///
    recastci(rarea) ///
     ci1opts(fcolor(teal%30) lcolor(teal%0)) ///
    ci2opts(fcolor(erose%30) lcolor(erose%0)) ///
    ci3opts(fcolor(lavender%30) lcolor(lavender%0)) ///
    legend(pos(6) size(small) rows(1) region(fcolor(white)) colgap(tiny) ///
        order(4 "Least Religious" 5 "Moderately Religious" 6 "Most Religious") margin(tiny)) ///
    name (rel_econstrain, replace)
graph export rel_econstrain.png, replace

	  

	  
	  
	  
	  
	  
mixed  local_identity01 fin_cond01  c.access_equal01#c.fin_cond01  [pweight=weight] || country: access_equal01, pweight(pwght)
margins, at(fin_cond01=(0(.1)1) access_equal01=(0  1))
marginsplot, ///
    graphregion(ifcolor(white) fcolor(white)) ///
    ysc(range( .4 1)) ylabel(.4(.2)1) /// Adjust range and label spacing
    ymtick(none) /// Removes minor ticks
    ytitle("Local Identity", color(black) size(medsmall)) ///
    xsc(range(0 1)) xtick(0(.2)1, nogrid) ///
    xmtick(#20, tstyle(none) grid) ///
    xtitle("Economic well-being", color(black) size(medsmall) margin(tiny)) ///
    title("Interaction between economic well being and country level equality of resources", ///
        color(black) size(medsmall) margin(medium)) ///
    recastci(rarea) ///
     ci1opts(fcolor(teal%30) lcolor(teal%0)) ///
    ci2opts(fcolor(erose%30) lcolor(erose%0)) ///
    legend(pos(6) size(small) rows(1) region(fcolor(white)) colgap(tiny) ///
        order(3 "Least equal" 4 "Most equal") margin(tiny)) ///
    name (access_econwell, replace)
graph export access_econwell.png, replace

mixed local_identity01 fin_cond01 c.access_equal01#c.fin_cond01 [pweight=weight] || country: access_equal01, pweight(pwght)
margins, at(fin_cond01=(0(.1)1) access_equal01=(0(.1)1)
marginsplot, ///
graphregion(ifcolor(white) fcolor(white)) ///
ysc(range(.1 .9)) ///
ylabel(.1(.5).9, labsize(medsmall) angle(0) ///
ymtick(none) ///
ytitle("Local Identity", color(black) size(medsmall)) ///
xsc(range(0 1)) xtick(0(.2)1, nogrid) ///
xmtick(#20, tstyle(none) grid) ///
xtitle("Economic well-being", color(black) size(medsmall) margin(tiny)) ///
title("Interaction between economic well being and country level equality of resources", ///
color(black) size(medsmall) margin(medium)) ///
recastci(rarea) ///
ci1opts(fcolor(teal%30) lcolor(teal%0)) ///
ci2opts(fcolor(erose%30) lcolor(erose%0)) ///
legend(pos(6) size(small) rows(1) region(fcolor(white)) colgap(tiny) ///
order(3 "Least equal" 4 "Most equal") margin(tiny)) ///
name(access_econwell, replace)
graph export access_econwell.png, replace


	  
	  
	  * Not significant 
mixed  local_identity01 governance_trust_index01  c.access_equal01#c.governance_trust_index01  [pweight=weight] || country: access_equal01, pweight(pwght)
margins, at(governance_trust_index01=(0(.1)1) access_equal01=(0  1))
marginsplot, ///
    graphregion(ifcolor(white) fcolor(white)) ///
    ysc(range( .4 1)) ylabel(.4(.2)1) /// Adjust range and label spacing
    ymtick(none) /// Removes minor ticks
    ytitle("Local Identity", color(black) size(medsmall)) ///
    xsc(range(0 1)) xtick(0(.2)1, nogrid) ///
    xmtick(#20, tstyle(none) grid) ///
    xtitle("Government trust", color(black) size(medsmall) margin(tiny)) ///
    title("Interaction between government trust and country level equality of resources", ///
        color(black) size(medsmall) margin(medium)) ///
    recastci(rarea) ///
     ci1opts(fcolor(teal%30) lcolor(teal%0)) ///
    ci2opts(fcolor(erose%30) lcolor(erose%0)) ///
    legend(pos(6) size(small) rows(1) region(fcolor(white)) colgap(tiny) ///
        order(3 "Least equal" 4 "Most equal") margin(tiny)) ///
    name (access_econwell, replace)
graph export access_econwell.png, replace
	  

	  
regress local_identity01 c.access_equal01rc##c.nationalism_index01
margins, at(access_equal01rc=(0(0.1)1) nationalism_index01=(0  1))
marginsplot, title("Interaction between equality and nationalism") legend(order(3 "Low" 4 "High")) xtitle("Access Equality") ytitle("Local identity centrality") 

*CI PLOT INTERACTIONS (shade)

regress local_identity01 c.access_equal01rc##c.governance_trust_index01
margins, at(access_equal01rc=(0(0.1)1) governance_trust_index01=(0 0.5 1))
marginsplot, title("Interaction Effects with Shaded Confidence Intervals") xtitle("Access Equality") ytitle("Peroseicted Local Identity") recastci(rarea) ciopts(color(gs12)) legend(order(1 "governance_trust_index01 = 0" 2 "0.5" 3 "1"))scheme(s2color)
 	  

	  
	  *interactions
mfp, select(0.05) dfdefault(3) alpha(1) : regress *variables*

*INTERACTION 

regress local_identity01 c.access_equal01rc##c.nationalism_index01
margins, at(access_equal01rc=(0(0.1)1) nationalism_index01=(0  1))
marginsplot, title("Interaction between equality and nationalism") legend(order(3 "Low" 4 "High")) xtitle("Access Equality") ytitle("Local identity centrality") 

*CI PLOT INTERACTIONS (shade)

regress local_identity01 c.access_equal01rc##c.governance_trust_index01
margins, at(access_equal01rc=(0(0.1)1) governance_trust_index01=(0 0.5 1))
marginsplot, title("Interaction Effects with Shaded Confidence Intervals") xtitle("Access Equality") ytitle("Peroseicted Local Identity") recastci(rarea) ciopts(color(gs12)) legend(order(1 "governance_trust_index01 = 0" 2 "0.5" 3 "1"))scheme(s2color)
 

coefplot ///
    (basic, keep(conf_civilsoc01 crime_vict01 economic_strain_index01 health01 ///
    ext_loc_control01 happysat_life01 value_work01 imp_family01 ///
    imp_friends01 social_trust_index01 ///
    corruption_local01 general_conf_inst01 religiosity_index01 ///
    foreign_born01 towntype townsize801) label("Multiple regression")) ///
    (conf_civilsoc01_biv crime_vict01_biv economic_strain_index01_biv ///
    health01_biv ext_loc_control01_biv happysat_life01_biv ///
    value_work01_biv imp_family01_biv imp_friends01_biv ///
    social_trust_index01_biv ///
    corruption_local01_biv general_conf_inst01_biv ///
    religiosity_index01_biv foreign_born01_biv towntype_biv townsize801_biv, ///
    label("Bivariate")) ///
    , drop(_cons) ///
    graphregion(ifcolor(white) fcolor(white) margin(l=1)) ///
    xline(0, lcolor(cranberry) lwidth(medthick)) ///
    xscale(range(-.4(.1).4)) ///
    xlabel(-.4(.1).4) ///
    xline(.26, lpattern(longdash) lwidth(medium) lcolor(cranberry%50)) ///
    xline(-.26, lpattern(longdash) lwidth(medium) lcolor(cranberry%50)) ///
    levels(95) ///
    coeflabels( ///
        conf_civilsoc01 = "Confidence in Civil Society" ///
        crime_vict01 = "Crime Victimization" ///
        economic_strain_index01 = "Economic Strain" ///
        health01 = "Health" ///
        ext_loc_control01 = "External Locus of Control" ///
        happysat_life01 = "Happiness" ///
        value_work01 = "Value Work" ///
        imp_family01 = "Importance of Family" ///
        imp_friends01 = "Importance of Friends" ///
        social_trust_index01 = "Social Trust" ///
        corruption_local01 = "Perception of Local Corruption" ///
        general_conf_inst01 = "General Confidence in Institutions" ///
        religiosity_index01 = "Religiosity" ///
        foreign_born01 = "Foreign Born" ///
        towntype = "Town Type" ///
        townsize801 = "Town Size", ///
        labsize(small)) ///
    groups( ///
        health01 happysat_life01 ext_loc_control01 foreign_born01 = "Personal Life Circumstances" ///
        imp_family01 imp_friends01 value_work01 social_trust_index01 = "Personality and Values" ///
        religiosity_index01 = "Religious Factors" ///
        conf_civilsoc01 general_conf_inst01 corruption_local01 = "Confidence in Government and Institutions" ///
        economic_strain_index01 = "Economic Factors" ///
        crime_vict01 = "Perceptions of Crime" ///
        towntype townsize801 = "Attributes of Town" ///
    ) ///
    legend(size(medium))
	
	*EXTRA*
	
	* Bivariate Regressions
foreach var in conf_civilsoc01 ///
    health01 ext_loc_control01 happysat_life01 /// Life circumstances
    value_work01 nei_tolerance01 rel_dogm01 tolerance_ntv01 religiosity_index01 /// Values
    imp_family01 imp_friends01 trust_meet01 trust_know01 trust01 memeng_manygroups01 ///
    corruption_local01 crime_vict01 ///
    general_conf_inst01 ///
    economic_strain_index01 econ_worr01 /// Economic situation
    towntype01 townsize801 age01 female educ01 {
    mixed local_identity01 `var' [pweight=weight] || country:, pweight(pwght)
    estimates store `var'_biv
}

* Multiple Regression
mixed local_identity01 health01 ext_loc_control01 happysat_life01 crime_vict01 /// Life circumstances
    value_work01 nei_tolerance01 rel_dogm01 tolerance_ntv01 religiosity_index01 /// Values
    imp_family01 imp_friends01 trust_meet01 trust_know01 trust01 memeng_manygroups01 /// Social capital
    corruption_local01 general_conf_inst01 conf_civilsoc01 /// Trust in institutions
    economic_strain_index01 econ_worr01 /// Economic situation
    towntype01 age01 female educ01 [pweight=weight] || country:, pweight(pwght)
estimates store multiple_regression

* Simplified svy regression
svy: regress local_identity01 health01 ext_loc_control01 happysat_life01 crime_vict01 ///
    religiosity_index01 value_work01 imp_family01 imp_friends01 trust_meet01 ///
    trust_know01 corruption_local01 general_conf_inst01 conf_civilsoc01 ///
    economic_strain_index01 female age01 educ01
estimates store svy_regression

* Reduced Model
svy: regress local_identity01 ext_loc_control01 health01 happysat_life01 /// Life circumstances
    religiosity_index01 value_work01 /// Values
    trust_meet01 imp_friends01 trust_know01 imp_family01 /// Social capital
    corruption_local01 general_conf_inst01 conf_civilsoc01 /// Trust in institutions
    fin_cond01 female age01 educ01
estimates store reduced_model

* Coefficient Plot
coefplot (multiple_regression, keep(ext_loc_control01 health01 happysat_life01 ///
    religiosity_index01 value_work01 trust_different01 imp_friends01 ///
    trust_know01 imp_family01 corruption_local01 general_conf_inst01 conf_civilsoc01 ///
    fin_cond01 female age01 educ01) label("Multiple Regression")) ///
    (svy_regression, label("Bivariate Regression")), ///
    drop(_cons) graphregion(fcolor(white) margin(l=1)) ///
    xline(0, lcolor(cranberry) lwidth(medthick)) ///
    xlabel(-.3(.1).3) xline(.25, lpattern(longdash) lwidth(medium) lcolor(cranberry%50)) ///
    xline(-.25, lpattern(longdash) lwidth(medium) lcolor(cranberry%50)) ///
    coeflabels(, labsize(vsmall) notick) ///
    headings(ext_loc_control01 = "{bf:Life circumstances}" religiosity_index01 = "{bf:Values}" ///
    trust_different01 = "{bf:Social capital}" corruption_local01 = "{bf:Trust in institutions}" ///
    female = "{bf:Demographics}", labsize(medsmall)) ///
    legend(size(medium)) name(locident, replace)
graph export locident.png, replace


*SAMECODECLAUDE

foreach var in happysat_life01 health01 ext_loc_control01 /// Life circumstances
    crime_vict01 economic_strain_index01 econ_worr01 foreign_born01 ///
    rel_dogm01 tolerance_ntv01 religiosity_index01 value_work01 nei_tolerance01 /// Values
    imp_family01 imp_friends01 social_trust_index01 memeng_onegroup01 memeng_manygroups01 /// Social Capital
    conf_civilsoc01 corruption_local01 general_conf_inst01 /// Trust in Institutions
    towntype01 townsize801 female age01 educ01 ///
{ 
    mixed local_identity01 `var' [pweight=weight] || country:, pweight(pwght)
    estimates store `var'_biv
}


* Multiple Regression
mixed local_identity01 ///
    happysat_life01 health01 ext_loc_control01 /// Life circumstances
    crime_vict01 economic_strain_index01 econ_worr01 foreign_born01///
	rel_dogm01 tolerance_ntv01 religiosity_index01 value_work01 nei_tolerance01 /// Values
    imp_family01 imp_friends01 social_trust_index01 memeng_onegroup01 memeng_manygroups01 /// Social Capital
    conf_civilsoc01 corruption_local01 general_conf_inst01 /// Trust in Institutions
    towntype01 townsize801 femalefemale age01 educ01 /// Demographics
    [pweight=weight] || country:, pweight(pwght)
estimates store multiple_regression

coefplot (multiple_regression, ///
    keep(happysat_life01 health01 ext_loc_control01 ///
    crime_vict01 economic_strain_index01 econ_worr01 foreign_born01///
	rel_dogm01 tolerance_ntv01 religiosity_index01 value_work01 nei_tolerance01 ///
    imp_family01 imp_friends01 social_trust_index01 memeng_onegroup01 memeng_manygroups01 ///
    conf_civilsoc01 corruption_local01 general_conf_inst01 ///
    towntype01 townsize801 female age01 educ01) label("Multiple Regression")) ///
    (happysat_life01_biv health01 ext_loc_control01_biv ///
    crime_vict01_biv economic_strain_index01_biv econ_worr01_biv foreign_born01_biv
	rel_dogm01_biv tolerance_ntv01_biv religiosity_index01_biv value_work01_biv nei_tolerance01_biv ///
    imp_family01_biv imp_friends01_biv social_trust_index01_biv memeng_onegroup01_biv memeng_manygroups01_biv ///
    conf_civilsoc01_biv corruption_local01_biv general_conf_inst01_biv ///
    towntype01_biv townsize801_biv female_biv age01_biv educ01_biv), label("Bivariate Regression")), ///
    drop(_cons) graphregion(fcolor(white) margin(l=1)) ///
    xline(0, lcolor(cranberry) lwidth(medthick)) ///
    xlabel(-.3(.1).3) xline(.25, lpattern(longdash) lwidth(medium) lcolor(cranberry%50)) ///
    xline(-.25, lpattern(longdash) lwidth(medium) lcolor(cranberry%50)) ///
    coeflabels(, labsize(vsmall) notick) ///
    headings(happysat_life01 = "{bf:Life circumstances}" rel_dogm01 = "{bf:Values}" ///
             imp_family01 = "{bf:Social capital}" conf_civilsoc01 = "{bf:Trust in institutions}" ///
             towntype01 = "{bf:Demographics}", labsize(medsmall)) ///
    legend(size(medium)) name(locident, replace)
graph export locident.png, replace



***PAPER***

* Bivariate Regressions
foreach var in happysat_life01 health01 ext_loc_control01 /// Life circumstances
    crime_vict01 economic_strain_index01 econ_worr01 foreign_born01 ///
    rel_dogm01 tolerance_ntv01 religiosity_index01 value_work01 nei_tolerance01 /// Values
    imp_family01 imp_friends01 social_trust_index01 memeng_onegroup01 memeng_manygroups01 /// Social Capital
    conf_civilsoc01 corruption_local01 general_conf_inst01 /// Trust in Institutions
    towntype01 townsize801 female age01 educ01 ///
{ 
    mixed local_identity01 `var' [pweight=weight] || country:, pweight(pwght)
    estimates store `var'_biv
}

* Multiple Regression
mixed local_identity01
    happysat_life01 health01 ext_loc_control01 
    crime_vict01 economic_strain_index01 econ_worr01 foreign_born01 
    rel_dogm01 tolerance_ntv01 religiosity_index01 value_work01 nei_tolerance01 
    imp_family01 imp_friends01 social_trust_index01 memeng_onegroup01 memeng_manygroups01 
    conf_civilsoc01 corruption_local01 general_conf_inst01 
    towntype01 townsize801 female age01 educ01 
    [pweight=weight] || country:, pweight(pwght)
estimates store multiple_regression

* Coefficient Plot
coefplot (multiple_regression, ///
    keep(happysat_life01 health01 ext_loc_control01 ///
    crime_vict01 economic_strain_index01 econ_worr01 foreign_born01 ///
    rel_dogm01 tolerance_ntv01 religiosity_index01 value_work01 nei_tolerance01 ///
    imp_family01 imp_friends01 social_trust_index01 memeng_onegroup01 memeng_manygroups01 ///
    conf_civilsoc01 corruption_local01 general_conf_inst01 ///
    towntype01 townsize801 female age01 educ01) label("Multiple Regression")) ///
    (happysat_life01_biv health01_biv ext_loc_control01_biv ///
    crime_vict01_biv economic_strain_index01_biv econ_worr01_biv foreign_born01_biv ///
    rel_dogm01_biv tolerance_ntv01_biv religiosity_index01_biv value_work01_biv nei_tolerance01_biv ///
    imp_family01_biv imp_friends01_biv social_trust_index01_biv memeng_onegroup01_biv memeng_manygroups01_biv ///
    conf_civilsoc01_biv corruption_local01_biv general_conf_inst01_biv ///
    towntype01_biv townsize801_biv female_biv age01_biv educ01_biv, label("Bivariate Regression")), ///
    drop(_cons) graphregion(fcolor(white) margin(l=1)) ///
    xline(0, lcolor(cranberry) lwidth(medthick)) ///
    xlabel(-.3(.1).3) xline(.25, lpattern(longdash) lwidth(medium) lcolor(cranberry%50)) ///
    xline(-.25, lpattern(longdash) lwidth(medium) lcolor(cranberry%50)) ///
    coeflabels(, labsize(vsmall) notick) ///
    headings(happysat_life01 = "{bf:Life circumstances}" rel_dogm01 = "{bf:Values}" ///
             imp_family01 = "{bf:Social capital}" conf_civilsoc01 = "{bf:Trust in institutions}" ///
             towntype01 = "{bf:Demographics}", labsize(medsmall)) ///
    legend(size(medium)) name(locident, replace)
graph export locident.png, replace


* First make sure all bivariate regressions are stored
foreach var in happysat_life01 health01 ext_loc_control01 /// Life circumstances
    crime_vict01 economic_strain_index01 econ_worr01 foreign_born01 ///
    rel_dogm01 tolerance_ntv01 religiosity_index01 value_work01 nei_tolerance01 /// Values
    imp_family01 imp_friends01 social_trust_index01 memeng_onegroup01 memeng_manygroups01 /// Social Capital
    conf_civilsoc01 corruption_local01 general_conf_inst01 /// Trust in Institutions
    towntype01 townsize801 female age01 educ01 ///
{ 
    mixed local_identity01 `var' [pweight=weight] || country:, pweight(pwght)
    estimates store `var'_biv
}

* Store multiple regression
mixed local_identity01 ///
    happysat_life01 health01 ext_loc_control01 /* Life circumstances */ ///
    crime_vict01 economic_strain_index01 econ_worr01 foreign_born01 /* Life circumstances */ ///
    rel_dogm01 tolerance_ntv01 religiosity_index01 value_work01 nei_tolerance01 /* Values */ ///
    imp_family01 imp_friends01 social_trust_index01 memeng_onegroup01 memeng_manygroups01 /* Social Capital */ ///
    conf_civilsoc01 corruption_local01 general_conf_inst01 /* Trust in Institutions */ ///
    towntype01 townsize801 female age01 educ01 /* Demographics */ ///
    [pweight=weight] || country:, pweight(pwght)
estimates store multiple_regression

* Create coefficient plot
coefplot ///
    (multiple_regression, label("Multiple Regression")) ///
    (happysat_life01_biv, label("Bivariate Regressions")) ///
    (health01_biv) ///
    (ext_loc_control01_biv) ///
    (crime_vict01_biv) ///
    (economic_strain_index01_biv) ///
    (econ_worr01_biv) ///
    (foreign_born01_biv) ///
    (rel_dogm01_biv) ///
    (tolerance_ntv01_biv) ///
    (religiosity_index01_biv) ///
    (value_work01_biv) ///
    (nei_tolerance01_biv) ///
    (imp_family01_biv) ///
    (imp_friends01_biv) ///
    (social_trust_index01_biv) ///
    (memeng_onegroup01_biv) ///
    (memeng_manygroups01_biv) ///
    (conf_civilsoc01_biv) ///
    (corruption_local01_biv) ///
    (general_conf_inst01_biv) ///
    (towntype01_biv) ///
    (townsize801_biv) ///
    (female_biv) ///
    (age01_biv) ///
    (educ01_biv), ///
    drop(_cons) graphregion(fcolor(white) margin(l=1)) ///
    xline(0, lcolor(cranberry) lwidth(medthick)) ///
    xlabel(-.3(.1).3) xline(.25, lpattern(longdash) lwidth(medium) lcolor(cranberry%50)) ///
    xline(-.25, lpattern(longdash) lwidth(medium) lcolor(cranberry%50)) ///
    coeflabels(, labsize(vsmall) notick) ///
    headings(happysat_life01 = "{bf:Life circumstances}" rel_dogm01 = "{bf:Values}" ///
             imp_family01 = "{bf:Social capital}" conf_civilsoc01 = "{bf:Trust in institutions}" ///
             towntype01 = "{bf:Demographics}", labsize(medsmall)) ///
    legend(size(medium)) name(locident, replace)
graph export locident.png, replace

* Create improved coefficient plot
coefplot ///
    (multiple_regression, color(navy) msymbol(D) ciopts(color(navy%40))) ///
    (happysat_life01_biv, color(crimson) msymbol(O)) ///
    (health01_biv, color(teal)) ///
    (ext_loc_control01_biv, color(green)) ///
    (crime_vict01_biv, color(orange)) ///
    (economic_strain_index01_biv, color(brown)) ///
    (econ_worr01_biv, color(purple)) ///
    (foreign_born01_biv, color(blue)) ///
    (rel_dogm01_biv, color(pink)) ///
    (tolerance_ntv01_biv, color(gray)) ///
    (religiosity_index01_biv, color(lime)) ///
    (value_work01_biv, color(magenta)) ///
    (nei_tolerance01_biv, color(cyan)) ///
    (imp_family01_biv, color(gold)) ///
    (imp_friends01_biv, color(silver)) ///
    (social_trust_index01_biv, color(steelblue)) ///
    (memeng_onegroup01_biv, color(khaki)) ///
    (memeng_manygroups01_biv, color(maroon)) ///
    (conf_civilsoc01_biv, color(olive)) ///
    (corruption_local01_biv, color(aqua)) ///
    (general_conf_inst01_biv, color(violet)) ///
    (towntype01_biv, color(indigo)) ///
    (townsize801_biv, color(turquoise)) ///
    (female_biv, color(plum)) ///
    (age01_biv, color(salmon)) ///
    (educ01_biv, color(peach)), ///
    drop(_cons) ///
    graphregion(fcolor(white) lcolor(white)) /// White background
    plotregion(margin(l=5 r=5 t=2 b=2)) /// Balanced margins
    xline(0, lcolor(black) lpattern(dash)) /// Zero line
    xlabel(-0.3(0.1)0.3, labsize(small)) /// Smaller X-axis labels
    xtitle("Coefficient Estimate", size(small)) /// Smaller X-axis title
    ylabel(, labsize(small) angle(horizontal)) /// Smaller Y-axis formatting
    coeflabels(, labsize(tiny) wrap(30)) /// Smaller coefficient labels with wrapping
    headings( ///
        happysat_life01 = "{bf:Life Circumstances}" ///
        rel_dogm01 = "{bf:Values}" ///
        imp_family01 = "{bf:Social Capital}" ///
        conf_civilsoc01 = "{bf:Trust in Institutions}" ///
        towntype01 = "{bf:Demographics}", ///
        labsize(small)) /// Smaller headings
    legend(size(small) position(6) ring(0) ///
        region(lcolor(none) fcolor(none)) ///
        order(1 "Multiple Regression" 2 "Bivariate Regressions") ///
        rows(1)) /// Smaller legend text and better placement
    ysize(12) xsize(8) /// Adjust graph size for readability
    name(locident_improved, replace)

* Export the graph
graph export locident_improved.png, width(3000) replace


estout *_biv full_model using "regression_results.rtf", ///
    cells(b(star fmt(3)) se(par fmt(3))) ///
    starlevels(* 0.05 ** 0.01 *** 0.001) ///
    label ///
    title("Bivariate and Multiple Regression Results") ///
    collabels("Bivariate" "Multiple") ///
    mlabels(none) ///
    stats(N r2_a, fmt(0 3) label("Observations" "Adjusted R²")) ///
    style(rtf) ///
    replace
	
	
* Create table using estout
estout *_biv full_model using "regression_results.rtf", ///
    cells(b(star fmt(3)) se(par fmt(3))) ///
    starlevels(* 0.05 ** 0.01 *** 0.001) ///
    label ///
    title("Bivariate and Multiple Regression Results") ///
    collabels("Bivariate" "Multiple") ///
    mlabels(none) ///
    stats(N r2_a, fmt(0 3) label("Observations" "Adjusted R²")) ///
    replace

* Alternative using esttab (often produces nicer formatting)
esttab *_biv full_model using "regression_results.rtf", ///
    b(3) se(3) star(* 0.05 ** 0.01 *** 0.001) ///
    label ///
    title("Bivariate and Multiple Regression Results") ///
    mtitles("Bivariate Models" "Full Model") ///
    stats(N r2_a, fmt(0 3) labels("Observations" "Adjusted R²")) ///
    addnote("* p<0.05, ** p<0.01, *** p<0.001") ///
    replace

	
	* Create regression table using esttab
esttab happysat_life01_biv health01_biv ext_loc_control01_biv /// Life circumstances
    crime_vict01_biv economic_strain_index01_biv econ_worr01_biv foreign_born01_biv ///
    rel_dogm01_biv tolerance_ntv01_biv religiosity_index01_biv value_work01_biv nei_tolerance01_biv /// Values
    imp_family01_biv imp_friends01_biv social_trust_index01_biv memeng_onegroup01_biv memeng_manygroups01_biv /// Social Capital
    conf_civilsoc01_biv corruption_local01_biv general_conf_inst01_biv /// Trust in Institutions
    towntype01_biv townsize801_biv female_biv age01_biv educ01_biv ///
    multiple_regression ///
    using "regression_results.rtf", ///
    b(3) se(3) star(* 0.05 ** 0.01 *** 0.001) /// Show coefficients, SEs, and significance stars
    label /// Use variable labels
    title("Bivariate and Multiple Regression Results") /// Title for the table
    mtitles("Bivariate Models" "Full Model") /// Titles for each model
    stats(N r2_a, fmt(0 3) labels("Observations" "Adjusted R²")) /// Add stats
    addnote("* p<0.05, ** p<0.01, *** p<0.001") /// Add notes for significance levels
    replace
