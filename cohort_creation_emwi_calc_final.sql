%sql

------COHORT CREATION USING INVESTIGATOR'S SPECIFIC INCLUSION CRITERIA------

DROP TABLE IF EXISTS cohort;
CREATE TABLE cohort AS
WITH PatientAge AS (
    SELECT 
        p.person_id,
        2011 - p.year_of_birth AS age
    FROM 
        ucddp.omop.person p
),
OutpatientEncounters AS (
    SELECT 
        v.person_id,
        COUNT(*) AS encounter_count
    FROM 
        ucddp.omop.visit_occurrence v
    WHERE 
        v.visit_concept_id IN (9202, 581477, 5083) 
        AND v.visit_start_date BETWEEN '2012-01-01' AND '2024-12-31'
    GROUP BY 
        v.person_id
)
SELECT 
    pa.person_id
FROM 
    PatientAge pa
JOIN 
    OutpatientEncounters oe 
    ON pa.person_id = oe.person_id
WHERE 
    pa.age >= 18
    AND oe.encounter_count >= 2;

------MASTER MERGE OF ALL 76 DIAGNOSIS TABLES------

DROP TABLE IF EXISTS master;
CREATE TABLE master AS
SELECT 
    COALESCE(
        t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, 
        t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, 
        t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, 
        t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id,
        t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id,
        t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id,
        t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id,
        t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id,
        t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id,
        t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id,
        t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id,
        t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id,
        t61.person_id, t62.person_id, t63.person_id, t64.person_id, t65.person_id,
        t66.person_id, t67.person_id, t68.person_id, t69.person_id, t70.person_id,
        t71.person_id, t72.person_id, t73.person_id, t74.person_id, t75.person_id, 
        t76.person_id
    ) AS person_id,
    CASE WHEN t1.person_id IS NOT NULL THEN 1 ELSE 0 END AS als,
    CASE WHEN t2.person_id IS NOT NULL THEN 1 ELSE 0 END AS anemia,
    CASE WHEN t3.person_id IS NOT NULL THEN 1 ELSE 0 END AS aneurysm,
    CASE WHEN t4.person_id IS NOT NULL THEN 1 ELSE 0 END AS angina,
    CASE WHEN t5.person_id IS NOT NULL THEN 1 ELSE 0 END AS anxiety,
    CASE WHEN t6.person_id IS NOT NULL THEN 1 ELSE 0 END AS arrhythmias,
    CASE WHEN t7.person_id IS NOT NULL THEN 1 ELSE 0 END AS asthma,
    CASE WHEN t8.person_id IS NOT NULL THEN 1 ELSE 0 END AS aicd,
    CASE WHEN t9.person_id IS NOT NULL THEN 1 ELSE 0 END AS barretts_esophagus,
    CASE WHEN t10.person_id IS NOT NULL THEN 1 ELSE 0 END AS bladdercancer,
    CASE WHEN t11.person_id IS NOT NULL THEN 1 ELSE 0 END AS blood_cancers,
    CASE WHEN t12.person_id IS NOT NULL THEN 1 ELSE 0 END AS breastcancer,
    CASE WHEN t13.person_id IS NOT NULL THEN 1 ELSE 0 END AS calculus,
    CASE WHEN t14.person_id IS NOT NULL THEN 1 ELSE 0 END AS cataract,
    CASE WHEN t15.person_id IS NOT NULL THEN 1 ELSE 0 END AS cerebrovascular_disease,
    CASE WHEN t16.person_id IS NOT NULL THEN 1 ELSE 0 END AS cervical_cancer,
    CASE WHEN t17.person_id IS NOT NULL THEN 1 ELSE 0 END AS ckd,
    CASE WHEN t18.person_id IS NOT NULL THEN 1 ELSE 0 END AS copd,
    CASE WHEN t19.person_id IS NOT NULL THEN 1 ELSE 0 END AS cirrhosis_liver,
    CASE WHEN t20.person_id IS NOT NULL THEN 1 ELSE 0 END AS colon_polyp,
    CASE WHEN t21.person_id IS NOT NULL THEN 1 ELSE 0 END AS colorectal_cancer,
    CASE WHEN t22.person_id IS NOT NULL THEN 1 ELSE 0 END AS chf,
    CASE WHEN t23.person_id IS NOT NULL THEN 1 ELSE 0 END AS cabg,
    CASE WHEN t24.person_id IS NOT NULL THEN 1 ELSE 0 END AS cad,
    CASE WHEN t25.person_id IS NOT NULL THEN 1 ELSE 0 END AS dementia,
    CASE WHEN t26.person_id IS NOT NULL THEN 1 ELSE 0 END AS depression,
    CASE WHEN t27.person_id IS NOT NULL THEN 1 ELSE 0 END AS diabetes,
    CASE WHEN t28.person_id IS NOT NULL THEN 1 ELSE 0 END AS disc_disorders,
    CASE WHEN t29.person_id IS NOT NULL THEN 1 ELSE 0 END AS diverticulosis,
    CASE WHEN t30.person_id IS NOT NULL THEN 1 ELSE 0 END AS dysmenorrhea,
    CASE WHEN t31.person_id IS NOT NULL THEN 1 ELSE 0 END AS hyperlipidemia,
    CASE WHEN t32.person_id IS NOT NULL THEN 1 ELSE 0 END AS endometriosis,
    CASE WHEN t33.person_id IS NOT NULL THEN 1 ELSE 0 END AS ed,
    CASE WHEN t34.person_id IS NOT NULL THEN 1 ELSE 0 END AS gallstones,
    CASE WHEN t35.person_id IS NOT NULL THEN 1 ELSE 0 END AS glaucoma,
    CASE WHEN t36.person_id IS NOT NULL THEN 1 ELSE 0 END AS gout,
    CASE WHEN t37.person_id IS NOT NULL THEN 1 ELSE 0 END AS hepatitis,
    CASE WHEN t38.person_id IS NOT NULL THEN 1 ELSE 0 END AS hypertension,
    CASE WHEN t39.person_id IS NOT NULL THEN 1 ELSE 0 END AS hipfrac,
    CASE WHEN t40.person_id IS NOT NULL THEN 1 ELSE 0 END AS hip_replacement_surgery,
    CASE WHEN t41.person_id IS NOT NULL THEN 1 ELSE 0 END AS hiv,
    CASE WHEN t42.person_id IS NOT NULL THEN 1 ELSE 0 END AS hyperthyroid,
    CASE WHEN t43.person_id IS NOT NULL THEN 1 ELSE 0 END AS hypothyroid,
    CASE WHEN t44.person_id IS NOT NULL THEN 1 ELSE 0 END AS ibd,
    CASE WHEN t45.person_id IS NOT NULL THEN 1 ELSE 0 END AS cystitis,
    CASE WHEN t46.person_id IS NOT NULL THEN 1 ELSE 0 END AS knee_replacement_surgery,
    CASE WHEN t47.person_id IS NOT NULL THEN 1 ELSE 0 END AS liver_cancer,
    CASE WHEN t48.person_id IS NOT NULL THEN 1 ELSE 0 END AS lungcancer,
    CASE WHEN t49.person_id IS NOT NULL THEN 1 ELSE 0 END AS macular_degeneration,
    CASE WHEN t50.person_id IS NOT NULL THEN 1 ELSE 0 END AS migraine,
    CASE WHEN t51.person_id IS NOT NULL THEN 1 ELSE 0 END AS ms,
    CASE WHEN t52.person_id IS NOT NULL THEN 1 ELSE 0 END AS mi,
    CASE WHEN t53.person_id IS NOT NULL THEN 1 ELSE 0 END AS osteoarthritis,
    CASE WHEN t54.person_id IS NOT NULL THEN 1 ELSE 0 END AS osteoporosis,
    CASE WHEN t55.person_id IS NOT NULL THEN 1 ELSE 0 END AS othercancers,
    CASE WHEN t56.person_id IS NOT NULL THEN 1 ELSE 0 END AS other_neuro_disorders,
    CASE WHEN t57.person_id IS NOT NULL THEN 1 ELSE 0 END AS ovariancancer,
    CASE WHEN t58.person_id IS NOT NULL THEN 1 ELSE 0 END AS pancreatitis,
    CASE WHEN t59.person_id IS NOT NULL THEN 1 ELSE 0 END AS paralytic_syndrome,
    CASE WHEN t60.person_id IS NOT NULL THEN 1 ELSE 0 END AS parkinson,
    CASE WHEN t61.person_id IS NOT NULL THEN 1 ELSE 0 END AS pcos,
    CASE WHEN t62.person_id IS NOT NULL THEN 1 ELSE 0 END AS pad,
    CASE WHEN t63.person_id IS NOT NULL THEN 1 ELSE 0 END AS pms,
    CASE WHEN t64.person_id IS NOT NULL THEN 1 ELSE 0 END AS prostatecancer,
    CASE WHEN t65.person_id IS NOT NULL THEN 1 ELSE 0 END AS restless_legs,
    CASE WHEN t66.person_id IS NOT NULL THEN 1 ELSE 0 END AS rheumatoid_arthritis,
    CASE WHEN t67.person_id IS NOT NULL THEN 1 ELSE 0 END AS seizure,
    CASE WHEN t68.person_id IS NOT NULL THEN 1 ELSE 0 END AS substanceuse,
    CASE WHEN t69.person_id IS NOT NULL THEN 1 ELSE 0 END AS sle,
    CASE WHEN t70.person_id IS NOT NULL THEN 1 ELSE 0 END AS transient_ischemic_attack,
    CASE WHEN t71.person_id IS NOT NULL THEN 1 ELSE 0 END AS ulcer,
    CASE WHEN t72.person_id IS NOT NULL THEN 1 ELSE 0 END AS uterinecancer,
    CASE WHEN t73.person_id IS NOT NULL THEN 1 ELSE 0 END AS fibroids,
    CASE WHEN t74.person_id IS NOT NULL THEN 1 ELSE 0 END AS valvularheartdis,
    CASE WHEN t75.person_id IS NOT NULL THEN 1 ELSE 0 END AS venous_thromboembolism,
    CASE WHEN t76.person_id IS NOT NULL THEN 1 ELSE 0 END AS vertebralfrac
