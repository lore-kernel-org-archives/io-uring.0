Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992998;
	b=3wcxZgZdVmEgn9iOQ3KeicSqB+Ex2clrDvxVrhzQ8//+oLU1Wkj2D6czum2awzlMb5Tg
	 S62rSuGaesPJ2H+pZAnvB7DXt5X8ogi0ISv+wWeeVm0gfKiSC4q8elZpy91FRx6w1QdcU
	 9FvE6sb0+qxkE9T5RM140SZs1FZO2j1fRBL0R+OIJh+DPn3bsVDdpqawlmsxnI9dCZQX7
	 bOk9X9iFLqFhXzTZoGcCCfOw6g6bUO6/CIMKxOCx0kc9C5E0GJsKfdeRWIDk7ZnKvZyuV
	 lvWjNreQaqvOQFOWJv6JLK0Vf9WHr1yYhmc6BbkN5AQGzeKK0ra1wLh/v87BOsycQ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3VfxLl8gnRpvF+HXhSCMGNLAERNnSYIZZpon0wOiBqg=;
	b=JPj8B7mSk/3cyPaUhKYE7uKJoeHf7ZagbyudPvPmaoUKwKzXLjsEZUVmp6CNO2iPg5De
	 sWokfmY9QzdgBMLTIIAOoelpDW+iOk6YKsPq2yhy//GC0NyUKJYL2DbetlV61ga8m7O+j
	 yA2+4v3q6onaunp6hV9rnpqiwjRH5CdtBOFT3o4Rcdyd9b9ym6pMLmk1ALMuEHDVFDuok
	 CKUQh0WaeQWudtBb7hnxDd8vU4Z1S6NR13iLc+UNgkjiG/UJQNtxfZfaiFM4K3CCgzzSU
	 ruIrCjBwJyNNrKUWRzB96ui2LocovhIGgH61ys9FnWIi5pyq0T/dXae+C45Tn43i5Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzQzD9f3;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9DB606A329
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 12:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9DB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzQzD9f3
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2e1bbb7dso3491855e9.0
        for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 04:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796992996; x=1797597796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3VfxLl8gnRpvF+HXhSCMGNLAERNnSYIZZpon0wOiBqg=;
        b=xzQzD9f3GdpLiY6BXS/hs1A7fdr3NZax9c2wYmHqFvQOpxZ8SVjzDJWvn+3qMAeIIT
         7vUGCGzJldDUrxkwRE5VfpfaJbzw7YWwzE2HAKOYt53eGkISKF4yYth8nwFqfF0bWki+
         F91lscr+xaPuVYxUqKFzVs/Ppd785ejacNWikPtiuYsINRpL8qCnns0yvbqOjYQTidgM
         T0HWlL35qeLfCQmtGzo4484tKeSqAO3UeohkMZUzsmPkZLz4D7BI1Etku3HQEpnQXqOr
         LdXoR/Go0u3xmHvuBWgfXnWJBiurnALNOLI/qBdfvr77DnG1kGGFzmtBtHLD0AZ5Z3Wb
         i12A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992996; x=1797597796;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VfxLl8gnRpvF+HXhSCMGNLAERNnSYIZZpon0wOiBqg=;
        b=zFW+LNlXMiBIHRMhXM82sB4ZKUtAt/Vd+Ov79WSInnFMnX0w3pduSiATiKhzYwdLdi
         9W3fXZLeLXRYjSyOiM4pwYnIEu3BfA2KM88OwF8eA0XqHZqU/qbeR8Sby6Ppq6HFcI37
         jBW5MlP3ZX+YT4eC6ANizWyllBV+FZsOTS13sSPIMS12GID5bH1SuWtI1zo7TewoUVLn
         xfjxL3yFAofE0s2pmohAHvKvSSLHikGxb9GDHgDsFoNZIbFWuWhAyt4OH+J396nnEBA7
         4Tbt1i/peCZd7Ls1IiVMPrazLnR4H2BlF0swbJmhINxZ2mpinACL7g/tpbxpEIG+PzoQ
         kDUw==
X-Forwarded-Encrypted: i=1; AL+hErEj8v2YI9M0xguMAwOvJsOudgFbk5K1IQ8x1/6HAs1a7n/ZqmHgaIeJwa/9gU4CfNQ3C7xMvxvRzA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8VZsN+xltglF577L5V3/f6lVN/Xu7qLSO7Ane8UMKODpGZNRIx
	5IYKR/Pu3t5v0WF4+RP6UxzgMAlhLruJnZJzpTDV4/qriaaA6b4KV6BT
