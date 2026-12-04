Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422645;
	b=Ysqp+E067439L8KWbpsl3XF3z7YeT3A9gvAKMAm4SQziP8jLugMRPrLZtIR9dSffyhOK
	 1qbKqLrdm1sCLO3WPji0nUfWCe+/HejG7YT91mPaPtQWqFSTr7lAMnVlIpOguuxJAwY77
	 vPRl2TFFBKidRYAooWwMnEHXX1Afq3F+/ZWnCMZmHp97uKLZchJMWkggWv0HZmyGzxH+v
	 05eqEDjgIaq+D8n4Cqxl+RO9pReKc/eK5dNkKThWQxHN28u97SP2Aov7bbyasMyD1d2MX
	 nn82xZ2BuhEUSZ6EzYkj4WNywVFxU0Zav87e3ynTEanexnH4TGMhOfMkTK6W5A0JA4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=7qfU4td6gz8SmvrrLq96LWCgGmYhrnjBYBCKg1gviDA=;
	b=0XfU5hukmF7iDFdDibW+oL+AAH1KesD1pEPhtfAb/1Pho6reqP6BcR+WXLIqIlFkOZPR
	 fLZSv9dM85L2c0PvbPOgNQFulkqQKxOPsY4Sye62MTgo8JMg1vb83B8YN0lxsQ9GA+/G0
	 leHUMEH2+FPyT2qevJWWrY1F2LPx4WfC1l1WTQryaOvemn0MaZnXcSYPplamAPXl33D5F
	 daPEMlnD0rPLZwIYYbDcEFEHkJ+7YmkGvQxG5V6EDnI7/5N44mrAzsIIJYTDJWj3JJZSl
	 K8YdD0O337QTP+AlkNIAr9GNVov3mReLunV7wueQvzHcQ1aaQ/JZ4cgy7v5p/wyMIuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OoSnuupX;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28438606A322
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 22:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28438606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OoSnuupX
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1699696c88.0
        for <io-uring@vger.kernel.org>; Fri, 04 Dec 2026 14:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796422643; x=1797027443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7qfU4td6gz8SmvrrLq96LWCgGmYhrnjBYBCKg1gviDA=;
        b=OoSnuupXF5fgqDX3hI77Gsu3OhPdOPN5lp9wsjHKMFW73YrblNJ1OncX2ZLYUHR2sG
         lTaQYnImyzy6AaSrnJ8h6GZP8d468mCnMlcnAPXwzmP071c4GmAb6KgeTKvR6+7otuhp
         QfFAmT6pa3NN/aaKRzX4ujs1YOZgU0XF6h4meLIb6JTd+lag603dtPl71gSUMHyKO1Fe
         lk8aofY0JF30BrlBcfi96/s4F6cFQeyuxRF+hc+Yl4zh0f7aHJsyliMdvIt6yudDrbne
         oLmrLL/8rnfwZMLcx1qJjUiEiDnWimCgJOFhfcCQ/HbBbVaBErPBqa33AUz64a4PzYxK
         fhEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796422643; x=1797027443;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7qfU4td6gz8SmvrrLq96LWCgGmYhrnjBYBCKg1gviDA=;
        b=IT6jHyjWx0lltIuUkjiZmmFCPc64/KViZf8tYo19xOw7wjJUKfMTUSGI1QA09u+fO8
         rBOkAlpOb0HLswjSjZWdrrNrXmWNDMAtHsmqRDzINIrCRW44jqGiq6pFobeZ5O14C5V0
         SY5lh7EQ3vDZ9G9QfRWXVGBlkdzNBpnuwNtgpIbpAUSORzT2NLuKSxTA0w84G13vtoZZ
         /ORluZ4F406HTe5UGPnFm75rmXtzQ9jzjGx9+pQ0g/y9geJfnG6KeYvqRtLIYogKjo9y
         PrDPoBP7t3JM+LqNAYyA300GpXtlCqDUm2Q2IZzfHV6YjFAPt+a+PTOTQ+MWIBxO2EtC
         S7zg==
X-Gm-Message-State: APuU4Z+thuKVCw8rld5Tncb3frXoQcKbm1wDI7CC416lEMOowS/QiUNz
	pO13uoqp31/8ezbkCOONrFcm2g+a27Nc13emj6blP31YnB8Nz0lKhIcBgRgWQn9BnXc=
X-Gm-Gg: AZFdTZcssY/cVaGu+rip//JPipq+wnK0aQVKYBTbxjTwzmVXKpUJ3CBv96O/WjF7zAb
	fh0T20RIC8q4Ven1zA64uh0ZFWRR8jPY8Jp0cdNx+Pb61z1EWntB4kRlg54dUD0hzul8cvO4PeQ
	GQqMbqCFtRsyW3uK0uP/nKSk7Pp8IJOdKjX9gG6G3KrGMdRFQFiOGpgyoSX5sLzd0eahfQTAmFO
	0LPwpoo61mDVpCpLdt51FMC9a3ywMX9HFLhjfBvDwqrlXoAnFqnVaQ9WlDNpA8BryUCMwJImVZU
	IHeDx42B5tekdDWKXmL1JnHOnlV6aeaI4fMhLoMbZoQRifVIhJNXF6sEOAIqvuybkCbc42AK9qL
	AyRDPIEDQv8sQ+sjbghOk0Ir50p+7mWrsx3+uHJjBpjxAj/EH58r4pQxIQcTxUHw1ZKLQo3F0rk
	sUb/wyvr7hPD3YtX9mcKKMuPncy4ky/u5hY7wrnSXQZghkp8MJ+qkyXd7ACDZyocFfd6xi4nDnW
	xEbzONEWw2hm5bsJgb4rW8bmhVef9GCesdJ+6sck4rxICzDz3Ww1zaEc+iJxkbH0ln9hlaGffRA
	yZJk8Gpxw26QxXI32zg3VfHcYrnMupexu4ktyXIsWeRj6O7xA31g7N2EY7eeC22r0f4FZJues+U
	YEEOeNK4+F86GtqY36nKYYDAWi5DDdI6ARVgJ2GD8Oo2DT5u2
X-Received: by 2002:a05:7022:b18b:10b0:1b5:4b48:b9fb with SMTP id a92af1059eb24-1b5d705e190mr2853027c88.5.1796422643191;
        Fri, 04 Dec 2026 14:17:23 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm10238644c88.14.2026.12.04.14.17.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:17:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Pavel Begunkov <asml.silence@gmail.com>
Cc: tushar.gohad@intel.com, william.power@intel.com
In-Reply-To: <b69e4a4590d74247e0708d257fd720ab65207f87.1796301154.git.asml.silence@gmail.com>
References: <b69e4a4590d74247e0708d257fd720ab65207f87.1796301154.git.asml.silence@gmail.com>
Subject: Re: [PATCH liburing 1/1] Sync io_uring.h with dmabuf regbuf
Message-Id: <179642264207.177164.10152827538351476509.b4-ty@b4>
Date: Fri, 04 Dec 2026 15:17:22 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Thu, 03 Dec 2026 12:35:21 +0000, Pavel Begunkov wrote:
> Add uapi symbols for dmabuf buffer registration.

Applied, thanks!

[1/1] Sync io_uring.h with dmabuf regbuf
      commit: ed312b3c94f16aea679f689d4950284a954d3b5c

Best regards,
-- 
Jens Axboe



