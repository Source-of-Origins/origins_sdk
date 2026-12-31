defmodule OriginsSdk.Accounts do
  @moduledoc """
  RPC actions on the `Origins.Accounts` domain. Generated — do not edit by hand.
  """

  alias OriginsSdk.{Client, Error}
  alias OriginsSdk.Accounts.ApproveWaitlistEntry
  alias OriginsSdk.Accounts.ConfirmAnonymousAccount
  alias OriginsSdk.Accounts.ConsentRecord
  alias OriginsSdk.Accounts.CreateAnonymousUser
  alias OriginsSdk.Accounts.CreateBillingCheckout
  alias OriginsSdk.Accounts.CreateBillingPortal
  alias OriginsSdk.Accounts.CreateTenantForUser
  alias OriginsSdk.Accounts.CreateTenantStripePrice
  alias OriginsSdk.Accounts.CreateUser
  alias OriginsSdk.Accounts.DeleteMember
  alias OriginsSdk.Accounts.DeleteOwnAccount
  alias OriginsSdk.Accounts.DeleteWaitlistEntry
  alias OriginsSdk.Accounts.GetBillingSubscription
  alias OriginsSdk.Accounts.GetCurrentUser
  alias OriginsSdk.Accounts.GetLessonWatchTime
  alias OriginsSdk.Accounts.GetMasterclassFunnel
  alias OriginsSdk.Accounts.GetMember
  alias OriginsSdk.Accounts.GetTenant
  alias OriginsSdk.Accounts.GetTenantArr
  alias OriginsSdk.Accounts.GetTenantNetRevenue
  alias OriginsSdk.Accounts.GetWaitlistEntryByToken
  alias OriginsSdk.Accounts.ListAllTenants
  alias OriginsSdk.Accounts.ListAllUsers
  alias OriginsSdk.Accounts.ListBillingPrices
  alias OriginsSdk.Accounts.ListConfirmedUsers
  alias OriginsSdk.Accounts.ListConsentHistory
  alias OriginsSdk.Accounts.ListConsentsForKind
  alias OriginsSdk.Accounts.ListCurrentConsents
  alias OriginsSdk.Accounts.ListMembers
  alias OriginsSdk.Accounts.ListMyTenantGrants
  alias OriginsSdk.Accounts.ListMyTenants
  alias OriginsSdk.Accounts.ListTenantStripePrices
  alias OriginsSdk.Accounts.ListWaitlistEntries
  alias OriginsSdk.Accounts.RecordConsent
  alias OriginsSdk.Accounts.RecordConsentForUser
  alias OriginsSdk.Accounts.RegisterWithInvitation
  alias OriginsSdk.Accounts.RegisterWithPassword
  alias OriginsSdk.Accounts.RejectWaitlistEntry
  alias OriginsSdk.Accounts.RequestMagicLink
  alias OriginsSdk.Accounts.RequestOriginMagicLink
  alias OriginsSdk.Accounts.RequestOriginPasswordReset
  alias OriginsSdk.Accounts.RequestPasswordResetToken
  alias OriginsSdk.Accounts.ResetPassword
  alias OriginsSdk.Accounts.ResetPasswordWithToken
  alias OriginsSdk.Accounts.SetOwnPassword
  alias OriginsSdk.Accounts.SetOwnPhone
  alias OriginsSdk.Accounts.SignInLinkResponse
  alias OriginsSdk.Accounts.SignInWithAppleToken
  alias OriginsSdk.Accounts.SignInWithGoogleToken
  alias OriginsSdk.Accounts.SignInWithMagicLink
  alias OriginsSdk.Accounts.SignInWithPassword
  alias OriginsSdk.Accounts.SocialSignInResponse
  alias OriginsSdk.Accounts.StaffTenantGrant
  alias OriginsSdk.Accounts.StartTenantSession
  alias OriginsSdk.Accounts.SubmitWaitlistEntry
  alias OriginsSdk.Accounts.Tenant
  alias OriginsSdk.Accounts.UpdateMember
  alias OriginsSdk.Accounts.User
  alias OriginsSdk.Accounts.WaitlistEntry

  @doc """
  Run the `approve_waitlist_entry` action.

  `identity` picks the record, as one of:
    * the `id` value

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def approve_waitlist_entry(identity, %ApproveWaitlistEntry.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, WaitlistEntry)

    payload =
      %{
        "action" => "approve_waitlist_entry",
        "identity" => identity,
        "input" => ApproveWaitlistEntry.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &WaitlistEntry.from_json/1, nil)
    end
  end


  @doc """
  Set a password on an anonymous quiz account from an emailed claim link, and return a JWT.

  ## Options
    * `:fields` — required. The fields to return; a nested embedded or
      typed-struct attribute is `{name, [...]}`. `SocialSignInResponse.field_tree/0`
      names everything.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action returns an embedded `SocialSignInResponse`, decoded from the
  response body.
  """
  def confirm_anonymous_account(%ConfirmAnonymousAccount.Input{} = input, opts) do
    fields = Keyword.fetch!(opts, :fields)

    payload =
      %{
        "action" => "confirm_anonymous_account",
        "input" => ConfirmAnonymousAccount.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &SocialSignInResponse.from_json/1, nil)
    end
  end


  @doc """
  Provision an anonymous, passwordless user: a real — if anonymous —
  principal that owns whatever it creates. No session comes back; the
  person gets one by opening their sign-in link.
  Created in a caller-supplied tenant (pass `tenant:`), so ownership reads on
  tenant-scoped resources line up. An email that already has a guest account
  fails with an error on `email`, and one owned by a registered account fails
  too. A later `:register_with_password` with the same email
  upgrades the row in place, carrying its data over. An optional
  `display_name` lands in `raw_user_meta_data`, where the `user_profiles`
  trigger reads it.
  

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def create_anonymous_user(%CreateAnonymousUser.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "create_anonymous_user",
        "input" => CreateAnonymousUser.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_json/1, nil)
    end
  end


  @doc """
  A Stripe Checkout URL subscribing this tenant to the given plan.

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def create_billing_checkout(%CreateBillingCheckout.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "create_billing_checkout",
        "input" => CreateBillingCheckout.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  A Stripe hosted Customer Portal URL: plan changes, cards, receipts.

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def create_billing_portal(%CreateBillingPortal.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "create_billing_portal",
        "input" => CreateBillingPortal.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Mint a new tenant (with its root OE and an owner membership) for the
  currently authenticated user. Used by the in-app wizard's top-level
  "New Origin" path — see `Origins.Accounts.Actions.CreateTenantForUser`.
  

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def create_tenant_for_user(%CreateTenantForUser.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "create_tenant_for_user",
        "input" => CreateTenantForUser.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Create a Price, and the Product it sells, on the tenant's connected Stripe
  account. A nil `interval` makes a one-time price.
  

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def create_tenant_stripe_price(%CreateTenantStripePrice.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "create_tenant_stripe_price",
        "input" => CreateTenantStripePrice.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Create a real, passwordless user by email, reached by magic link. Upserts
  on email, so a rerun reuses the row and an anonymous one becomes real; a
  registered account keeps everything else, its name included. An optional
  `name` is stored as the new account's full name.
  

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def create_user(%CreateUser.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "create_user",
        "input" => CreateUser.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_json/1, nil)
    end
  end


  @doc """
  Mark a member of the key's tenant for deletion and sign them out everywhere.

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def delete_member(%DeleteMember.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "delete_member",
        "input" => DeleteMember.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Mark the caller's own account for deletion and sign them out everywhere.

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def delete_own_account(%DeleteOwnAccount.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "delete_own_account",
        "input" => DeleteOwnAccount.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Run the `delete_waitlist_entry` action.

  `identity` picks the record, as one of:
    * the `id` value

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def delete_waitlist_entry(identity, %DeleteWaitlistEntry.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, WaitlistEntry)

    payload =
      %{
        "action" => "delete_waitlist_entry",
        "identity" => identity,
        "input" => DeleteWaitlistEntry.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &WaitlistEntry.from_json/1, nil)
    end
  end


  @doc """
  The tenant's own subscription to Origins, read live from Stripe. Every
  field nil when billing is not set up; `status` nil is that signal.
  

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def get_billing_subscription(%GetBillingSubscription.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "get_billing_subscription",
        "input" => GetBillingSubscription.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Get the current authenticated user

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def get_current_user(%GetCurrentUser.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "get_current_user",
        "input" => GetCurrentUser.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_json/1, nil)
    end
  end


  @doc """
  Minutes watched per lesson over a window, most-watched first, read from
  PostHog. A minute is one progress mark, which the apps raise once a minute
  while someone is watching.
  

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def get_lesson_watch_time(%GetLessonWatchTime.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "get_lesson_watch_time",
        "input" => GetLessonWatchTime.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  How many people reached each step of a masterclass page's funnel over a
  window, read from PostHog and limited to the caller's tenant.
  

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def get_masterclass_funnel(%GetMasterclassFunnel.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "get_masterclass_funnel",
        "input" => GetMasterclassFunnel.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Everyone with a proven address in the acting tenant, filterable the way the Members page filters.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:filter` — a filter map over the resource's public fields, e.g. `%{status: %{eq: "active"}}`.
    * `:sort` — a sort string, e.g. `"created_at,-id"`.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def get_member(%GetMember.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "get_member",
        "input" => GetMember.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("filter", opts[:filter])
      |> maybe_put("sort", opts[:sort])
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_list/1, nil)
    end
  end


  @doc """
  Run the `get_tenant` action.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def get_tenant(%GetTenant.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, Tenant)

    payload =
      %{
        "action" => "get_tenant",
        "input" => GetTenant.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &Tenant.from_json/1, nil)
    end
  end


  @doc """
  The yearly value of the active subscriptions on the tenant's connected account.

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def get_tenant_arr(%GetTenantArr.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "get_tenant_arr",
        "input" => GetTenantArr.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Money settled on the tenant's connected Stripe account over the last `days`.

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def get_tenant_net_revenue(%GetTenantNetRevenue.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "get_tenant_net_revenue",
        "input" => GetTenantNetRevenue.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Run the `get_waitlist_entry_by_token` action.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def get_waitlist_entry_by_token(%GetWaitlistEntryByToken.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, WaitlistEntry)

    payload =
      %{
        "action" => "get_waitlist_entry_by_token",
        "input" => GetWaitlistEntryByToken.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &WaitlistEntry.from_json/1, nil)
    end
  end


  @doc """
  List every tenant. Super-admin only — used by the Switcher.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:filter` — a filter map over the resource's public fields, e.g. `%{status: %{eq: "active"}}`.
    * `:sort` — a sort string, e.g. `"created_at,-id"`.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def list_all_tenants(%ListAllTenants.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, Tenant)

    payload =
      %{
        "action" => "list_all_tenants",
        "input" => ListAllTenants.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("filter", opts[:filter])
      |> maybe_put("sort", opts[:sort])
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &Tenant.from_list/1, nil)
    end
  end


  @doc """
  List all users (super admin only)

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:filter` — a filter map over the resource's public fields, e.g. `%{status: %{eq: "active"}}`.
    * `:sort` — a sort string, e.g. `"created_at,-id"`.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def list_all_users(%ListAllUsers.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "list_all_users",
        "input" => ListAllUsers.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("filter", opts[:filter])
      |> maybe_put("sort", opts[:sort])
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_list/1, nil)
    end
  end


  @doc """
  The public Origins plans — Prices on Origins' own Stripe account.

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def list_billing_prices(%ListBillingPrices.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "list_billing_prices",
        "input" => ListBillingPrices.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  People with a proven address: confirmed and not anonymous.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:filter` — a filter map over the resource's public fields, e.g. `%{status: %{eq: "active"}}`.
    * `:sort` — a sort string, e.g. `"created_at,-id"`.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def list_confirmed_users(%ListConfirmedUsers.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "list_confirmed_users",
        "input" => ListConfirmedUsers.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("filter", opts[:filter])
      |> maybe_put("sort", opts[:sort])
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_list/1, nil)
    end
  end


  @doc """
  Run the `list_consent_history` action.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:filter` — a filter map over the resource's public fields, e.g. `%{status: %{eq: "active"}}`.
    * `:sort` — a sort string, e.g. `"created_at,-id"`.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def list_consent_history(%ListConsentHistory.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, ConsentRecord)

    payload =
      %{
        "action" => "list_consent_history",
        "input" => ListConsentHistory.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("filter", opts[:filter])
      |> maybe_put("sort", opts[:sort])
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &ConsentRecord.from_list/1, nil)
    end
  end


  @doc """
  Everyone's newest answer on one box, one row each. Read `granted`.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:filter` — a filter map over the resource's public fields, e.g. `%{status: %{eq: "active"}}`.
    * `:sort` — a sort string, e.g. `"created_at,-id"`.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def list_consents_for_kind(%ListConsentsForKind.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, ConsentRecord)

    payload =
      %{
        "action" => "list_consents_for_kind",
        "input" => ListConsentsForKind.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("filter", opts[:filter])
      |> maybe_put("sort", opts[:sort])
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &ConsentRecord.from_list/1, nil)
    end
  end


  @doc """
  Run the `list_current_consents` action.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:filter` — a filter map over the resource's public fields, e.g. `%{status: %{eq: "active"}}`.
    * `:sort` — a sort string, e.g. `"created_at,-id"`.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def list_current_consents(%ListCurrentConsents.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, ConsentRecord)

    payload =
      %{
        "action" => "list_current_consents",
        "input" => ListCurrentConsents.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("filter", opts[:filter])
      |> maybe_put("sort", opts[:sort])
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &ConsentRecord.from_list/1, nil)
    end
  end


  @doc """
  Everyone with a proven address in the acting tenant, filterable the way the Members page filters.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:filter` — a filter map over the resource's public fields, e.g. `%{status: %{eq: "active"}}`.
    * `:sort` — a sort string, e.g. `"created_at,-id"`.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def list_members(%ListMembers.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "list_members",
        "input" => ListMembers.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("filter", opts[:filter])
      |> maybe_put("sort", opts[:sort])
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_list/1, nil)
    end
  end


  @doc """
  Active grants for the calling user. Used by the SPA tenant switcher.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:filter` — a filter map over the resource's public fields, e.g. `%{status: %{eq: "active"}}`.
    * `:sort` — a sort string, e.g. `"created_at,-id"`.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def list_my_tenant_grants(%ListMyTenantGrants.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, StaffTenantGrant)

    payload =
      %{
        "action" => "list_my_tenant_grants",
        "input" => ListMyTenantGrants.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("filter", opts[:filter])
      |> maybe_put("sort", opts[:sort])
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &StaffTenantGrant.from_list/1, nil)
    end
  end


  @doc """
  The tenants the actor may act in: their home tenant plus every tenant they
  hold an active StaffTenantGrant on, or every active tenant for a
  super-admin. Single source of truth for the Switcher's top-level list; see
  `Origins.Accounts.TenantEntry`.
  

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:filter` — a filter map over the resource's public fields, e.g. `%{status: %{eq: "active"}}`.
    * `:sort` — a sort string, e.g. `"created_at,-id"`.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def list_my_tenants(%ListMyTenants.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, Tenant)

    payload =
      %{
        "action" => "list_my_tenants",
        "input" => ListMyTenants.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("filter", opts[:filter])
      |> maybe_put("sort", opts[:sort])
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &Tenant.from_list/1, nil)
    end
  end


  @doc """
  The Prices on the tenant's connected Stripe account, newest first.

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def list_tenant_stripe_prices(%ListTenantStripePrices.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "list_tenant_stripe_prices",
        "input" => ListTenantStripePrices.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Run the `list_waitlist_entries` action.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:filter` — a filter map over the resource's public fields, e.g. `%{status: %{eq: "active"}}`.
    * `:sort` — a sort string, e.g. `"created_at,-id"`.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def list_waitlist_entries(%ListWaitlistEntries.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, WaitlistEntry)

    payload =
      %{
        "action" => "list_waitlist_entries",
        "input" => ListWaitlistEntries.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("filter", opts[:filter])
      |> maybe_put("sort", opts[:sort])
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &WaitlistEntry.from_list/1, nil)
    end
  end


  @doc """
  Run the `record_consent` action.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def record_consent(%RecordConsent.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, ConsentRecord)

    payload =
      %{
        "action" => "record_consent",
        "input" => RecordConsent.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &ConsentRecord.from_json/1, nil)
    end
  end


  @doc """
  A tenant's backend files a box for one of its members, e.g. one ticked
  at sign-up before the person has opened their sign-in link.
  

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def record_consent_for_user(%RecordConsentForUser.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, ConsentRecord)

    payload =
      %{
        "action" => "record_consent_for_user",
        "input" => RecordConsentForUser.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &ConsentRecord.from_json/1, nil)
    end
  end


  @doc """
  Set a password via a waitlist or Origin membership invitation token. A
  membership token also claims the invited email's existing account when that
  account has no password, keeping its id and data.
  

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def register_with_invitation(%RegisterWithInvitation.Input{} = input, opts \\ []) do
    metadata_fields = opts[:metadata_fields] || RegisterWithInvitation.Metadata.fields()
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "register_with_invitation",
        "input" => RegisterWithInvitation.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> Map.put("metadata_fields", Enum.map(metadata_fields, &Atom.to_string/1))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_json/1, &RegisterWithInvitation.Metadata.from_json/1)
    end
  end


  @doc """
  Register a new user with a email and password.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def register_with_password(%RegisterWithPassword.Input{} = input, opts \\ []) do
    metadata_fields = opts[:metadata_fields] || RegisterWithPassword.Metadata.fields()
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "register_with_password",
        "input" => RegisterWithPassword.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> Map.put("metadata_fields", Enum.map(metadata_fields, &Atom.to_string/1))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_json/1, &RegisterWithPassword.Metadata.from_json/1)
    end
  end


  @doc """
  Run the `reject_waitlist_entry` action.

  `identity` picks the record, as one of:
    * the `id` value

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def reject_waitlist_entry(identity, %RejectWaitlistEntry.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, WaitlistEntry)

    payload =
      %{
        "action" => "reject_waitlist_entry",
        "identity" => identity,
        "input" => RejectWaitlistEntry.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &WaitlistEntry.from_json/1, nil)
    end
  end


  @doc """
  Email a passwordless sign-in link to a user if one exists for the address.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:filter` — a filter map over the resource's public fields, e.g. `%{status: %{eq: "active"}}`.
    * `:sort` — a sort string, e.g. `"created_at,-id"`.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def request_magic_link(%RequestMagicLink.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "request_magic_link",
        "input" => RequestMagicLink.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("filter", opts[:filter])
      |> maybe_put("sort", opts[:sort])
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_list/1, nil)
    end
  end


  @doc """
  Deliver a passwordless sign-in link for an origin: through the origin's
  active `magic_link.issued` webhook subscription when one exists (the
  brand's consumer sends the email), the platform email otherwise.
  Delivers only to an account that already exists, reporting `:no_account`
  otherwise — a signup screen creates one via `:create_anonymous_user`
  first.
  

  ## Options
    * `:fields` — required. The fields to return; a nested embedded or
      typed-struct attribute is `{name, [...]}`. `SignInLinkResponse.field_tree/0`
      names everything.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action returns an embedded `SignInLinkResponse`, decoded from the
  response body.
  """
  def request_origin_magic_link(%RequestOriginMagicLink.Input{} = input, opts) do
    fields = Keyword.fetch!(opts, :fields)

    payload =
      %{
        "action" => "request_origin_magic_link",
        "input" => RequestOriginMagicLink.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &SignInLinkResponse.from_json/1, nil)
    end
  end


  @doc """
  Send a password reset for an origin: through its `password_reset.issued`
  webhook subscription when one is active, the platform email otherwise.
  

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def request_origin_password_reset(%RequestOriginPasswordReset.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "request_origin_password_reset",
        "input" => RequestOriginPasswordReset.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Send password reset instructions to a user if they exist.

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def request_password_reset_token(%RequestPasswordResetToken.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "request_password_reset_token",
        "input" => RequestPasswordResetToken.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Set a new password from a reset token alone; the token names the account.

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def reset_password(%ResetPassword.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "reset_password",
        "input" => ResetPassword.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Run the `reset_password_with_token` action.

  `identity` picks the record, as one of:
    * the `id` value

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def reset_password_with_token(identity, %ResetPasswordWithToken.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "reset_password_with_token",
        "identity" => identity,
        "input" => ResetPasswordWithToken.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_json/1, nil)
    end
  end


  @doc """
  Set the caller's password and return a fresh JWT.

  ## Options
    * `:fields` — required. The fields to return; a nested embedded or
      typed-struct attribute is `{name, [...]}`. `SocialSignInResponse.field_tree/0`
      names everything.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action returns an embedded `SocialSignInResponse`, decoded from the
  response body.
  """
  def set_own_password(%SetOwnPassword.Input{} = input, opts) do
    fields = Keyword.fetch!(opts, :fields)

    payload =
      %{
        "action" => "set_own_password",
        "input" => SetOwnPassword.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &SocialSignInResponse.from_json/1, nil)
    end
  end


  @doc """
  Set, replace or clear the phone number on the caller's own account.

  `identity` picks the record, as one of:
    * the `id` value

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def set_own_phone(identity, %SetOwnPhone.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "set_own_phone",
        "identity" => identity,
        "input" => SetOwnPhone.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_json/1, nil)
    end
  end


  @doc """
  Verify an Apple id_token, resolve/create the user, and return a JWT (SDK entrypoint).

  ## Options
    * `:fields` — required. The fields to return; a nested embedded or
      typed-struct attribute is `{name, [...]}`. `SocialSignInResponse.field_tree/0`
      names everything.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action returns an embedded `SocialSignInResponse`, decoded from the
  response body.
  """
  def sign_in_with_apple_token(%SignInWithAppleToken.Input{} = input, opts) do
    fields = Keyword.fetch!(opts, :fields)

    payload =
      %{
        "action" => "sign_in_with_apple_token",
        "input" => SignInWithAppleToken.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &SocialSignInResponse.from_json/1, nil)
    end
  end


  @doc """
  Verify a Google id_token, resolve/create the user, and return a JWT (SDK entrypoint).

  ## Options
    * `:fields` — required. The fields to return; a nested embedded or
      typed-struct attribute is `{name, [...]}`. `SocialSignInResponse.field_tree/0`
      names everything.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action returns an embedded `SocialSignInResponse`, decoded from the
  response body.
  """
  def sign_in_with_google_token(%SignInWithGoogleToken.Input{} = input, opts) do
    fields = Keyword.fetch!(opts, :fields)

    payload =
      %{
        "action" => "sign_in_with_google_token",
        "input" => SignInWithGoogleToken.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &SocialSignInResponse.from_json/1, nil)
    end
  end


  @doc """
  Sign in by exchanging a short-lived magic link token for a session JWT.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def sign_in_with_magic_link(%SignInWithMagicLink.Input{} = input, opts \\ []) do
    metadata_fields = opts[:metadata_fields] || SignInWithMagicLink.Metadata.fields()
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "sign_in_with_magic_link",
        "input" => SignInWithMagicLink.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> Map.put("metadata_fields", Enum.map(metadata_fields, &Atom.to_string/1))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_json/1, &SignInWithMagicLink.Metadata.from_json/1)
    end
  end


  @doc """
  Attempt to sign in using a email and password.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def sign_in_with_password(%SignInWithPassword.Input{} = input, opts \\ []) do
    metadata_fields = opts[:metadata_fields] || SignInWithPassword.Metadata.fields()
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "sign_in_with_password",
        "input" => SignInWithPassword.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> Map.put("metadata_fields", Enum.map(metadata_fields, &Atom.to_string/1))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_json/1, &SignInWithPassword.Metadata.from_json/1)
    end
  end


  @doc """
  Mint an acting-as-tenant JWT for a tenant the caller has a grant for.

  ## Options
    * `:fields` — passthrough field list; omitted from the request unless given.
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.

  The action's declared return is not a single resource, so `data` is
  returned undecoded (a raw map or list).
  """
  def start_tenant_session(%StartTenantSession.Input{} = input, opts \\ []) do
    payload =
      %{
        "action" => "start_tenant_session",
        "input" => StartTenantSession.Input.to_json(input)
      }
      |> maybe_put("fields", opts[:fields] && encode_fields(opts[:fields]))
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, & &1, nil)
    end
  end


  @doc """
  Run the `submit_waitlist_entry` action.

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def submit_waitlist_entry(%SubmitWaitlistEntry.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, WaitlistEntry)

    payload =
      %{
        "action" => "submit_waitlist_entry",
        "input" => SubmitWaitlistEntry.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &WaitlistEntry.from_json/1, nil)
    end
  end


  @doc """
  Set a member's name and email. Sign-in links go to the new address.

  `identity` picks the record, as one of:
    * the `id` value

  ## Options
    * `:fields` — fields to return (default: `:all` primitive fields).
    * `:metadata_fields` — metadata atoms to include.
    * `:tenant` — tenant identifier.
    * `:client` — `%OriginsSdk.Client{}` override.
  """
  def update_member(identity, %UpdateMember.Input{} = input, opts \\ []) do
    fields = normalize_fields(opts[:fields] || :all, User)

    payload =
      %{
        "action" => "update_member",
        "identity" => identity,
        "input" => UpdateMember.Input.to_json(input),
        "fields" => encode_fields(fields)
      }
      |> maybe_put("tenant", opts[:tenant])

    with {:ok, body} <- Client.run(payload, opts) do
      decode_action_response(body, &User.from_json/1, nil)
    end
  end


  defp normalize_fields(:all, schema), do: schema.primitive_fields()
  defp normalize_fields(list, _) when is_list(list), do: list

  defp encode_fields(fields) do
    Enum.map(fields, fn
      atom when is_atom(atom) -> Atom.to_string(atom)
      str when is_binary(str) -> str
      {parent, nested} -> %{Atom.to_string(parent) => encode_fields(nested)}
    end)
  end

  defp maybe_put(map, _key, nil), do: map
  defp maybe_put(map, key, value), do: Map.put(map, key, value)

  defp decode_action_response(%{"success" => true, "data" => data} = body, data_decoder, meta_decoder) do
    metadata = if meta_decoder, do: meta_decoder.(body["metadata"]), else: nil
    result = %{data: data_decoder.(data)}
    result = if metadata, do: Map.put(result, :metadata, metadata), else: result
    {:ok, result}
  end

  defp decode_action_response(%{"success" => false, "errors" => errors}, _, _) do
    {:error, Error.from_list(errors)}
  end

end
