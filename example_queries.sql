-- top 5 composers
SELECT * FROM ingenium.sp_top_figures('Western Music', 5);

-- who was active in the Renaissance?
SELECT * FROM ingenium.sp_figures_by_epoch('Renaissance');

-- cross-domain figures (Newton, Aristotle, Galileo...)
SELECT * FROM ingenium.v_cross_domain_figures;

-- meta-invention impact
SELECT * FROM ingenium.sp_meta_invention_impact();
