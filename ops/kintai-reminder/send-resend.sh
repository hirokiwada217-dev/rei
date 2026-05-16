#!/usr/bin/env bash
# Resend API で 1 通送信（GitHub Actions の ubuntu ランナー想定）
# REMINDER_KIND=morning（既定）| evening … morning は入力促し（平日 JST 19 時前後の Actions）、evening は JST 21 時前後想定のセルフチェック文面
set -euo pipefail

: "${RESEND_API_KEY:?Set secret RESEND_API_KEY}"
: "${MAIL_TO:?Set secret KINTAI_MAIL_TO}"
: "${MAIL_FROM:?Set secret KINTAI_MAIL_FROM}"
: "${KINTAI_URL:?Set secret KINTAI_URL}"

REMINDER_KIND="${REMINDER_KIND:-morning}"

python3 <<'PY' | curl -sfS -X POST "https://api.resend.com/emails" \
  -H "Authorization: Bearer ${RESEND_API_KEY}" \
  -H "Content-Type: application/json" \
  -d @-
import json, os, textwrap

kind = (os.environ.get("REMINDER_KIND") or "morning").strip().lower()
to_addr = os.environ["MAIL_TO"]
from_addr = os.environ["MAIL_FROM"]
url = os.environ["KINTAI_URL"]
subject_override = (os.environ.get("SUBJECT") or "").strip()

if kind == "evening":
    subject = subject_override or "【勤怠】本日の入力確認（21時）"
    text = textwrap.dedent(
        f"""\
        本日の勤怠は、すでに入力済みですか。未入力の場合は下の URL から入力してください。

        開始・終了・休憩が実際の勤務と一致しているか、もう一度だけご確認ください。（早退・残業・休憩変更があれば修正してください）
        休暇を取得している場合は、勤怠に休暇が正しく入っているかもご確認ください。

        ※このメールは勤怠システムと連携しておらず、入力の有無を自動では検知していません。

        {url}
        """
    ).strip()
    html = (
        "<p>本日の勤怠は、すでに入力済みですか。未入力の場合は下の URL から入力してください。</p>"
        "<p>開始・終了・休憩が実際の勤務と一致しているか、もう一度だけご確認ください。"
        "（早退・残業・休憩変更があれば修正してください）</p>"
        "<p>休暇を取得している場合は、勤怠に休暇が正しく入っているかもご確認ください。</p>"
        "<p><small>※このメールは勤怠システムと連携しておらず、入力の有無を自動では検知していません。</small></p>"
        f'<p><a href="{url}">勤怠を開く</a></p>'
    )
else:
    subject = subject_override or "【勤怠】本日の勤怠入力"
    text = textwrap.dedent(
        f"""\
        本日分の勤怠入力をお願いします。

        早退していないか、開始・終了・休憩が実際の勤務と一致しているかご確認ください。（早退・残業・休憩変更があれば修正してください）
        休暇を取得している場合は、勤怠に休暇が正しく入っているかもご確認ください。

        下の URL から開いてください。

        {url}
        """
    ).strip()
    html = (
        "<p>本日分の勤怠入力をお願いします。</p>"
        "<p>早退していないか、開始・終了・休憩が実際の勤務と一致しているかご確認ください。"
        "（早退・残業・休憩変更があれば修正してください）</p>"
        "<p>休暇を取得している場合は、勤怠に休暇が正しく入っているかもご確認ください。</p>"
        f'<p><a href="{url}">勤怠を開く</a></p>'
    )

payload = {
    "from": from_addr,
    "to": [to_addr],
    "subject": subject,
    "text": text,
    "html": html,
}
print(json.dumps(payload, ensure_ascii=False))
PY

echo "Resend API: OK (${REMINDER_KIND})"