FROM als t1
FULL OUTER JOIN anemia t2 ON t1.person_id = t2.person_id
FULL OUTER JOIN aneurysm t3 ON COALESCE(t1.person_id, t2.person_id) = t3.person_id
FULL OUTER JOIN angina t4 ON COALESCE(t1.person_id, t2.person_id, t3.person_id) = t4.person_id
FULL OUTER JOIN anxiety t5 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id) = t5.person_id
FULL OUTER JOIN arrhythmias t6 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id) = t6.person_id
FULL OUTER JOIN asthma t7 on COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id) = t7.person_id
FULL OUTER JOIN aicd t8 on COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id) = t8.person_id
FULL OUTER JOIN barretts_esophagus t9 on COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id) = t9.person_id
FULL OUTER JOIN bladdercancer t10 on COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id) = t10.person_id 
FULL OUTER JOIN blood_cancers t11 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id) = t11.person_id
FULL OUTER JOIN breastcancer t12 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id) = t12.person_id
FULL OUTER JOIN calculus t13 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id) = t13.person_id
FULL OUTER JOIN cataract t14 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id) = t14.person_id
FULL OUTER JOIN cerebrovascular_disease t15 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id) = t15.person_id
FULL OUTER JOIN cervical_cancer t16 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id) = t16.person_id
FULL OUTER JOIN ckd t17 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id) = t17.person_id
FULL OUTER JOIN copd t18 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id) = t18.person_id
FULL OUTER JOIN cirrhosis_liver t19 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id) = t19.person_id
FULL OUTER JOIN colon_polyp t20 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id) = t20.person_id
FULL OUTER JOIN colorectal_cancer t21 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id) = t21.person_id
FULL OUTER JOIN chf t22 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id) = t22.person_id
FULL OUTER JOIN cabg t23 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id) = t23.person_id
FULL OUTER JOIN cad t24 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id) = t24.person_id
FULL OUTER JOIN dementia t25 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id) = t25.person_id
FULL OUTER JOIN depression t26 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id) = t26.person_id
FULL OUTER JOIN diabetes t27 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id) = t27.person_id
FULL OUTER JOIN disc_disorders t28 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id) = t28.person_id
FULL OUTER JOIN diverticulosis t29 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id) = t29.person_id
FULL OUTER JOIN dysmenorrhea t30 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id) = t30.person_id
FULL OUTER JOIN hyperlipidemia t31 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id) = t31.person_id
FULL OUTER JOIN endometriosis t32 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id) = t32.person_id
FULL OUTER JOIN ed t33 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id) = t33.person_id
FULL OUTER JOIN gallstones t34 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id) = t34.person_id
FULL OUTER JOIN glaucoma t35 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id) = t35.person_id
FULL OUTER JOIN gout t36 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id) = t36.person_id
FULL OUTER JOIN hepatitis t37 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id) = t37.person_id
FULL OUTER JOIN hypertension t38 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id) = t38.person_id
FULL OUTER JOIN hipfrac t39 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id) = t39.person_id
FULL OUTER JOIN hip_replacement_surgery t40 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id) = t40.person_id
FULL OUTER JOIN hiv t41 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id) = t41.person_id
FULL OUTER JOIN hyperthyroid t42 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id) = t42.person_id
FULL OUTER JOIN hypothyroid t43 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id) = t43.person_id
FULL OUTER JOIN ibd t44 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id) = t44.person_id
FULL OUTER JOIN cystitis t45 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id) = t45.person_id
FULL OUTER JOIN knee_replacement_surgery t46 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id) = t46.person_id
FULL OUTER JOIN liver_cancer t47 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id) = t47.person_id
FULL OUTER JOIN lungcancer t48 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id) = t48.person_id
FULL OUTER JOIN macular_degeneration t49 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id) = t49.person_id
FULL OUTER JOIN migraine t50 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id) = t50.person_id
FULL OUTER JOIN ms t51 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id) = t51.person_id
FULL OUTER JOIN mi t52 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id) = t52.person_id
FULL OUTER JOIN osteoarthritis t53 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id) = t53.person_id
FULL OUTER JOIN osteoporosis t54 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id) = t54.person_id
FULL OUTER JOIN othercancers t55 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id) = t55.person_id
FULL OUTER JOIN other_neuro_disorders t56 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id) = t56.person_id
FULL OUTER JOIN ovariancancer t57 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id) = t57.person_id
FULL OUTER JOIN pancreatitis t58 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id) = t58.person_id
FULL OUTER JOIN paralytic_syndrome t59 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id) = t59.person_id
FULL OUTER JOIN parkinson t60 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id) = t60.person_id
FULL OUTER JOIN pcos t61 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id) = t61.person_id
FULL OUTER JOIN pad t62 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id) = t62.person_id
FULL OUTER JOIN pms t63 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id) = t63.person_id
FULL OUTER JOIN prostatecancer t64 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id) = t64.person_id
FULL OUTER JOIN restless_legs t65 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id, t64.person_id) = t65.person_id
FULL OUTER JOIN rheumatoid_arthritis t66 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id, t64.person_id, t65.person_id) = t66.person_id
FULL OUTER JOIN seizure t67 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id, t64.person_id, t65.person_id, t66.person_id) = t67.person_id
FULL OUTER JOIN substanceuse t68 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id, t64.person_id, t65.person_id, t66.person_id, t67.person_id) = t68.person_id
FULL OUTER JOIN sle t69 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id, t64.person_id, t65.person_id, t66.person_id, t67.person_id, t68.person_id) = t69.person_id
FULL OUTER JOIN transient_ischemic_attack t70 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id, t64.person_id, t65.person_id, t66.person_id, t67.person_id, t68.person_id, t69.person_id) = t70.person_id
FULL OUTER JOIN ulcer t71 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id, t64.person_id, t65.person_id, t66.person_id, t67.person_id, t68.person_id, t69.person_id, t70.person_id) = t71.person_id
FULL OUTER JOIN uterinecancer t72 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id, t64.person_id, t65.person_id, t66.person_id, t67.person_id, t68.person_id, t69.person_id, t70.person_id, t71.person_id) = t72.person_id
FULL OUTER JOIN fibroids t73 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id, t64.person_id, t65.person_id, t66.person_id, t67.person_id, t68.person_id, t69.person_id, t70.person_id, t71.person_id, t72.person_id) = t73.person_id
FULL OUTER JOIN valvularheartdis t74 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id, t64.person_id, t65.person_id, t66.person_id, t67.person_id, t68.person_id, t69.person_id, t70.person_id, t71.person_id, t72.person_id, t73.person_id) = t74.person_id
FULL OUTER JOIN venous_thromboembolism t75 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id, t64.person_id, t65.person_id, t66.person_id, t67.person_id, t68.person_id, t69.person_id, t70.person_id, t71.person_id, t72.person_id, t73.person_id, t74.person_id) = t75.person_id
FULL OUTER JOIN vertebralfrac t76 ON COALESCE(t1.person_id, t2.person_id, t3.person_id, t4.person_id, t5.person_id, t6.person_id, t7.person_id, t8.person_id, t9.person_id, t10.person_id, t11.person_id, t12.person_id, t13.person_id, t14.person_id, t15.person_id, t16.person_id, t17.person_id, t18.person_id, t19.person_id, t20.person_id, t21.person_id, t22.person_id, t23.person_id, t24.person_id, t25.person_id, t26.person_id, t27.person_id, t28.person_id, t29.person_id, t30.person_id, t31.person_id, t32.person_id, t33.person_id, t34.person_id, t35.person_id, t36.person_id, t37.person_id, t38.person_id, t39.person_id, t40.person_id, t41.person_id, t42.person_id, t43.person_id, t44.person_id, t45.person_id, t46.person_id, t47.person_id, t48.person_id, t49.person_id, t50.person_id, t51.person_id, t52.person_id, t53.person_id, t54.person_id, t55.person_id, t56.person_id, t57.person_id, t58.person_id, t59.person_id, t60.person_id, t61.person_id, t62.person_id, t63.person_id, t64.person_id, t65.person_id, t66.person_id, t67.person_id, t68.person_id, t69.person_id, t70.person_id, t71.person_id, t72.person_id, t73.person_id, t74.person_id, t75.person_id) = t76.person_id
ORDER BY person_id;