X-Gm-Gg: AZFdTZesmn6e+yhvkyjhC6lk3B6h/AH6LuEk0xY/ftm6qgqrTmGJMbhTZUNgf2wTYwt
	nuOliN4wofvSuA6ktsW3QYCrd4NJ1g/aTEdA2yh2w1pjt+dr57vw7mPyjkuJORkcaGqTWIy2IEL
	09molwBmwKnr1ABzzi98RtNaJiaVOh93GllPw+8BROlR3yC+05AaVX8tbXt3ffS95nSB0ytqDvY
	vYx+lnSC6HbteCx9AXF7rFQ4H1gWAvrwzaJkMax2Ba8gCcjfyRHq2888g293V2gPX+uHL8H+p8G
	hW61Opw0jBSpRj2a8Q2Ev4r8Suyx1usjOYEuTaQYUajECahibQkGC21MFWnlfsSJE63K44I8A/t
	xssOrhB4nO4scP7QANJcMJW8HNxBRliJ2RWYmiqWDLPvr4DjGXhOF8VbAB5YEOWLN2XaRkvBa7p
	dIo99Qj2Vbsz/6fqRy79tI/niMEzxzSQmsr/2vzdijgb9T9P9nwXEpQSarb0Xc32pK3wgtQAtZg
	j156aygNZCu3lmz9OV9OnRmzQ9sNtxBPDnrnPJMP2o5NaHSBKHB2pgepS2AaGwIgLZn2T6CmwG/
	1SgDCt6oEuuctX4gf20OF8+kUheApDGUo3ulThjdGVhQMqZhHDuNot0ZIHm783gYwFfr2Xwi5gS
	y7Glcl1PnnTy75uRtO/0PYer4FZteveW1jZxYow7TVvR8sMG6Tvu3b5ampqjrhOSwznz7GXmy4u
	M+NKJ6Kn09Ed+qrWFpB87Fguzr/jMIF9ekKgYMMxm57xGsaw==
X-Received: by 2002:a05:600c:4743:b0:4bc:2f11:a0b0 with SMTP id 5b1f17b1804b1-4bc2f11ab12mr16056085e9.5.1796992996264;
        Fri, 11 Dec 2026 04:43:16 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm47089355e9.0.2026.12.11.04.43.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:43:15 -0800 (PST)
Message-ID: <2c7c4e57-a4b2-4149-9b18-b35efe906d30@gmail.com>
Date: Fri, 11 Dec 2026 12:43:14 +0000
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
Subject: Re: [BUG] io_uring/bpf-ops: closing a stale BPF_F_LINK link
 unregisters a newer ring's struct_ops
To: Phong For Work <phongforwork06@gmail.com>, io-uring@vger.kernel.org
Cc: bpf@vger.kernel.org, axboe@kernel.dk, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com
References: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 18:47, Phong For Work wrote:
> Hi,
> 
> bpf_io_unreg() ignores its @link argument and ejects whatever ops->priv
> points at.  For a BPF_F_LINK struct_ops map the map value stores a numeric
> ring_fd, resolved with fget() on every .reg.  A caller can therefore:
> 
>    1. create ring A, put its fd number N into the map value, create link L1
>       -> ring A installed;
>    2. close ring A and let io_unregister_bpf_ops() clear ops->priv;
>    3. reuse fd number N for ring B and create link L2 -> ring B installed
>       (the same map is still READY);
>    4. close L1.  bpf_io_unreg() runs with link == L1 but reads
>       ops->priv == ring B and ejects ring B's registration.

Agree, it's not very consistent. We should just disallow reusing
(until proper program sharing b/w rings is implemented).

> The old link must not tear down a registration it never made.  I have a
> standalone reproducer (raw bpf()/io_uring syscalls, no libbpf) that
> demonstrates this on 7.3.8 (run in a KASAN lab).  The affected code is identical
> on current master (b83b037f934e), which only adds the later .validate hunk.
> 
> Observed output on 7.3.8:
> 
>    [+] L1 installed map1 on ring A (fd 200)
>    [*] link M2 while ring A busy: -EBUSY
>    [+] L2 installed map1 on ring B (fd 200 reused)
>    [*] link M2 while ring B busy: -EBUSY
>    [*] closed old link L1
>    [+] link M2 after closing L1: success
> 
> A possible fix is to remember the installing link in io_ring_ctx and make
> bpf_io_unreg() return early when it does not match; non-link registrations
> (.reg(kdata, NULL)) keep working because both sides are NULL, and ring
> teardown still ejects unconditionally via io_unregister_bpf_ops().  Patch
> and reproducer are attached; the patch is RFC/untested-build, the
> reproducer is tested.
> 
> Requires CAP_BPF + CAP_PERFMON (struct_ops prog load and struct_ops map
> creation).  Not a memory-safety issue; impact is a silently disabled BPF
> loop registration on the newer ring.
> 
> Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")

-- 
Pavel Begunkov

