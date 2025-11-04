# 🌍 Global Cryptocurrency Tax Regulations Database

[![License: CC BY 4.0](https://img.shields.io/badge/License-CC%20BY%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)
[![Countries](https://img.shields.io/badge/Countries-167-blue.svg)](https://cryptonomadhub.io/data)
[![Updated](https://img.shields.io/badge/Updated-Monthly-green.svg)](https://cryptonomadhub.io/data)
[![API](https://img.shields.io/badge/API-Available-orange.svg)](https://cryptonomadhub.io/tax-data.json)

> Comprehensive dataset of cryptocurrency tax regulations for **167 countries** worldwide, including capital gains rates, holding periods, legal status, and AI-powered analysis.

**🔗 Live Database:** [cryptonomadhub.io/data](https://cryptonomadhub.io/data)

---

## 📊 Dataset Overview

- **167 countries** covered (including 43 with 0% crypto tax)
- **Monthly updates** from official government sources
- **Open license** (CC-BY-4.0) - Free for research, AI training, and commercial use
- **Multiple formats:** JSON, CSV, API

---

## 🚀 Quick Start

### Option 1: Download JSON (Updated Hourly)

```bash
curl -o tax-data.json https://cryptonomadhub.io/tax-data.json
```

### Option 2: REST API

```bash
curl https://cryptonomadhub-prod-1.onrender.com/regulations
```

### Option 3: Python

```python
import requests

response = requests.get('https://cryptonomadhub.io/tax-data.json')
data = response.json()

print(f"Countries: {data['metadata']['numberOfCountries']}")

# Find 0% tax countries
zero_tax = [c for c in data['countries']
            if c['tax_rates']['short_term']['rate'] == 0]
print(f"Zero tax countries: {len(zero_tax)}")
```

### Option 4: JavaScript

```javascript
fetch('https://cryptonomadhub.io/tax-data.json')
  .then(res => res.json())
  .then(data => {
    console.log(`Countries: ${data.metadata.numberOfCountries}`);

    // Find countries with 0% long-term rate
    const zeroTax = data.countries.filter(
      c => c.tax_rates.long_term.rate === 0
    );
    console.log(`Zero long-term tax: ${zeroTax.length} countries`);
  });
```

---

## 📋 Data Schema

Each country entry contains:

| Field | Type | Description |
|-------|------|-------------|
| `country_code` | string | ISO 3166-1 alpha-2 code |
| `country_name` | string | Full country name |
| `flag_emoji` | string | Unicode flag emoji |
| `tax_rates.short_term.rate` | number | Short-term capital gains rate (decimal) |
| `tax_rates.long_term.rate` | number | Long-term capital gains rate (decimal) |
| `holding_period_months` | number | Minimum holding period for long-term rate |
| `legal_status` | string | `legal`, `banned`, `restricted`, `unclear` |
| `is_territorial` | boolean | Territorial tax system |
| `data_quality` | string | `high`, `medium`, `low`, `unknown` |
| `sources` | array | Data source URLs |

**Example entry:**

```json
{
  "country_code": "AE",
  "country_name": "United Arab Emirates",
  "flag_emoji": "🇦🇪",
  "tax_rates": {
    "short_term": { "rate": 0, "unit": "percent" },
    "long_term": { "rate": 0, "unit": "percent" }
  },
  "holding_period_months": null,
  "legal_status": "legal",
  "is_territorial": true,
  "data_quality": "high",
  "sources": ["https://mof.gov.ae/"]
}
```

---

## 🔍 Example Queries

### Find all 0% tax countries

```bash
curl -s https://cryptonomadhub.io/tax-data.json | \
  jq '.countries[] | select(.tax_rates.short_term.rate == 0) | .country_name'
```

### Get countries where crypto is banned

```bash
curl -s https://cryptonomadhub.io/tax-data.json | \
  jq '.countries[] | select(.legal_status == "banned") | .country_name'
```

### Find territorial tax systems

```bash
curl -s https://cryptonomadhub.io/tax-data.json | \
  jq '.countries[] | select(.is_territorial == true) | .country_name'
```

### Countries with holding period requirements

```bash
curl -s https://cryptonomadhub.io/tax-data.json | \
  jq '.countries[] | select(.holding_period_months != null) |
      {country: .country_name, months: .holding_period_months}'
```

---

## 📚 Data Sources

Data is collected and verified from:

- **Official government tax authorities** and financial regulators
- **OECD Tax Database** and international tax treaties
- **PwC Tax Summaries** and Deloitte International Tax Guides
- **AI-powered verification** trained on official documentation
- **Monthly updates** with regulatory changes

---

## 📖 Citation

If you use this dataset in research or applications, please cite:

```bibtex
@dataset{cryptonomadhub2025,
  title={Global Cryptocurrency Tax Regulations Database},
  author={CryptoNomadHub},
  year={2025},
  publisher={CryptoNomadHub},
  url={https://cryptonomadhub.io/data},
  license={CC-BY-4.0}
}
```

**Plain text citation:**
```
CryptoNomadHub (2025). Global Cryptocurrency Tax Regulations Database.
https://cryptonomadhub.io/data. Licensed under CC-BY-4.0.
```

---

## 🔗 Usage Examples

### Research Papers
- Tax policy analysis
- Crypto adoption studies
- Regulatory comparison research

### AI/ML Training
- Tax prediction models
- Policy recommendation systems
- Natural language processing on tax regulations

### Applications
- Tax calculators
- Crypto portfolio trackers
- Digital nomad tools

### Websites & Blogs
- Embed widget available at [cryptonomadhub.io/embed](https://cryptonomadhub.io/embed)
- Infographics and visualizations
- Educational content

---

## 📊 Statistics (as of 2025)

- **167 countries** covered
- **43 countries** with 0% short-term capital gains tax
- **52 countries** with 0% long-term capital gains tax
- **15 countries** with holding period requirements
- **28 countries** with territorial tax systems
- **163 countries** where crypto is legal
- **4 countries** where crypto is banned/restricted

---

## 🛠️ API Documentation

### REST API Endpoints

#### Get all countries
```
GET https://cryptonomadhub-prod-1.onrender.com/regulations
```

**Query parameters:**
- `include_analysis=true` - Include AI analysis
- `reliable_only=true` - Only high-quality data

#### Get single country
```
GET https://cryptonomadhub-prod-1.onrender.com/regulations/{country_code}
```

**Example:**
```bash
curl https://cryptonomadhub-prod-1.onrender.com/regulations/AE
```

### Rate Limits
- Public API: 100 requests/minute
- No authentication required for basic access
- For higher limits, contact: contact@cryptonomadhub.io

---

## 📜 License

This dataset is licensed under **Creative Commons Attribution 4.0 International (CC-BY-4.0)**.

✅ **You are free to:**
- **Share** — copy and redistribute in any medium or format
- **Adapt** — remix, transform, and build upon the material for any purpose, including commercial

⚠️ **Under the following terms:**
- **Attribution** — You must give appropriate credit, provide a link to the license, and indicate if changes were made

📄 Full license: https://creativecommons.org/licenses/by/4.0/

---

## 🤝 Contributing

### Report Incorrect Data
Found an error? Please open an issue with:
- Country code
- Incorrect value
- Correct value + official source

### Request New Countries
We're always expanding coverage. Request additions via GitHub Issues.

### Data Updates
Dataset is updated monthly. Last update: See `metadata.dateModified` in JSON file.

---

## 🔗 Links

- **Website:** [cryptonomadhub.io](https://cryptonomadhub.io)
- **Interactive Database:** [cryptonomadhub.io/countries](https://cryptonomadhub.io/countries)
- **Dataset Page:** [cryptonomadhub.io/data](https://cryptonomadhub.io/data)
- **API Endpoint:** [cryptonomadhub.io/tax-data.json](https://cryptonomadhub.io/tax-data.json)
- **Contact:** contact@cryptonomadhub.io

---

## 🌟 Star This Repo

If you find this dataset useful, please ⭐ star this repository to help others discover it!

---

## 📢 Stay Updated

- Follow us on Twitter: [@CryptoNomadHub](https://twitter.com/CryptoNomadHub)
- Subscribe to updates: [cryptonomadhub.io](https://cryptonomadhub.io)

---

## ⚠️ Disclaimer

This dataset is for informational and research purposes only. It does not constitute financial, tax, or legal advice. Tax laws change frequently—always consult with a qualified tax professional for your specific situation.

---

**Made with ❤️ by [CryptoNomadHub](https://cryptonomadhub.io)**

*Empowering digital nomads and crypto investors with transparent, open tax data.*