------SUBSET MASTER DATASET TO PATIENTS IN OUR COHORT------

DROP TABLE IF EXISTS master_merged;
CREATE TABLE master_merged AS
SELECT a.person_id, b.als, b.anemia, b.aneurysm, b.angina, b.anxiety, b.arrhythmias, b.asthma, b.aicd, b.barretts_esophagus, b.bladdercancer, b.blood_cancers, b.breastcancer, b.calculus, b.cataract, b.cerebrovascular_disease, b.cervical_cancer, b.ckd, b.copd, b.cirrhosis_liver, b.colon_polyp, b.colorectal_cancer, b.chf, b.cabg, b.cad, b.dementia, b.depression, b.diabetes, b.disc_disorders, b.diverticulosis, b.dysmenorrhea, b.hyperlipidemia, b.endometriosis, b.ed, b.gallstones, b.glaucoma, b.gout, b.hepatitis, b.hypertension, b.hipfrac, b.hip_replacement_surgery, b.hiv, b.hyperthyroid, b.hypothyroid, b.ibd, b.cystitis, b.knee_replacement_surgery, b.liver_cancer, b.lungcancer, b.macular_degeneration, b.migraine, b.ms, b.mi, b.osteoarthritis, b.osteoporosis, b.othercancers, b.other_neuro_disorders, b.ovariancancer, b.pancreatitis, b.paralytic_syndrome, b.parkinson, b.pcos, b.pad, b.pms, b.prostatecancer, b.restless_legs, b.rheumatoid_arthritis, b.seizure, b.substanceuse, b.sle, b.transient_ischemic_attack, b.ulcer, b.uterinecancer, b.fibroids, b.valvularheartdis, b.venous_thromboembolism, b.vertebralfrac
FROM cohort a
LEFT JOIN master b ON a.person_id = b.person_id;

