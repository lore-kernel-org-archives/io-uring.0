Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796302476;
	b=iTWOCpy0Phb0DU9qI0ozeI16gN71jHOXN/6b6Nwe18E9MMEbRSOzL9PQfhuW9SK09WlC
	 PfJWJSjq+Yhzt4nTk4znyI3yxDOkwIDjodcvto2NPFq/+FMX9ts4NIPEj69p+bWL9Ioll
	 H0yhPzMOTSx9aAJTa7X8bpznlS3Uf0cZaXl1sf7GtJDxgnH+XdW2sJfxkaXJopRB5B0Bf
	 UXst9BcrEuIkR9sR1c6zs1fnUaZ3TV9cqDip1dUY0AjTUDY+nhux3n9SL3QvNwBjuQFF7
	 WT+raRGwto6BoYVCzcrkJdXbntClbvEQoddYKILQnNl68CH2kPkL0wLJEpozBoFPNuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gm1y3HjSbfjetP2qj6SkQ/PvAerOiP935sq/jHQIUpg=;
	b=wBR3k0q//fPxntBkCreSPB1istxLr5AWZhvwTiMWQne33IinYH4UXxG94QLPm05Gnrms
	 UTXMbw/mCzq0nqDYIsmgL2CHCpYn2bSU98GY6cBAAHbw/9llUJ8ZI7j1sEAJKz8bFsci9
	 Xg657EQWZyfs2SORP6Gyl/6kLAhsww4CYGM4Wgs8n/inyHA9XQj1z62cyzmLqBWxt/fw4
	 j+hJ58rfZJu+NtMEsOAcJdWaPs4o40SCxA7oqJ62gR/e+ZTMGJcCbrzv2k64YgHINDgHi
	 KUulbzMExEw77FS4bdloZTx9XKsmU+1+ZiSenxs1xyNkr10xfRGlXBm343+IZ9TwHHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=meNDBECb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D260606A33A
	for <io-uring@vger.kernel.org>; Thu,  3 Dec 2026 12:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D260606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=meNDBECb
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so22410929a12.2
        for <io-uring@vger.kernel.org>; Thu, 03 Dec 2026 04:54:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796302475; cv=none;
        d=google.com; s=arc-20260327;
        b=pYshC+kIediaOkfmueZNL080lLka/FpwaHGrGxMRo0G+Et05k0RajLzypF/5HK0P8Q
         TfFb0/ro5FH2MPGAIogoTD14E3nIxCrSfrL83ACHm+/W2deGX61uFMDIzkeChzgXfwGv
         bSKiBTGj/D5jyb7cNPoDRPwO0tsErrDZlydk4lx4hYdOHqpvuQElCmVUEyt1yMcluz05
         ZMiemiIwSHU1ov6uBCUFeJMWv2z2V46MziJbjzGKnBylEJuu3emxrDWqSUvOn8l9Xb3P
         RHAJSFv/aPrhan5WbY7jrgGZixAi9sNMDXvS9C0YA0HEfKLxQW+0lokDNkIHQq2gnrZO
         D4Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gm1y3HjSbfjetP2qj6SkQ/PvAerOiP935sq/jHQIUpg=;
        fh=LCNk/AllFrnIe4sqPRKOos7vo1pJCeJ5BXR4VCZoIHU=;
        b=bj/cZjzNvqxGHIig3rl1y4u3oSJlhjU97OhYZ2BYOJsoWTktsSb1crBHhLmarYEdgi
         T3ufn38n2iR+sVVC025st5ZtjK8xcf7tVbwHeAwe/Mgs+9wMxtdisciQmKeK2OzrQXNo
         e8JlIN0QONlTRBxZjqzndK+Te/OOrj4dtCdTEO3/K6PXUwH0OADJ16tyU4HcWTFOMfw5
         Z0B49xeH/Z8hYZeCEjsd8mmGT21WgX/qNsHIkfghEUQVN9AbE0wugeA1gMZzCIB/l3Ct
         IDBBqDtnlT6dvv4RZrI3LQzoPz5pOZkKejWve2YPiFybkce40/7y3nUEL65hJpx2VUie
         KPVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302475; x=1796907275; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gm1y3HjSbfjetP2qj6SkQ/PvAerOiP935sq/jHQIUpg=;
        b=meNDBECbGDbaUQbI4e5ytFkM83Zi4ogIgX2MtmVG7Lua1zLyYbsXYhq/JlvIX3Gjc+
         mYivqsd4+d3mItEKXoNzNLFYwqmerx98FS/id6sErEe2yCLr4QBvGDBbv+exDxWNGBdX
         TZhG6msCoK3ljW/hsvkrsiKkAWcnWZ594Okl84mVvUHjXtI7ydY/5jkwGaEoAC9BsWoP
         U0nO8oDjoHtpsDhIUAhRPIWtPNmeRtoyZVi8tBVgSt08DtsWDxGCQ+y06X8lHNhshV10
         YWl0Bn/sfXcVEl9kDU9pYSXABbpB83IjpzLeXMrUNy/N/Yqk4YlQ7hY8IjBuuniqy+K7
         6KfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302475; x=1796907275;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gm1y3HjSbfjetP2qj6SkQ/PvAerOiP935sq/jHQIUpg=;
        b=qJjtOXppwRhU1TCbF2TEZwHr3KM/c1LG2M1jrEaZVUIcW+aJy3uz+ckSOngrljkWZz
         hwF9QW6Ryu1YF/PbivRF00q1pnbONfGlLfArPVsvJW85BlhHo8Vi9D6kEymy+uCkvacc
         Z5JhTxmfywLOZEBTmfiT620aZKDIPpuHLiCNFzKCXYrFK3TqaU8IccmnLHqHMbKHRMxk
         32Hi6HCdFUUVsfVym9LmbGFbjWpeBWK5M7R4TA4gmh0BEXeYI8fQ2/2bVy14TgmNgdQp
         j3tDTFnINQMO6BaL/TNTc4neGnIYtVXbu/bXHaFeapu2lRHEGIietG8/4+J73PfMJder
         iI6Q==
