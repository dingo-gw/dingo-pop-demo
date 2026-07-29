import pickle

latex_dict = {
    "mmin": r"$m_{\text{min}}\,[M_\odot]$",
    "mmax": r"$m_{\text{max}}\,[M_\odot]$",
    "H0": r"$H_0$" + '\n' +r"$[\mathrm{km\,s^{-1}\,Mpc^{-1}}]$",
    "alpha": r"$\alpha$",
    "beta": r"$\beta$",
    "delta_m": r"$\delta_m\,[M_\odot]$",
    "lambda_peak": r"$\lambda_{\text{g}}$",
    "sigma_g": r"$\sigma_{\text{g}}\,[M_\odot]$",
    "mu_g": r"$\mu_{\text{g}}\,[M_\odot]$",
    "hubble_constant": r"$H_0$" + '\n' +r"$[\mathrm{km\,s^{-1}\,Mpc^{-1}}]$",
}
latex_dict['minimum_mass'] = latex_dict['mmin']
latex_dict['maximum_mass'] = latex_dict['mmax']

def load_injection_event(population_filename, number_events):

    """
    This loads the raw data from the dingo-populations injections (including waveforms, asds, etc.). 

    """

    with open(population_filename, 'rb') as file:
        inj = pickle.load(file)

    return get_ith_to_jth_event_from_injection(0, number_events, inj)

def get_ith_to_jth_event_from_injection(i, j, inj):

    dict_out = {k: inj[k] for k in ['parameters', 'asds', 'waveform', 'hyperparameters']}

    dict_out['parameters'] = {
        k: v[list(range(i, j))]
        for k, v in dict_out['parameters'].items()
    }

    for k in ['asds', 'waveform']:
        dict_out[k] = {
            k: v[list(range(i, j))]
            for k, v in dict_out[k].items()
        }

    return dict_out

def get_column_mapping_dingo_pop_to_icarogw():
    
    column_mapping = {'minimum_mass': 'mmin', 'maximum_mass': 'mmax', 'hubble_constant': 'H0', 'alpha': 'alpha', 'beta': 'beta'}
    for k in ['delta_m', 'lambda_peak', 'mu_g', 'sigma_g']:
        column_mapping[k] = k
        
    return column_mapping