UPDATE master_merged
  SET 
    als = COALESCE(als, 0),
    anemia = COALESCE(anemia, 0),
    aneurysm = COALESCE(aneurysm, 0),
    angina = COALESCE(angina, 0),
    anxiety = COALESCE(anxiety, 0),
    arrhythmias = COALESCE(arrhythmias, 0),
    asthma = COALESCE(asthma, 0),
    aicd = COALESCE(aicd, 0),
    barretts_esophagus = COALESCE(barretts_esophagus, 0),
    bladdercancer = COALESCE(bladdercancer, 0),
    blood_cancers = COALESCE(blood_cancers, 0),
    breastcancer = COALESCE(breastcancer, 0),
    calculus = COALESCE(calculus, 0),
    cataract = COALESCE(cataract, 0),
    cerebrovascular_disease = COALESCE(cerebrovascular_disease, 0),
    cervical_cancer = COALESCE(cervical_cancer, 0),
    ckd = COALESCE(ckd, 0),
    copd = COALESCE(copd, 0),
    cirrhosis_liver = COALESCE(cirrhosis_liver, 0),
    colon_polyp = COALESCE(colon_polyp, 0),
    colorectal_cancer = COALESCE(colorectal_cancer, 0),
    chf = COALESCE(chf, 0),
    cabg = COALESCE(cabg, 0),
    cad = COALESCE(cad, 0),
    dementia = COALESCE(dementia, 0),
    depression = COALESCE(depression, 0),
    diabetes = COALESCE(diabetes, 0),
    disc_disorders = COALESCE(disc_disorders, 0),
    diverticulosis = COALESCE(diverticulosis, 0),
    dysmenorrhea = COALESCE(dysmenorrhea, 0),
    hyperlipidemia = COALESCE(hyperlipidemia, 0),
    endometriosis = COALESCE(endometriosis, 0),
    ed = COALESCE(ed, 0),
    gallstones = COALESCE(gallstones, 0),
    glaucoma = COALESCE(glaucoma, 0),
    gout = COALESCE(gout, 0),
    hepatitis = COALESCE(hepatitis, 0),
    hypertension = COALESCE(hypertension, 0),
    hipfrac = COALESCE(hipfrac, 0),
    hip_replacement_surgery = COALESCE(hip_replacement_surgery, 0),
    hiv = COALESCE(hiv, 0),
    hyperthyroid = COALESCE(hyperthyroid, 0),
    hypothyroid = COALESCE(hypothyroid, 0),
    ibd = COALESCE(ibd, 0),
    cystitis = COALESCE(cystitis, 0),
    knee_replacement_surgery = COALESCE(knee_replacement_surgery, 0),
    liver_cancer = COALESCE(liver_cancer, 0),
    lungcancer = COALESCE(lungcancer, 0),
    macular_degeneration = COALESCE(macular_degeneration, 0),
    migraine = COALESCE(migraine, 0),
    ms = COALESCE(ms, 0),
    mi = COALESCE(mi, 0),
    osteoarthritis = COALESCE(osteoarthritis, 0),
    osteoporosis = COALESCE(osteoporosis, 0),
    othercancers = COALESCE(othercancers, 0),
    other_neuro_disorders = COALESCE(other_neuro_disorders, 0),
    ovariancancer = COALESCE(ovariancancer, 0),
    pancreatitis = COALESCE(pancreatitis, 0),
    paralytic_syndrome = COALESCE(paralytic_syndrome, 0),
    parkinson = COALESCE(parkinson, 0),
    pcos = COALESCE(pcos, 0),
    pad = COALESCE(pad, 0),
    pms = COALESCE(pms, 0),
    prostatecancer = COALESCE(prostatecancer, 0),
    restless_legs = COALESCE(restless_legs, 0),
    rheumatoid_arthritis = COALESCE(rheumatoid_arthritis, 0),
    seizure = COALESCE(seizure, 0),
    substanceuse = COALESCE(substanceuse, 0),
    sle = COALESCE(sle, 0),
    transient_ischemic_attack = COALESCE(transient_ischemic_attack, 0),
    ulcer = COALESCE(ulcer, 0),
    uterinecancer = COALESCE(uterinecancer, 0),
    fibroids = COALESCE(fibroids, 0),
    valvularheartdis = COALESCE(valvularheartdis, 0),
    venous_thromboembolism = COALESCE(venous_thromboembolism, 0),
    vertebralfrac = COALESCE(vertebralfrac, 0);

