Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023675;
	b=vVJaH6gpKfid+uGSD/c4HpqcErJTVhZFT6UwJ64YL0w5ziuhTLlXSW89+1HtgaW3BaGq
	 NlPY5+spagrrhDST0dlwnvtXqkURPh9oap5Q/pJwB8qlFhbSUGu8G2O4rfWR/OX3pUOgZ
	 ZrZkYdXTcZOFujLJUpViYdZiAEYX+LKugzZYcKvmhhkXvBDVlI8EVKXQbGeTfi6Jf36wz
	 z40P5VYkzu1GBxTveka3m3vrEkgYgHO2sX+ZncakWkYdh+oJG+Ui6ewcpipJWVb8htX3m
	 bEyqCHDSVCXTptKdJM0MMwuY/JkLEHyaQC8NuaJOMPY9YsxhblkSu/pp1ynderyUOhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/DFJNYbrykBDt15+LAwFpF9eXsZzp9lBrB+S4GevBBs=;
	b=Db/Ooq2oQoOx+IWHrBDgBkU/ObWva+hIPVxXWfwy8dvXIxHIhQl5uWLnuZoNBzkf7QmB
	 XM0oRcmNT+btPmkfRgoZXIq3iNyV1th5A6Ugqkn3qpezVk94BYGgfIwfLko/91+wyZMxL
	 1iXaBONtImGqC3KixiL8JLDPylbLINfUuk2lOBTGB8le2DTjxAxN0KlsErsW7zX0oRI2x
	 vQzXk/uBHRMQtstUMgInBnW2CokBvo5/3oszrwCsmmoNtBVvdO5CxtncT+VI0ohHVNte1
	 jdR9PKkfbpxYI3cuR7h4ZwTYPAL0LaFAVufEhTsyR69eso3w2+kua3cwLj7RruQ887Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fghqWvhm;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F6E606A31D
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 21:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fghqWvhm
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so2865088eec.0
        for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 13:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023673; x=1797628473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/DFJNYbrykBDt15+LAwFpF9eXsZzp9lBrB+S4GevBBs=;
        b=fghqWvhmWQ6r1t6GpkzUIdFg3CLBoMuBXT065O8ElD11lB325HLDjOYjan55x5lpeQ
         KHNwhMomje7BO6C+2VJNcNya2iVN8XGjc2k2ZuLQ1/pjfZhiebFkEB4u9aKPPqewGMgK
         PP69S+Al+DizoS2wBoKZezQgY44f9VwVRdWLszNVOuleGFBp3RD99Y10DDG3SsdbcoTd
         haK3SavMRWEXMiiCx7kJUkGL/wzi7cgiyH6hGhxr9/6EzB0b37m0Pkk8ohhxEBnDceZ0
         Duv2pPTkX6ul1jc3fP29W/5oiQElZF7G4C1UU7vTcejNwoCd/PZM3Ra33R+Q+26aqlNG
         fOtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023673; x=1797628473;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DFJNYbrykBDt15+LAwFpF9eXsZzp9lBrB+S4GevBBs=;
        b=S3QEt2ejx8bHu4tn4aljyrNbPar3OjySYha/S5feH1hdQC+gdRTlCN66CkEzRFsSGA
         qELiuuXAwZXlbUaScuxr7fTgdg2izD0Wvvoa1SzJzVvNcbA4fJeA1IZMzTqeMGFMKdcH
         lV1iIuh+66JY9dpcQcs5lcdcIwtbxAybhORFAbIWwek/L+gAJQyXEoPwlVV7RWwLWvS+
         E5aoeGJXxzKB36Mqsq41/QqYy75J9nkQTG6KadzPDOoxwmZsHkgreB2HBpRI1ybo/T4I
         dKr00R8tshkGhRE1U2pE+a3IyHX69Xs9bYvUwP1Kstmq1l0CX/td5akDHReAlaT8ZaYz
         6BGw==
