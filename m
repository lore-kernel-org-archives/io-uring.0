Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614661;
	b=Q0IyaB5aqhleBiINuRIi9AN1H3SNHjmV9LfQMJR2P1KqPz5xNjMzbbkz1MlBZSKct2TM
	 hhPn66Ah3yjICeBcVCQExbAvosaI8DzPUmGPCJH6AHIcwEMO1btt52XAa2++5vmiJI7Cq
	 A11JuuazFdVRFt+HSF3Aic97NoEKib5+R8D0YA2aP/tH5Ax7Ch+s0FlD/NJvtIhasCjvK
	 0tariNdb8fUl1QqZKfxGUH7NP9bZB5U5rbnPBk091v0eZV5zoHyQpe1ag27xu2gnZelLY
	 Ijio6b6qbaXCMLMFhw3WhK7a4vWobxoWyYueW9Cx/xl9+ecuAxsmcnulp463L4rfjgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=akhFIdywiQXnFdt2m5z3l+VTT81UB4v03rR71+g8g3g=;
	b=FZrFheLuG9H6PDjpLNwWOBRBhFqmuvj+94bSs4QrHmpov5S2gSJCBYxsy6nc1rYzatF5
	 zvOP3KbNCSJRDQ8v04a6xwKMl1JUfMy0VuL2TaFSCtNpLEbE5J1nL9atNpS+rdGGKqncx
	 0g6Oc00TTHvC/8Gi0Bp6liwElev7TVp1SM+k9jbzJYKvV18aLvbQnvG+9veXN3KRH97Xe
	 gq2om/KshgACrgo+lKg7PbI1PXjr+X9UsZ5J/CTC/85JJin6mp9Ef4hgwg+wIJN20vKe1
	 V/MRG0FeGs71Fti11kqDMrnErzq/w+SUjOoED+kGg6nPVOgVyTKQyFL3XG6oEPXqlyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=y2quJSW1;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA593606A321
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 03:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA593606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=y2quJSW1
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38190551625so3656329eec.1
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 19:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614660; x=1797219460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akhFIdywiQXnFdt2m5z3l+VTT81UB4v03rR71+g8g3g=;
        b=y2quJSW1Qlo3397YTiZDL/hPCw+qjc+Vy0okMHFCyl0o379B4OBoAEaw6TP4+ziqVr
         fgmurIk5geZZ4Vv/xogpYzgJxPpyFEvLLBud+iYmS1qFbOczOlsE+Ql5zVUx8ki7wpaD
         x3YdI1Q/td4/YxILurgM3EyPoS6CbPt8IwzbOoabxJntT0rExML82wYfxoVMh5cgeVuN
         KhD8o3TiIJ2pUJUVLX5P0ELxYRoR11iTdV6+mfTCviUA7cZZGSlh18L5F5OML1lHUpwR
         KmtwHi2bfvLmgI4pXaG73GAjf/vheOLBHvJD9XkQZUZZZEUj5IY3JqBYQbwo0IIbuxqx
         dVwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614660; x=1797219460;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=akhFIdywiQXnFdt2m5z3l+VTT81UB4v03rR71+g8g3g=;
        b=EiwLSmm7UeJvJzCEzVV5YOcusLiIrh8qEljHW9ht7uSY5TLr3sTF99uMcGaDDHTDDR
         hGQlrOEmUtyE4SpLImBghBgLzbAOknxXTCm4Hr/HDPEg04EG2QKImHfgS37g2bsKr0mb
         7h7g2duQRUEZku/0nDCCCNePvUCcCNwthZQH7shwelzlG6JF71qgc3Mm21TKxvyoVf2s
         J6c4LhE481KqorVog30ehYcZk2FjJnn61jWlSMsxGFY/VTG9/i1bfXXnQLJPgSbB8lUC
         UARfIH+Im4B+OENdRLvKk41iLydmdWYIyLeVipZTf/xuWbYyfJ146NU6Gwt23dSAMM3P
         EjXQ==
X-Forwarded-Encrypted: i=1; AL+hErG54ygdyI53wYNc8MFDeLlE8V9ME5QGbwH+LuliMS/7Ot09CBXi2M/SOo6DAvPDmzti4abQ48hVEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7ZEGdf+Ir1lf9ZDN/Xmz+fl/zwIJTelnMhxw4Ab2QIovURy7A
	QbuIEuW1jqhtEs3h4us5EMkyOU4E+qSt+Ywl4bbDD8ailYNG76itnahkM8yorsXpqLk=
X-Gm-Gg: AZFdTZcc1oQF5Gb2Lp6DqPfcR4IA5Qbu/o7gdfOjJ7UfJfSr2AQiJHtEI7IB0t1ytSb
	v/Fc3rrJu2z11pFdokniHHewKuPTOcxmSFAY5Z+aeCPQ5uib7nwt2KxNTCmYFjyOpBNMTNR+UsD
	Bk2798VJ4ImPfFbbhP6EJdMdlN/f9s6N8+Ode96WzC8SYcXsGyX/+aet45285eKqCQ1/GMJyLrU
	1v5Px0DcOojQ5Ar3hXxNATnPJ8XDmjVzXc5Zy+6RwPbcvh+ULziSildA8ERaVxo5Ry4z/HRftVN
	4pnqc+TKej4B/dgKET5oH7Kk7uWz99W8l67EBHBSi68qByThADosMz/pwgBm3P3kpMXAyt8JKPH
	QmLWIhPyBpG6hwkje4dWYbFWEtpvBjEeUs83G6qk1XQzeha4eelGP7U9Ux5uXi8VPhrslNiNcaN
	jXI7WrGGplwkn4aVUgIozM7O752UhvceLoBG+ykHho9Yvzt5zE7sdW1w+WGm79aFCg81AJOHPCc
	gfrzm/h6JkAZ8LS+OJAwULuWEswngSTC15uhdzz8sE0/XHJpcUtpZ0sS0epTH6wbNT9sHSs33av
	suEunDGOC2f/K+eRPNr39UvbeF8mHUPZbHE4XhpFXeDBdOCe8lMfs2jZKwgN6QhhhuNS9tmIf2E
	4aRSfKQml4Grd8LhqHo74be/OukanLLEyOe+4rdCUXTvZIEb0
X-Received: by 2002:a05:7300:66c7:b0:386:a16d:1bce with SMTP id 5a478bee46e88-3875220f8ebmr9101808eec.36.1796614659787;
        Sun, 06 Dec 2026 19:37:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm40309280eec.25.2026.12.06.19.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:37:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Norman Maurer <norman_maurer@apple.com>, io-uring@vger.kernel.org
In-Reply-To: <20261206042131.2023175-1-hang.zhengyang1010@gmail.com>
References: <20261206042131.2023175-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH liburing] test/recv-mshot-limit: test that a multishot
 recv stops at its limit
Message-Id: <179661465825.273576.3983089855376945008.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:37:38 -0700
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


On Sun, 06 Dec 2026 04:21:31 +0000, Hang Zhengyang wrote:
> Test that a multishot receive with sqe->optlen set receives exactly the
> limit when more data is queued, with limits that aren't a multiple of
> the provided buffer size or of sqe->len. Cover plain and bundle
> receives, normal and incrementally consumed buffer rings, and data
> queued before or after the receive is armed. recv-mshot-fair uses a
> limit that is a multiple of its buffer size, so it can't see a receive
> that goes over.
> 
> [...]

Applied, thanks!

[1/1] test/recv-mshot-limit: test that a multishot recv stops at its limit
      commit: 3e2328feb4c644193162cc746393461c1d2b6a88

Best regards,
-- 
Jens Axboe



