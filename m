Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798861576;
	b=RlzbiSL4d3rHv45/8FvsYqzelzR2ktvL2F5sqKS/U7SzqP7a3lzIq8GkCb/bnTUTIMxf
	 s3U77rsQ0od57V5vPNhl7o2QUBwFVNNR2zZws9qryIzEHtP5mjJ+J+FIY4u81BwWtp335
	 ESk1wj4UbNZ4ez4NT21u6z5+EX+yw/aZPNFZQNBHEXPUBcUhkmoLtxnllQDQ2n/KlRqcd
	 gLonSnzPtCl7AffMIoE/aETwX8RcxzBzAYJ6Q4Y5ud8YKQbYE7ttJsQoMkGPD31Kw8MWD
	 /2y8/389daQYRsihqe2EHf+Wll59nbtDIyi22XHlyZromDg3i4FE6QLbsN12Tf/L2yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798861576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=r9l43Wh5P1Dd4rXcXX6HiBroK/NTr1HYqtjaTebToPw=;
	b=I5upDK9RSgDBp9LkDDZ5sToic31yZ8E0piI/LsDL24qGhJ7n38oF1XinsNkmfxxRx6sn
	 kwrZrDgTvGVNYM1TJyqNNssIdGoEy+rQ53mKE4eEJFC7p+mXilKYyUjYejtyR+duQbhRw
	 obvtji+RyyJ+RbCgMbrnjPp7ysLdk3c4hgjaewjR7EwjygQf9/pg+Se4tUV33dHybls7Z
	 ebVIFQSNY6Q3aPTJ/x07V9mHnJXBKv2WxkUqtdFfT5HgNsfZsKBSgQqCZrXIOd16WvA9V
	 TfGNfFbkz6/rHubUTupwRKmpjDjrBB7blyy0ocgUBdV4Pzd1KaVX4M6T2/5maL057fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="HScEcD/W";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A2C606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 03:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HScEcD/W
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1d6231bbce7so768493c88.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 19:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798861574; x=1799466374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9l43Wh5P1Dd4rXcXX6HiBroK/NTr1HYqtjaTebToPw=;
        b=HScEcD/W4B93ncBo8xFWACvb3nqYheAQfmXglVntF4rmIx7y9KayTaKTP6WaPEgNwg
         Apd+AfNAPwAdsw7h3Z1HbbuRWH2sncxkMsN9Vk1HOMf3I1lhghkJRFloNauDrE6fxdf6
         VikeUyZQYa0QBP2wXwKJqjm4NKZy2wg4BeX90RdRAlNPGIo6sMpvoeRJcTNSXk5/Q5KT
         XwjXR7RivMSjsIS50ZWxYSK62IESbvqfhhRZ99wj6Ag62xcVfly4zzH0+2rXwZQ5Tj85
         ecNeR1tbXoma/wG9PhvoReRhm0jr+ZiDzmXqypxFz9zC2OTWuIZyybpYok0e9E6OXp5g
         AXHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798861574; x=1799466374;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9l43Wh5P1Dd4rXcXX6HiBroK/NTr1HYqtjaTebToPw=;
        b=f5isKObyl3zNSPEFYoDuxsavsnZElXVYrMnFyvzWSqQv7yl8o+2nVxYaTBp8v7lxO6
         qZDBrrpScjp4/CfqyVdyofKKEVj5DYpUlvkEpIcitJEHWzA5Z/LIzcVbqYZMttyRFQVO
         jDgTcxvy39jhTmEQAC5FkyHnIMFjhf0RFBe7Gdms+ODFq0qaGB6gDi8PPNOYMkMDVXrP
         DT4O8iKkc7+/TSH4Q+Mj2qRW7kDdPjmdP2Jyamu7Qw5dTzu/rWgbCe2IBt7o8vhUPV7z
         OhT6hwXtN9PQ6d7r+4H4srn+3QQn2VCzn67Ii8desOCxpgeeAAPuIUO8LaMRb9iv4rV7
         S1UQ==