X-Gm-Message-State: AB4q+uEMprjirB7zrh2n/4iYvOoiJUrfu0mIDxLf5Q0x2h9svbyCospU
	agSMd6trj/ubg7kJiXPQEEO4mMA5OBC9zxb3lMdkBA27EyGx2KZAAQtD5pueMYhIC4Q=
X-Gm-Gg: AZFdTZctLSvIVpjpP0hraMS+ENW1GQQKtkwqhOZUaNe0awfqqgXDcOQVgvwFbsHsEiY
	Ii3yoc5dS1Bg0NWlBx9STRg8CK5p1/9vLr2UcFlH/7oMgfqz2KrJNwrO5KzDo604FMgAg0ofRDt
	Ji4gQmXHtWjYGzyp0fuC7V9LSFHY5xpV90MRQHiyqqKIztrEYR+o+uMN0YE+Ql5itUpx7Shy4Ai
	B2XHlL2W7HbveYibznJoGhTOHlgV5UnanIC5eBlOkpilWYTqTB3CgSpQRtKwcry5B1vxW947/N4
	36SUqFofYkRcRrI7UTC7VmHw0orxZTUu7KDeMtlSPVq83g/nEq9DJrYTm2ioJjciaqoc1GW12wY
	EcU8GXsOh8EKJaS5uOoCZT/VgXfCBaTTGMhU21R/r1jILwtbj5esOC7uYq2HWBXAdEazrj/A0Ns
	VRO9imve2FY0ckqK6zxkGDumK6FrFAsllv5wAdeDC21AwXEQOQyY+1Bs1zXKfgnoJ2tDcAs93dQ
	d0nhnhjv4V0dei/EZOWBoMTZzRBPHAw+LMNPZVOXNib+/+TgfQoq4B4cVHwqi1tzoZq1Ei1BA81
	vULZPaSiUqxHEIdGwX7ugnq+NRN70nZN9hgPibx+S5XBbQpDQo7lmRWAnLHYTPKtUSfTrv2G2pC
	6UMcyhzhSiTISklemk9UBCS11nlJ3226FjjeI96GeU2wZxLD3
X-Received: by 2002:a05:7300:324d:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-389e3650d49mr4190830eec.30.1797023673324;
        Fri, 11 Dec 2026 13:14:33 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f38e86f6sm1586669eec.6.2026.12.11.13.14.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:14:32 -0800 (PST)
Message-ID: <5342e532-9935-4106-b8e7-b39e69fa1a0d@kernel.dk>
Date: Fri, 11 Dec 2026 14:14:32 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] io_uring/sqpoll: stop SQE submission during teardown
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210160535.54513-1-zhaogongyi@bytedance.com>
 <20261210160535.54513-2-zhaogongyi@bytedance.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261210160535.54513-2-zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 9:05 AM, Zhao Gongyi wrote:
> diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
> index 7a83511..dd2785c 100644
> --- a/include/linux/io_uring_types.h
> +++ b/include/linux/io_uring_types.h
> @@ -340,6 +340,9 @@ struct io_ring_ctx {
>  		/* internal state flags IO_RING_F_* flags , mostly read-only */
>  		unsigned int		int_flags;
>  
> +		/* sqpoll stop-submitting flag, set on teardown */
> +		bool			submission_stopped;
> +
>  		struct task_struct	*submitter_task;
>  		struct io_rings		*rings;
>  		/* cache of ->restrictions.bpf_filters->filters */

Blindly tossing in new members and not paying attention to the struct
layout is a huge no-no! Please check and think about this, there's
actually gaps in there you could use. As it sits, you're blasting state
across two cachelines that was a single one before.

That said, I really dislike this patch in general... And I have a really
hard time seeing how this could ever return into a hung task problem? Is
this an LLM thing, or is this something you actually saw in practice? If
the latter, please explain. If the former, let's please forget about
this.

-- 
Jens Axboe
