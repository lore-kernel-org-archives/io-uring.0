Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121302;
	b=FeZO7GFAAcOWLHV1Dqnd/1lMDuF8FB9nUAL8MBcDbInXqDEgEus4A79d9dKmBneh5f9H
	 B0zON1PAQUtM4ztC1XlX7WezcKX5ahtck4OhiQdVUwJ6khsTSkbPBxSCkOFokKHiVo/bK
	 goW5pMaG7dHhrW4Rw+BdxJ8EkY60Ci72DVd/Qtv19+Bqb3xvx7APF22goqeuaQ9cSfXXR
	 H4kV/Ai122LC6FH4HyjFbMUB+nYvkqmaC61Zl0j6+wRiPpLywoFhKX6K9ju61qteU6+ZD
	 T9u+3F546izgHemNly6AYdey6dh8Vu9vfgTgF1JHcq03N94UfLtbMSKe7JxTm34Y32w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lhlbP4cIpIFU0za4WxkMdGWs4+EqySDkecOOoXQ66Pg=;
	b=GfQqpkZ2yQVf/KYQ7CroYJCUVjktXvkzK5rxwiadySjs84YPIWegYF0mQoPCTLPWqS5Z
	 nVFEe2IhS6J4c+H0pYonl0r9TnlYmK2zjIOayQw1sguYVir+8Ci1Kch0C5i9vkajJP0qz
	 T1OyzG36G43G9UcT/XjqESUFiv2Mv2OmzvaZAGAYX5TkmByavcMk5FAzadU4I3o1wq4Fq
	 oRYjOQmV4wyEJhVbTd6Fd+h9DVo4zWKwyNCverqoGzJ2B74kNGCpzgQbVe1De6dfAbe5u
	 bZUK30jKwK0sGT9JphT0hvl6eJVDQGysmcY+sgHC83GgnvaeujlIOPTaH3JyLSdN2Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=UIPheMrE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D727C606A689
	for <io-uring@vger.kernel.org>; Tue,  1 Dec 2026 10:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D727C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=UIPheMrE
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7d2da166818so6932706137.0
        for <io-uring@vger.kernel.org>; Tue, 01 Dec 2026 02:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796121300; cv=none;
        d=google.com; s=arc-20260327;
        b=mqDFhHWR22ZNx2j1zQichJf160EMJlKsZFDahacQybgxRaQ+A5erhpdNZReM/maAIs
         VrB7dEIji3cEz4KuqEaZE5S04cSqn2zMeq7+WmSXcKpunTFHQNtOU5bC/+Joaqz9kJbE
         DhZVda25FReTYF4gXCiP5RB9MNPB9t9XrKGq6QdcJldINqSepWEA0zw1pU/CIVV+jLxS
         6Bbdn5ksCJd5+39k2yjbb2PGd52xXBiaWdKflHRoWAzSjFldPKyVGCiyeOGVm5HTgthO
         unbQHbXFFANsACzlWGMXbFg8IYODbzcAt0Kh2e0cbmDMaw8ANXwMp1NVUVFIzErImyfc
         EuDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lhlbP4cIpIFU0za4WxkMdGWs4+EqySDkecOOoXQ66Pg=;
        fh=WDSrYXYSaViQtnqIkN3wli/guAherH2qz0Vd75QhXHE=;
        b=Qyztj4PCSiztgBNYY1re9tPgWytoUgHQaCbYTSiXcHB4c27Ut4Q6lM64T68kCdXWrY
         FMaEEw5azwdutJcIDAErHxWhGcGDEUpFzMM+1O9QVfG4RZyB6rHCQDdeloIszyNUCajl
         oCt8bEWoaIw41wTqO+ba5DwlAKFLmNuNMfFwUBy1NjeOFe3O43s5pul9WBllsuqWpKLY
         95hq2zgfWBAeG3kpCaXVuWRWxhZMxqQ1KNX4o6W2vHw4vNW7kmos1O5Z2kJbTsJUeh5m
         Vtm4ArODBHZ+kRWaDJbVYhHXFzBfAS2qrfV0+i/IpTlr/rJJdGNw5idfbq2jmbDdSYJy
         6+jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796121300; x=1796726100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lhlbP4cIpIFU0za4WxkMdGWs4+EqySDkecOOoXQ66Pg=;
        b=UIPheMrE/nwu4e/S2eQSDUo9S4iOe0zcSScUCbBoRXU6Kbsol78zIV3fIHnKX8upGB
         uWq+Ao+Amhob/pMqR3d9MadW/Z5yZAILEircqgU4/LUSE09k1ZobMrUqtV9ASitYcZqZ
         XBKFVdJzhIqRbVp7s64aCj80DOK5W6CxLdMwh4wPhJpirLGROZIVGDOFF72rWoPbgjZI
         db6JrcjEIVqS4gIrLLUMLw3hNsS2Ixfmv/ecaGwItf7ibRetHk1kPOvaild+H1RZX+Xg
         6R3IVaHM3taTsuuQIOzIrdSdLBNnyAVB9faR+vwX2fEjvkd1PUU0m121w+1mstZKcGIJ
         +Xng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121300; x=1796726100;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhlbP4cIpIFU0za4WxkMdGWs4+EqySDkecOOoXQ66Pg=;
        b=BeqSYj71/5EvBXVxlaUcQ1I/Lgu9poocGePWzwyXRC7LPTCzqW5qY/+sclMJiDKoTp
         BAHJKeFrLC95T68YBpax+ZZmszdwXnWSNMr9x0+bCjZqZlNA6PWjGuY1GFJgTFcCHjhZ
         j6UjfYslmJV6+xnpufN8WTHX+nOgIz5hdEPDgP97cx7mLC3p2sJPtgwta5fqiCLgNCZ5
         CADZ6p1ZSHvalzgBBy+PifPx+igEJyMedu+3dVPdHl2lWdSV8M4Pn4jnz9oF1c6HByAj
         KckwTUNxqldqS7aj5DGFiA7JuDDHi3O1d0sT8z9s/zodTBTj5z1ykxhO44zBv36SU2/J
         cFRA==