X-Forwarded-Encrypted: i=1; AL+hErEro3xUVL6MZi06b16kMjlZVUgS+SfzaFNoj8KtuURieUlc/bfm5LiXOYngcJkxk91wUR8+uA23kA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+MWvDJv2EuIlAx1TmtmNo8S1rk82SaBPhTmHH6SynzTcah+90
	A0udKfMdxGExWDqVj7PR/wDxzhCbIF4IcD8AzYbCZrH7lkw24jBr8cgw54LwUNVQ1Po=
X-Gm-Gg: AZFdTZe32ozKw/7ufqEjjtyy4B3SnVW3Xfsg+WtkbKQ38ikmz8Zz5Y9AxkBNptkhWrr
	05Jzn794QznRFvHPQ8xXUJejDLUdbOOnzFyWKKYmv3nwogBhzSDItWd9y0CzNQrbHToOAIBYw2h
	bkp37iHvm2gsKjhS2BTO0HH+QTMLUHi0iPsK7kWd7lW8Ryd7YRLucfWsOz0lEsTtGpdIsaGjpl6
	+klnpySHcS6irjnJ7ubzrq8whNbbn/xupm3SmFXeJKl/14teFo4hRHs79ytJ7J6hEb0pefh+Vdv
	mGutGLXDIz6fUXEgLHifeAJnD6PME8SShQ43bQaH8p5s4ikrRMvVM2xuEZwbxJ7Vz1OzbVivZYa
	mrsiflo+zG6cUMpWzmjUfo1bWH9/C6boG1npvvfP+8baYSfx0RYITpQeC00W5p1SvGijN7OdMI/
	9606h4FGF/eQwPDCSuDnpqmmCTug3wPS/6xliB4aoziRB1c2Yu70WEvrxIxs00EusiTTKkR/Tgl
	RbbhazZ5EBsnLT5Rk1xQEDKI118o6TF7yS6SinfkO5Zo4XJ0qZ1i4cxJofw3jb2Qmydrib0kymR
	UOBa51II217DjRg3dD7Tu+pGacRGK1iCKKaeloGLsd5ztzqFUmeAD38YOvcEQRK/kEWo1U+FD6g
	oExsunYP++ARI2LpyuM/cHB1s6jNmdHU/AmCcEgToW5DVOqMqUW5ZZ1vLjNl1UJsDOeBlsq68
X-Received: by 2002:a05:7023:c9c6:10b0:1c3:bf29:9e2f with SMTP id a92af1059eb24-1c9b373834dmr36170477c88.3.1798861574233;
        Fri, 01 Jan 2027 19:46:14 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm126511058c88.0.2027.01.01.19.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 19:46:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Adethya Srinivasan <adet383@gmail.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org
In-Reply-To: <20261230185539.0fc87f79c12e-1-adet383@gmail.com>
References: <20261230185539.0fc87f79c12e-1-adet383@gmail.com>
Subject: Re: [PATCH] io_uring/cancel: only cancel matching deferred
 requests
Message-Id: <179886157353.606896.11237516807905289682.b4-ty@b4>
Date: Fri, 01 Jan 2027 20:46:13 -0700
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

On Thu, 31 Dec 2026 10:57:03 +0000, Adethya Srinivasan wrote:
> io_cancel_defer_files() looks for the last matching deferred request and
> fails everything from the head of ->defer_list up to it with -ECANCELED.
> On a shared ring, that includes requests of other tasks that happen to be
> queued ahead, and they are never executed.
> 
> Since commit 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all
> requests on process exit"), an exiting thread group matches all of its
> requests, not just the ones on io_uring files. For example, a process
> sets up a ring, has a write with IOSQE_IO_DRAIN waiting behind a poll,
> and forks. The child submits a NOP on the same ring, which is deferred
> behind the write, and exits. The parent's write then completes with
> -ECANCELED and the data is never written. exec has done the same since
> before that commit.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring/cancel: only cancel matching deferred requests
      commit: 95c364e7b3af0f83c375eaeeac039950e17f98dd

Best regards,
-- 
Jens Axboe



