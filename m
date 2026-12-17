Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510585;
	b=xgdv/UKVNDhiFXkM/bhXAy3gmY9WOh5igk6uudeJRPhmNoFrEE1tpouj57efkCImXrKP
	 kvwpTTGaAzi/3ZJ5h1q8WNqNR4uAlO+aLZtdL3RLRE/7s+zTBWEIuJkcyppdUs9aaQwnj
	 zVRMi1lJpeu8/a5OhJrmP9/QFEyAWD5YLBewfvgdbqtzBJ+TF9dxAF0Z1lNfUa2ILTer4
	 xDAavQRRVmygZV6hIUXn4X6cl9H/pUzHeNVQEPCVK+is820K1dm4icmqJ/uDcRBSu/lZ5
	 yuAQr0TtwlgskbFUU/YawhoXBGz62ylcBFMtRxCibRbsNmFwe2F1m1Su7yf2clm1PyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3Se48WZNn1WdXCon4V8i0UTxuhpA1P6OsBuJpVT5L2w=;
	b=Qq00t+to/v5H9awvezNdI4DfcZRMpNDZskqfRjqs9i4Dyzte5ImrG1L4Bm57qOsCbQPE
	 fmdVSi14kNlLAzeBwbJVQWVXCB1jRC6oUbbG96gLefAm6piwhE+8UthAl4juoEAHjcZKF
	 p2dJxEfqquozaJZqVvi0I9VAan8z56yO68MS55WP8Wc/R1tsopopAwX1IcftcuEvxlPnU
	 eivTTVmsdjh8V2rMBQbxNhCUpozDofNRFkncZP73Cmnt3EK36/zPs26fqCP+hl4Kpcc3y
	 W6xENb+89rNX1Rxu9u6/mKGdRYSvL1Ag/QE1w55cgVVdhZCHH2AIW4PRND2chiKdbtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cPz7M8ON;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B34F606A689
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 12:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B34F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cPz7M8ON
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so1076029eec.0
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 04:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797510583; x=1798115383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Se48WZNn1WdXCon4V8i0UTxuhpA1P6OsBuJpVT5L2w=;
        b=cPz7M8ONcqQmtDX8yNDMH1N+N/owX1Jh1gvzt6TxmH4XkMyHLzy+xfMgjQ1qx/WdYe
         ZqlwHG7sykPPmUocfB2EwKAC7B/No/WVj8NsWsNeQuItsp0hwosi5kcHEBjWNHHigFpl
         PUuBA/UDXBkPBTmJiQ4aFvZ3rHYgFSsoRtTffhcUh7P/czzcxsb2JZxQk+pTeVB2ADJv
         tCPXT/ESWp/kkP6hqdNmjVa5tJkEgZ4UEflJ/JsW4gVUDcZWBrnFzLOPY3AkqFr3q8WV
         rPvfXI6KuFWtXNu5SDWWp1FSTVfWiFkMqCvujjDKQIjHWfnZCmah29unZiCdrf3EKtiA
         gmyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510583; x=1798115383;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Se48WZNn1WdXCon4V8i0UTxuhpA1P6OsBuJpVT5L2w=;
        b=mW/KoNe2XqaNE1Pgu6B5bCs0hZGEQ+Bb6YxEFECuPjkmauWHbbosWZak0HBIkbJV5b
         AXhQhJNiowZFYnHu+p5Vap+nwi7cEJlsaX8ZcsFOmIX8PY6qyID22acCZtHClI2jcAbK
         D1yS12VD2IxFPra6HE26OmQoSVtgproo9ZV2OhskmYsDP9YJAaPNdm3wJs8AF/d20wmh
         iec4e1ea+1E4/CT38bbEFnB7J7gjQQsPO/RnnkxSz4iYpeDLvnA8t7SufgXxIkG9i4+K
         b29GB5yXrCui2CMz7Ychu6IzNac4zs0UYUWbx45Eo4ABciE5V6wWU1Fu5ofeR3ER42Mz
         BrTQ==
X-Gm-Message-State: AB4q+uER8MvYhPnyMlSTQB+ssAPTdfIMk1f5xnSq0eHIxh/TeeDrPE2N
	z3KkEhPXaSOqcNT1UucVhd7iAtxi6cb0DLGspb/g3mGHMTmRRh11QGyhDnIlP1aYFzU=