X-Forwarded-Encrypted: i=1; AL+hErFwN9ZSFJvt4M1n6th25QeLHe1nQmNVotHGO+bkwevF3PildCn+JZ6whGlXMD6Qm3+dzaO/AQk+cQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/W4rYt7/pxnC3EVaPzh8iYcqxdzpVHEWPjDbuwBxTrU+dECtnO
	YX2XTwHoApMjhcOkqAU1RI7w00je1BSEvhwJeGyEuJd86BI0JQn4BvN+4NzHjevKNJ/lHqjyn1Y
	J24+KN+6nVQysYQJDt2JOAcn5RxKeNhABXk6UkRu+9JXdRVyeaX63
X-Gm-Gg: AZFdTZf8iwikH0u+lS9GkevlI25YH2GVjbAJK/vPE7F3tIES0U/BFPlJCZ3vuoMD/hL
	cZzNROF5Vo9tr4m5aO1DvFvbPl55kfM0MdtRUZY3PQqt4Sf6q50TYIAytnUuDJZJfPDjMAQCcUD
	rT6lYvQv+W2zFd8obsT6bexKVQzH+5YFrfH044WG/Ikl41KMhlN1AEpzSkRN5vrWNuw5yrHlI0n
	Oa38tzDgwGxo/e/e/FsLVJq0JFDNxr5L57jawf94RB5501oB/3h+j8uYJT/j9maSJXxqK31VztO
	+xx3Aa0ZcxlviqM5EyEh/2tjm58PUUtUorm7mqtTLZIGIbxhVXk3kWv3FbP/NeIKa0rGflZPeZu
	0vLs0qyEm7Am4VFmQSllv7spQsMSDD2BvYBMbODNQI25+PYpk0wXjefoPKYM2dvt+P+NUDUopov
	GS3JQtkVDKj/QP
X-Received: by 2002:a05:6102:3911:b0:7cc:3eb0:6ece with SMTP id
 ada2fe7eead31-7d739688228mr24247497137.33.1796121300510; Tue, 01 Dec 2026
 02:35:00 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130161103.1972677-3-avi@lists.scylladb.com> <20261201162835.FD9ZTWyI-lkp@intel.com>
In-Reply-To: <20261201162835.FD9ZTWyI-lkp@intel.com>
From: Avi Kivity <avi@scylladb.com>
Date: Tue, 1 Dec 2026 12:34:49 +0200
X-Gm-Features: Aa3M54rnTOenPgaQBQBiT4vdWf_24c3fgxBdRB6ERu9POCjPQke4qykglNGkSKc
Message-ID: <CAF950WKQmdhmrsbMuCn6TTCfryHGtVC8ajjAS6HnNJkspx+ijQ@mail.gmail.com>
Subject: Re: [PATCH v1 2/5] nfs: run the direct write completion tail from task_work
To: kernel test robot <lkp@intel.com>
Cc: linux-nfs@vger.kernel.org, io-uring@vger.kernel.org, 
	oe-kbuild-all@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:41=E2=80=AFAM kernel test robot <lkp@intel.com> w=
rote:
>
> >> ERROR: modpost: fs/nfs/nfs.ko: symbol 'task_work_add' undefined!
>


Thanks bot. Will send v2 with a new patch exporting this symbol.