X-Forwarded-Encrypted: i=1; AL+hErFI5OMpGb7HEDu93fsTd/2LCAeIZGK+3rFuH3u8fxPyNrlQbXC66RjvergLfT1dDnuB0cUMtwwG6Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Myz+AF+W7p3XfRvMup7xxXM0o/aS+BrNSGsIor1iikaSBaeUC
	0UoPzbZfUACGYDCfgi2LmA70WFIAG3bjCke2plMa6bPg+hJ2gZN9eH43HuAaR2hYtTWifiSpsnA
	0DYQW9puLnnJyHlPaK0Br+jYO/QJiKQ==
X-Gm-Gg: AZFdTZf57PmVcGdYGV+IYlNivnXp4sln9YX4Is6n9o7fHK/1lHPtW5xENa/H+rOqiPV
	WUbuaEJCfAEVeqOTvBF6aIEi7YlidwlVvB8Od6TSNmi7+Y88S/5fVSPj/2s6Jn4Sk4tx4/tjTEw
	4L+gv0lwfPIIbpUi8N/Y1xdGW4hAMEodDOnKMKnfmmVnYbUJKIaVT3f8toYGJh1kpA/PIiffZqY
	KpaqThu10o0m1IC0XA88trGZQ/zpNten2cZOng9FcRzdobArBv1Z1oiRZf3U2ChI9oYTrs3+l+c
	yg9/HvsyXUAPHJ0CXmlMSGXCnnbqHEN0zJyxcOLvOgHSjvhYmNKrOeRkYDFpNk7pcsUFEGzs/Db
	CRWAnKTqhp3NmTAvVbgLXA4rpryt9JroDV0N4hGR9pBsYJfLjKawVNdF1RG4xgswqeFp8YU2Mwh
	m9/4zFMAC7S0dXgGAsG9bBSxURo+UJ4T9kpjjlKI9oqZPpJddj3R4V6a16/Cq+mZ4BMA==
X-Received: by 2002:a05:6402:c513:20b0:6bc:9242:fa87 with SMTP id
 4fb4d7f45d1cf-6bc92430017mr1068031a12.16.1796302474650; Thu, 03 Dec 2026
 04:54:34 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130072837.4191677-1-diangangli@gmail.com>
In-Reply-To: <20261130072837.4191677-1-diangangli@gmail.com>
From: Anuj gupta <anuj1072538@gmail.com>
Date: Thu, 3 Dec 2026 18:23:56 +0530
X-Gm-Features: Aa3M54pEv6XcoEOoU2GbTp6XxjQuPyB5F9M-RiwlpiGex_QTlN8XCnJa5y4-iTc
Message-ID: <CACzX3AtgUP4AyvPSjMcyJzAQ5k2C7YCVMM2OXVicR2DK9==KGA@mail.gmail.com>
Subject: Re: [PATCH 1/2] io_uring/dma-buf: release the I/O context before the
 target file
To: Diangang Li <diangangli@gmail.com>
Cc: axboe@kernel.dk, asml.silence@gmail.com, io-uring@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Diangang Li <lidiangang@bytedance.com>
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