------CREATE EMWI INDEX IN SUBSETTED MASTER DATASET------

ALTER TABLE master_merged
ADD COLUMN emwi DECIMAL(10,3);

UPDATE master_merged
SET emwi = 7.45*als +1.82*anemia +1.96*aneurysm +2.20*angina +1.29*anxiety +1.33*arrhythmias +1.62*asthma +1.57*aicd +0.284*barretts_esophagus +0.99*bladdercancer +1.32*blood_cancers +0.886*breastcancer +0.291*calculus +0.288*cataract +3.79*cerebrovascular_disease +0.723*cervical_cancer +3.98*ckd +4.32*copd +4.30*cirrhosis_liver +0.010*colon_polyp +1.18*colorectal_cancer +4.77*chf +0.724*cabg +1.73*cad +6.10*dementia +1.29*depression +2.67*diabetes +3.27*disc_disorders +0.624*diverticulosis +0.142*dysmenorrhea +0.343*hyperlipidemia +0.142*endometriosis +1.22*ed +0.929*gallstones +0.427*glaucoma +1.34*gout +0.293*hepatitis +1.53*hypertension +3.56*hipfrac +3.55*hip_replacement_surgery +2.91*hiv +0.149*hyperthyroid +0.808*hypothyroid +1.07*ibd +0.879*cystitis +9.11*knee_replacement_surgery +1.76*liver_cancer +6.25*lungcancer +0.564*macular_degeneration +0.614*migraine +10.6*ms +1.73*mi +3.52*osteoarthritis +0.997*osteoporosis +1.76*othercancers +3.79*other_neuro_disorders +1.87*ovariancancer +0.675*pancreatitis +8.135*paralytic_syndrome +8.82*parkinson +0.640*pcos +3.25*pad +0.412*pms +0.402*prostatecancer +2.23*restless_legs +3.79*rheumatoid_arthritis +0.841*seizure +1.37*substanceuse +3.02*sle +1.24*transient_ischemic_attack +1.08*ulcer +0.753*uterinecancer +0.029*fibroids +0.416*valvularheartdis +1.98*venous_thromboembolism +2.07*vertebralfrac;