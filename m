Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003069;
	b=tHqbPQIYcNTvWqJLGiLqxSrYMtcizXhNSMPVBxrOnJNp0wF2BLDfUni5BYfhWrD1J4Qc
	 zHd6zh3kbCtq8c6XSSt103yj4fvmuFZy0MLXC08B7NnoMQZLihn5c3QICVncXa6n0RCqa
	 FdAAiudBFUYVzURHQlx3cGSgqo7dm21dTk2tNziO0AqhdvnAQRsJHFKiNcPX7FiWta9Vh
	 X9Im+48HNBT/UoP3uFzBA2POiwMedKMVwUh1z2zh7sxxqEj9j6RjeCaPNgp5prXc+5Bx5
	 G5ysCcxZTIqQ4Eyw+6FF9bMpKk1dUwd6KsB5MNPrV/yHMNrk5jslp7EGz9KCtpte7QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OkuCfke+euVB4Of+Oiqicc+LFO/ehux2Eg3+2iPTuwU=;
	b=J4RnjRrkdYUrOpeAjfBAkY/wkExgrySnuSJ3Ry/lYahKqZscE+0+rV5dzHU/IYB5K4la
	 rd3GB0dPjOi61CY2lnVBhm5KedJ8Kw5XXKkFf4H6KfhLJvBAp3VEHGuo7DhgTJwRezPxE
	 vNYtnkaaYH8DYjdwl41vwmpgwE2jDwkRKLdZRrAvFctuZuIwWnrGN/f76f2rdDnj9dge4
	 jiC3ahSBIxve79K/6vKxznLBpmW8YrrfFnVztkMksvDj5QfhMAuo1HuKxWR3aXxze0AdH
	 Ex5LHPP+j6HvfG3jxYDrG80V4iBpDaOBY65rR79BLeOI26kTf1mOdkukauuu4m6NvFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yuuttIvE;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67696606A334
	for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 05:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67696606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yuuttIvE
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so948167a91.0
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 21:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798003068; x=1798607868; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OkuCfke+euVB4Of+Oiqicc+LFO/ehux2Eg3+2iPTuwU=;
        b=yuuttIvExwZNva4TQvIvNAFR/snk03efeqqTNCpvadH3ATNYhpA6Ifwb8t22AxJCZc
         IS9aLy2fMmByzrlauYBbqSTe06HhX/N5SrutOmvwlF85jNuTaUrdsCV2T+rTboouWcaf
         Nrylj2PoOpNCDuqFX5eDAmHUIAE9wN8QH7exSrdXAaWrzgwRz8gzFHiFVeM5WRT1oWfl
         qE3+dZC3lA2nCMugcugHiFjAa+hry/m1wKT77B1BkiFZgtV0RKqEA5h5UtqbBFKEnV0j
         uy3sX25y+D3nBnQiSSJ15q2c9zGMj8AhciaP1PtuLav1FnIml+IlhBh9tB8URr/UPTie
         9IOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003068; x=1798607868;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OkuCfke+euVB4Of+Oiqicc+LFO/ehux2Eg3+2iPTuwU=;
        b=hR+jyXNv9iwxbhyshNBoMX0akmfd+GvqteHsupP2ZmcZq0mdpM354QMy0QjhLeUAQE
         m1mE4/0qaYnDRLGa6//l8e2FuD/jC3G82NrewzzNvSr53ieRQl8tdPPynWwUsDSKIcxc
         yf7E33dQjnkPDSu38jt4FiBhbj2EaE34YD+a6gu+xAYgQJwwJDbOCQ8sduzFgRRch2rm
         LLYl3v7L4NFxgrku5Cxs5I58qqyKRBEXSmhUmKQG0jjS6utp1LYRiaX+OGSL3qLICAsB
         bLjqMYgARIG9jPOfIceyQGHqzxB/XUB2JeaxYzWafq0kwiSkwhGwlOP6yeD5BWBWmDvz
         iQ6w==
X-Gm-Message-State: AB4q+uHAOWDbKbFIS1dHU2y/Zp+w94agmfPgWjFIy7Z6lJf3LUVNiqL6
	B6pUT3sqOjADypnaKQAooTgNOebF0HwTfSbAj33OgRQiyXSBgiPlr3Ht
X-Gm-Gg: AZFdTZdSE7b11e1HJQEaH60r4QtZ40tXKWgNN2oSB4HzBitkUTXiI0QtJw7+yRtQcbb
	x1yzsg9AUJfqomLoqQM4BuBCt/bqlA3J9SJMxGwiZLgeu9mlMEr7w7+agYrH8riw1zdkc24nf/y
	QpMzBxkOq2VasPYyqPlyuMJ8jHboEPjhLdupDJwRupFMaum20Y0BfejebQ5g0KTBZ7UNnrgt1S8
	pgzNNmEH+4JIQfCyNSvLdQvwmLjkVU06WHGtK+NfzWSFjtBWGiTXkgObD2iV9abLBbLTE90s5kN
	Mpgx4gB0k4+1NlvX5Z54VAlszipgRmA0SJ/mERbPi3e+bkUgFvIb5U2jxN3uwwoSU1DETqa/W0/
	fdbMNwr9AE2u7BtV7dcVaARuKS3ld0zsHvaYrA/xZSiF44DPRtJZ34ybJ/JKC7tzSNv5p5/Amvn
	XB3cPVekg7Q50RCJiCELQ1AtrM2cHD1EdV5nvsQOlk29QMCrI/gA9+iPE1QCF0+YeQGwTB+KJZF
	TZQCWyup+QkOAASG03Vgc176bTti5NA5FU6OsgXz0nPkgc3G5nQQwH4riMLsq7L3pf8/ba3rhId
	v3BVTVn3UCORO/a613H9zd8qVrOJ5MDih2c0HOwganI5va/9aycJj8a9WbYKiW0pKFegM8XLDOg
	4kE73YDt/6K0iYBjKNytPKhBldhR4GTJ0+WI8bMsrnS1+sv9ts6zacIJFBG7yjOuOt+YE
X-Received: by 2002:a17:90b:3c84:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bbbb7c7013mr3822593a91.41.1798003068245;
        Tue, 22 Dec 2026 21:17:48 -0800 (PST)
Received: from [127.0.1.1] (2001-b030-a81d-0a00-0000-0000-0082-0318.hinet-ip6.hinet.net. [2001:b030:a81d:a00::82:318])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm20043930a91.1.2026.12.22.21.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:17:47 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, Pavel Begunkov <asml.silence@gmail.com>,
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
Subject: Re: [RFC PATCH v3 0/2] io_uring/net: expose sockaddr filter context
 for send and BIND
Date: Tue, 22 Dec 2026 21:17:42 -0800
Message-ID: <179800306215.42331.725241408369068846@gmail.com>
In-Reply-To: <47bba591-07f4-439d-a049-5e670f144b10@kernel.dk>
References: <179776880693.62062.447167484027149051@gmail.com>
 <47bba591-07f4-439d-a049-5e670f144b10@kernel.dk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jens,

Thanks for taking a look. I understand it's a busy time during the merge
window; I'll wait for your review after that and will be ready to address
any comments or run additional tests.

Thanks,
Zixin