X-Gm-Gg: AZFdTZcM3T+RY+6yAvbxSYMzPe5ApVjTglGrxRx+m9Q25CGzuycRIVEjco/77Pjnn2t
	LMd6mymatEtY3iBtQ5F442pJRA563ne+IiHdg+KAjgARzQrWtiyMLm0uBEn4hv+a+GSpPxmEkHy
	e2hI/Mhuz4FmyfgzNF8xd3BtS+Y89EthJ55qfhdXDW/txhO7dVIs1FF+H5XUgwYWKiTUArhg8il
	ypDQ/XlZXWJKCEPxkmnhw5SIJdrQhZ/JHH8GxJjx8L6TMUWrrM2eKXI85udRwN4/dQtd2frBs7y
	QNhxSLRlpzyPi1BRb1gzb1C/gx8av+c/szz+zy37KhZJmgXa8V4lCRSWIMLvvQdLkM9RxJr6Yv9
	QRlv3cB9VP6DVtGjknSc+nRrmVRXpx5we4Ff+vuY16YWFPYxWaaV6qggeJzoNQEgR/SNq8s/7nm
	HpTZ0T79Wkl7E6iaP9Zmx+X2p3gQ0Cxxq71OPsWKd5TYnLI9HPZWB25mwlELzfwyP5R8MrWJi90
	CcrV/4fJdjHklejgcE/RAhCOVtA7juv59SAYq93TfrSiM5+QXHwB9YSedipe1HK5B+OMvbdXsOa
	yqmz3bgXQFVnP5VPFh3mzysAXfbDUT/IcphEWM38xb5+bdZfDQaIemf+WejopYz2EhgnD6TRnJu
	4IFksajzfVPjIal5sFhQJdFa6Upnxw9bRTUKscSI6X2Pdn8KfMk68g2kidjHHPDQWq/PZfSBTLi
	BsLrBcpmTtSvALLTM=
X-Received: by 2002:a05:7300:2148:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a725f654emr2112260eec.10.1797510583352;
        Thu, 17 Dec 2026 04:29:43 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm22123184eec.9.2026.12.17.04.29.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:29:42 -0800 (PST)
Message-ID: <a9daa7cc-51fe-42fb-9219-5d54f159ab93@kernel.dk>
Date: Thu, 17 Dec 2026 05:29:41 -0700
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
Subject: Re: [PATCH] io_uring: pack struct io_kiocb to 248 bytes
To: Wahyu Febri Tamtomo <wahyuzeros@gmail.com>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org
References: <20261216113857.15841.0bfe6f01@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261216113857.15841.0bfe6f01@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 4:38 AM, Wahyu Febri Tamtomo wrote:
> Removing nr_tw in commit d46ab2c98aba ("io_uring: switch local
> task_work to a mpscq") left a 4-byte hole after buf_index in
> cacheline 1 of struct io_kiocb. Along with the 3-byte hole after
> cancel_seq_set and the 4-byte hole after poll_refs, io_kiocb now
> sits at 256 bytes with 11 bytes of padding across 3 holes.
> 
> Move cancel_seq_set into the hole after buf_index in cacheline 1,
> and move poll_refs back next to refs in cacheline 2 (as in commit
> 521d61fc760a ("io_uring: move req->poll_refs into previous struct
> hole")). This keeps poll_refs out of cacheline 3, puts the
> "linked requests" comment back directly above link, and shrinks
> struct io_kiocb from 256 to 248 bytes (1 hole, 3 bytes):
> 
>   Before: size 256, cachelines 4, sum members 245, holes 3 (11 bytes)
>   After:  size 248, cachelines 4, sum members 245, holes 1 (3 bytes)
> 
> req_cachep uses SLAB_HWCACHE_ALIGN, so the SLUB object size on
> 64-byte cacheline architectures stays 256 bytes; this gives 8 bytes
> of headroom before another field bumps it to 320 bytes (5 cachelines).

I like this patch, but not necessarily for the space savings. io_kiocb
is organized to be efficient in terms of cacheline usage and dirtying
from different users, but commit f4a1254f2a07 ended up messing that up a
bit.

-- 
Jens Axboe
