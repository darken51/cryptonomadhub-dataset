#!/bin/bash
# Fetch latest cryptocurrency tax data from CryptoNomadHub API

echo "📊 Fetching latest crypto tax data..."

# Download JSON data
curl -s -o tax-data.json https://cryptonomadhub.io/tax-data.json

if [ $? -eq 0 ]; then
    echo "✅ Successfully downloaded tax-data.json"

    # Extract metadata
    COUNTRIES=$(jq -r '.metadata.numberOfCountries' tax-data.json)
    UPDATED=$(jq -r '.metadata.dateModified' tax-data.json)

    echo "📍 Countries: $COUNTRIES"
    echo "📅 Last updated: $UPDATED"

    # Create CSV version
    echo "📄 Converting to CSV..."
    jq -r '.countries[] |
        [.country_code, .country_name,
         .tax_rates.short_term.rate, .tax_rates.long_term.rate,
         .holding_period_months, .legal_status, .is_territorial] |
        @csv' tax-data.json > tax-data.csv

    echo "✅ Created tax-data.csv"

    # Show sample
    echo ""
    echo "🔍 Sample data:"
    head -5 tax-data.csv

else
    echo "❌ Failed to download data"
    exit 1
fi
