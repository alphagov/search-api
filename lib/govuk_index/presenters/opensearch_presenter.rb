module GovukIndex
  class OpensearchPresenter
    class MissingExternalUrl < StandardError; end

    include OpensearchIdentity

    def initialize(payload:, type_mapper:)
      @payload = payload
      @inferred_type = type_mapper
    end

    def type
      @type ||= @inferred_type.type
    end

    def document
      {
        acronym: details.acronym,
        ai_assurance_technique: specialist.ai_assurance_technique,
        aircraft_category: specialist.aircraft_category,
        aircraft_type: specialist.aircraft_type,
        alert_type: specialist.alert_type,
        algorithmic_transparency_record_atrs_version: specialist.algorithmic_transparency_record_atrs_version,
        algorithmic_transparency_record_capability: specialist.algorithmic_transparency_record_capability,
        algorithmic_transparency_record_date_published: specialist.algorithmic_transparency_record_date_published,
        algorithmic_transparency_record_function: specialist.algorithmic_transparency_record_function,
        algorithmic_transparency_record_organisation: specialist.algorithmic_transparency_record_organisation,
        algorithmic_transparency_record_organisation_type: specialist.algorithmic_transparency_record_organisation_type,
        algorithmic_transparency_record_other_tags: specialist.algorithmic_transparency_record_other_tags,
        algorithmic_transparency_record_phase: specialist.algorithmic_transparency_record_phase,
        algorithmic_transparency_record_region: specialist.algorithmic_transparency_record_region,
        algorithmic_transparency_record_task: specialist.algorithmic_transparency_record_task,
        analytics_identifier: common_fields.analytics_identifier,
        areas_of_interest: specialist.areas_of_interest,
        armed_forces_covenant_business_pledged: specialist.armed_forces_covenant_business_pledged,
        armed_forces_covenant_business_region: specialist.armed_forces_covenant_business_region,
        armed_forces_covenant_business_company_size: specialist.armed_forces_covenant_business_company_size,
        armed_forces_covenant_business_industry: specialist.armed_forces_covenant_business_industry,
        armed_forces_covenant_business_ownership: specialist.armed_forces_covenant_business_ownership,
        armed_forces_covenant_business_date_signed: specialist.armed_forces_covenant_business_date_signed,
        assessment_date: specialist.assessment_date,
        assurance_technique_approach: specialist.assurance_technique_approach,
        attachments: common_fields.attachments,
        authors: specialist.authors,
        business_sizes: specialist.business_sizes,
        business_stages: specialist.business_stages,
        case_state: specialist.case_state,
        case_type: specialist.case_type,
        category: specialist.category,
        certificate_status: specialist.certificate_status,
        child_organisations: expanded_links.child_organisations,
        class_category: specialist.class_category,
        closed_at: details.closed_at,
        closed_date: specialist.closed_date,
        closing_date: specialist.closing_date,
        commodity_type: specialist.commodity_type,
        contact_groups: details.contact_groups,
        content_id: common_fields.content_id,
        content_purpose_subgroup: common_fields.content_purpose_subgroup,
        content_purpose_supergroup: common_fields.content_purpose_supergroup,
        content_store_document_type: common_fields.content_store_document_type,
        continuation_link: specialist.continuation_link,
        country: specialist.country,
        country_of_origin: specialist.country_of_origin,
        data_ethics_guidance_document_ethical_theme: specialist.data_ethics_guidance_document_ethical_theme,
        data_ethics_guidance_document_organisation_alias: specialist.data_ethics_guidance_document_organisation_alias,
        data_ethics_guidance_document_project_phase: specialist.data_ethics_guidance_document_project_phase,
        data_ethics_guidance_document_technology_area: specialist.data_ethics_guidance_document_technology_area,
        date_application: specialist.date_application,
        date_of_completion: specialist.date_of_completion,
        date_of_occurrence: specialist.date_of_occurrence,
        date_of_start: specialist.date_of_start,
        date_registration: specialist.date_registration,
        date_registration_eu: specialist.date_registration_eu,
        decision_subject: specialist.decision_subject,
        description: common_fields.description,
        design_decision_british_library_number: specialist.design_decision_british_library_number,
        design_decision_hearing_officer: specialist.design_decision_hearing_officer,
        design_decision_date: specialist.design_decision_date,
        design_decision_litigants: specialist.design_decision_litigants,
        destination_country: specialist.destination_country,
        development_sector: specialist.development_sector,
        digital_markets_measure_firm: specialist.digital_markets_measure_firm,
        digital_markets_measure_activity: specialist.digital_markets_measure_activity,
        digital_markets_measure_type: specialist.digital_markets_measure_type,
        digital_markets_measure_state: specialist.digital_markets_measure_state,
        digital_markets_measure_opened: specialist.digital_markets_measure_opened,
        digital_markets_measure_closed: specialist.digital_markets_measure_closed,
        digital_market_research_area: specialist.digital_market_research_area,
        digital_market_research_category: specialist.digital_market_research_category,
        digital_market_research_publish_date: specialist.digital_market_research_publish_date,
        digital_market_research_publisher: specialist.digital_market_research_publisher,
        digital_market_research_topic: specialist.digital_market_research_topic,
        disease_case_closed_date: specialist.disease_case_closed_date,
        disease_case_opened_date: specialist.disease_case_opened_date,
        disease_type: specialist.disease_type,
        display_date: details.display_date,
        display_type: details.document_type_label,
        document_collections: expanded_links.document_collections,
        document_type: type,
        eligible_entities: specialist.eligible_entities,
        email_document_supertype: common_fields.email_document_supertype,
        end_date: details.end_date,
        farming_grant_type: specialist.farming_grant_type,
        first_published_at: specialist.first_published_at,
        flood_and_coastal_erosion_category: specialist.flood_and_coastal_erosion_category,
        format: common_fields.format,
        fund_state: specialist.fund_state,
        fund_type: specialist.fund_type,
        funding_source: specialist.funding_source,
        genuine_hmrc_contact_method: specialist.genuine_hmrc_contact_method,
        genuine_hmrc_contact_topic: specialist.genuine_hmrc_contact_topic,
        genuine_hmrc_contact_language: specialist.genuine_hmrc_contact_language,
        genuine_hmrc_contact_start_date: specialist.genuine_hmrc_contact_start_date,
        genuine_hmrc_contact_end_date: specialist.genuine_hmrc_contact_end_date,
        government_document_supertype: common_fields.government_document_supertype,
        government_name: common_fields.government_name,
        grant_type: specialist.grant_type,
        has_act_paper: details.has_act_paper?,
        has_command_paper: details.has_command_paper?,
        has_official_document: details.has_official_document?,
        hidden_indexable_content: specialist.hidden_indexable_content,
        hmrc_manual_section_id: common_fields.section_id,
        image_url:,
        indexable_content: indexable.indexable_content,
        industries: specialist.industries,
        internal_notes: specialist.internal_notes,
        trademark_decision_appointed_person_hearing_officer: specialist.trademark_decision_appointed_person_hearing_officer,
        trademark_decision_british_library_number: specialist.trademark_decision_british_library_number,
        trademark_decision_class: specialist.trademark_decision_class,
        trademark_decision_date: specialist.trademark_decision_date,
        trademark_decision_mark: specialist.trademark_decision_mark,
        trademark_decision_person_or_company_involved: specialist.trademark_decision_person_or_company_involved,
        trademark_decision_grounds_section: specialist.trademark_decision_grounds_section,
        trademark_decision_grounds_sub_section: specialist.trademark_decision_grounds_sub_section,
        trademark_decision_type_of_hearing: specialist.trademark_decision_type_of_hearing,
        is_historic: common_fields.historic?,
        is_political: common_fields.political?,
        is_withdrawn: common_fields.withdrawn?,
        issued_date: specialist.issued_date,
        keyword: specialist.keyword,
        key_function: specialist.key_function,
        laid_date: specialist.laid_date,
        land_use: specialist.land_use,
        land_types: specialist.land_types,
        latest_change_note: details.latest_change_note,
        licence_identifier: details.licence_identifier,
        licence_transaction_continuation_link: specialist.licence_transaction_continuation_link,
        licence_transaction_industry: specialist.licence_transaction_industry,
        licence_transaction_licence_identifier: specialist.licence_transaction_licence_identifier,
        licence_transaction_location: specialist.licence_transaction_location,
        licence_transaction_will_continue_on: specialist.licence_transaction_will_continue_on,
        licence_short_description: details.licence_short_description,
        life_saving_maritime_appliance_service_station_regions: specialist.life_saving_maritime_appliance_service_station_regions,
        life_saving_maritime_appliance_type: specialist.life_saving_maritime_appliance_type,
        life_saving_maritime_appliance_manufacturer: specialist.life_saving_maritime_appliance_manufacturer,
        link: common_fields.link,
        location: specialist.location,
        logo_formatted_title: details.logo_formatted_title,
        logo_url: details.logo_url,
        mainstream_browse_page_content_ids: expanded_links.mainstream_browse_page_content_ids,
        mainstream_browse_pages: expanded_links.mainstream_browse_pages,
        manual: details.parent_manual,
        marine_notice_topic: specialist.marine_notice_topic,
        marine_notice_type: specialist.marine_notice_type,
        marine_notice_vessel_type: specialist.marine_notice_vessel_type,
        market_sector: specialist.market_sector,
        medical_specialism: specialist.medical_specialism,
        opened_date: specialist.opened_date,
        organisation_brand: details.organisation_brand,
        organisation_closed_state: details.organisation_closed_state,
        organisation_crest: details.organisation_crest,
        organisation_content_ids: expanded_links.organisation_content_ids,
        organisation_state: details.organisation_state,
        organisation_type: details.organisation_type,
        organisations: expanded_links.organisations,
        outcome_type: specialist.outcome_type,
        parent_organisations: expanded_links.parent_organisations,
        part_of_taxonomy_tree: expanded_links.part_of_taxonomy_tree,
        parts: parts.presented_parts,
        patent_decision_application_number: specialist.patent_decision_application_number,
        patent_decision_publication_number: specialist.patent_decision_publication_number,
        patent_decision_british_library_number: specialist.patent_decision_british_library_number,
        patent_decision_date_of_issue: specialist.patent_decision_date_of_issue,
        patent_decision_hearing_officer: specialist.patent_decision_hearing_officer,
        patent_decision_keyword_or_phrase: specialist.patent_decision_keyword_or_phrase,
        patent_decision_persons_or_companies_involved: specialist.patent_decision_persons_or_companies_involved,
        patent_decision_provisions_discussed: specialist.patent_decision_provisions_discussed,
        patent_decision_type_of_hearing: specialist.patent_decision_type_of_hearing,
        people: expanded_links.people,
        policy_groups: expanded_links.policy_groups,
        popularity: common_fields.popularity,
        popularity_b: common_fields.popularity_b,
        primary_publishing_organisation: expanded_links.primary_publishing_organisation,
        principle: specialist.principle,
        product_alert_type: specialist.product_alert_type,
        product_category: specialist.product_category,
        product_measure_type: specialist.product_measure_type,
        product_recall_alert_date: specialist.product_recall_alert_date,
        product_risk_level: specialist.product_risk_level,
        project_code: specialist.project_code,
        project_status: specialist.project_status,
        protection_type: specialist.protection_type,
        public_timestamp: common_fields.public_timestamp,
        publishing_app: common_fields.publishing_app,
        railway_type: specialist.railway_type,
        reason_for_protection: specialist.reason_for_protection,
        reference_number: specialist.reference_number,
        regions: specialist.regions,
        register: specialist.register,
        registered_name: specialist.registered_name,
        registration: specialist.registration,
        release_timestamp: details.release_timestamp,
        rendering_app: common_fields.rendering_app,
        report_type: specialist.report_type,
        research_document_type: specialist.research_document_type,
        result: specialist.result,
        review_status: specialist.review_status,
        role_appointments: expanded_links.role_appointments,
        roles: expanded_links.roles,
        sector: specialist.sector,
        service_provider: specialist.service_provider,
        sfo_case_date_announced: specialist.sfo_case_date_announced,
        sfo_case_date_closed: specialist.sfo_case_date_closed,
        sfo_case_state: specialist.sfo_case_state,
        sift_end_date: specialist.sift_end_date,
        sifting_status: specialist.sifting_status,
        slug: common_fields.slug,
        stage: specialist.stage,
        start_date: details.start_date,
        statistics_announcement_state: details.statistics_announcement_state,
        status: specialist.status,
        subject: specialist.subject,
        superseded_organisations: expanded_links.superseded_organisations,
        superseding_organisations: expanded_links.superseding_organisations,
        taxons: expanded_links.taxons,
        theme: specialist.theme,
        therapeutic_area: specialist.therapeutic_area,
        time_registration: specialist.time_registration,
        title: common_fields.title,
        topical_events: expanded_links.topical_events,
        topics: specialist.topics,
        traditional_term_grapevine_product_category: specialist.traditional_term_grapevine_product_category,
        traditional_term_language: specialist.traditional_term_language,
        traditional_term_type: specialist.traditional_term_type,
        tribunal_decision_categories: specialist.tribunal_decision_categories,
        tribunal_decision_category: specialist.tribunal_decision_category,
        tribunal_decision_country: specialist.tribunal_decision_country,
        tribunal_decision_decision_date: specialist.tribunal_decision_decision_date,
        tribunal_decision_judges: specialist.tribunal_decision_judges,
        tribunal_decision_landmark: specialist.tribunal_decision_landmark,
        tribunal_decision_reference_number: specialist.tribunal_decision_reference_number,
        tribunal_decision_sub_categories: specialist.tribunal_decision_sub_categories,
        tribunal_decision_sub_category: specialist.tribunal_decision_sub_category,
        types_of_support: specialist.types_of_support,
        ukhsa_approval_status: specialist.ukhsa_approval_status,
        ukhsa_access_type: specialist.ukhsa_access_type,
        ukhsa_request_type: specialist.ukhsa_request_type,
        ukhsa_organisation_name: specialist.ukhsa_organisation_name,
        ukhsa_applicant_organisation_type: specialist.ukhsa_applicant_organisation_type,
        ukhsa_classification_identification_risk: specialist.ukhsa_classification_identification_risk,
        ukhsa_dataset: specialist.ukhsa_dataset,
        ukhsa_approval_date: specialist.ukhsa_approval_date,
        ukhsa_chemical_name: specialist.ukhsa_chemical_name,
        ukhsa_product_category: specialist.ukhsa_product_category,
        ukhsa_review_date: specialist.ukhsa_review_date,
        updated_at: common_fields.updated_at,
        use_case: specialist.use_case,
        user_journey_document_supertype: common_fields.user_journey_document_supertype,
        value_of_funding: specialist.value_of_funding,
        vessel_type: specialist.vessel_type,
        veterans_support_organisation_health_and_social_care: specialist.veterans_support_organisation_health_and_social_care,
        veterans_support_organisation_finance: specialist.veterans_support_organisation_finance,
        veterans_support_organisation_legal_and_justice: specialist.veterans_support_organisation_legal_and_justice,
        veterans_support_organisation_employment_education_and_training: specialist.veterans_support_organisation_employment_education_and_training,
        veterans_support_organisation_housing: specialist.veterans_support_organisation_housing,
        veterans_support_organisation_families_and_children: specialist.veterans_support_organisation_families_and_children,
        veterans_support_organisation_community_and_social: specialist.veterans_support_organisation_community_and_social,
        veterans_support_organisation_region_england: specialist.veterans_support_organisation_region_england,
        veterans_support_organisation_region_northern_ireland: specialist.veterans_support_organisation_region_northern_ireland,
        veterans_support_organisation_region_scotland: specialist.veterans_support_organisation_region_scotland,
        veterans_support_organisation_region_wales: specialist.veterans_support_organisation_region_wales,
        veterans_support_organisation_valour_organisations: specialist.veterans_support_organisation_valour_organisations,
        view_count: common_fields.view_count,
        virus_strain: specialist.virus_strain,
        will_continue_on: specialist.will_continue_on,
        withdrawn_date: specialist.withdrawn_date,
        world_locations: expanded_links.world_locations,
        year_adopted: specialist.year_adopted,
        zone_restriction: specialist.zone_restriction,
        zone_type: specialist.zone_type,
      }.reject { |_, v| v.nil? }
    end

    def updated_at
      common_fields.updated_at
    end

    def format
      common_fields.format
    end

    def base_path
      common_fields.base_path
    end

    def link
      common_fields.link
    end

    def publishing_app
      common_fields.publishing_app
    end

    def image_url
      details.image_url || (expanded_links.default_news_image if newslike?)
    end

  private

    attr_reader :payload

    def indexable
      IndexableContentPresenter.new(
        format: common_fields.format,
        details: payload["details"],
        sanitiser: IndexableContentSanitiser.new,
      )
    end

    def common_fields
      @common_fields ||= CommonFieldsPresenter.new(payload)
    end

    def details
      @details ||= DetailsPresenter.new(details: payload["details"], format: common_fields.format)
    end

    def parts
      @parts ||= PartsPresenter.new(parts: payload["details"].fetch("parts", []))
    end

    def expanded_links
      @expanded_links ||= ExpandedLinksPresenter.new(payload["expanded_links"])
    end

    def specialist
      @specialist ||= SpecialistPresenter.new(payload)
    end

    def newslike?
      return false if common_fields.content_store_document_type == "fatality_notice"

      %w[news speeches_and_statements].include?(common_fields.content_purpose_subgroup)
    end
  end
end
