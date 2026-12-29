Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551281;
	b=QciTgwtaPKdL7Nqeq3Ui+Uza3X8SqbMbm2PFVo9jNCZTAj8SphA5adnVtZtiBlc3Vm8Y
	 PCiVw8WvdB2ZKSGG5gAB9CkkTSPWKUb1rGXf4bSPijgr3dlpHKA3RFfRlJFIOy9IQFIjw
	 PUn0jDaxDMltSCbhTvCeeH9ptTMjyQHqjT8MsDYfIxApdcSiIRfWVuaZBDtoHXj77UhQr
	 3KTq6yMRRmZVuyXPxmna6bm2ykIIoqKVoe2JpmPcFOb0W+hA9CcShvI3JD95tKwvSPHmQ
	 2bdwHgn5Uk6M0+BSir8gTQNEl9QW1hKJraLjmwhp59RZF9ftByL0Ox1GDLyIBWW8hXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=1EWKpLzaxbv6kvOq1Nga1fihEStpyXNXrjSEdVEhDoY=;
	b=Xya1k7NrhJGQyzuz5sLFJikIMtTWNWTJlOYvgPm9uAvprS5OMowdIdG6LaphXuI/+uvy
	 D6D3axQ/EG6R9yNJCsZKpDCIfWfVuLdKNuptAwHDotT2DYmMQerhFmFDQyvzraYojdvei
	 GATNilJ+LkodkDnoeYgbuGrcSO1Bu8aQi3f3ohBbavhU/U6eEgneH/E+9dn+l+asKXbQ6
	 Md2NN4cettr0UiCwRdbKvxJ22yNMObCKmx0ss6epxTXXdu8WmIiaVvFWO4NJRNVeMmstK
	 npqvlMnS8+Dw9EJDKODva5ymFhp4Z+I98b/HqFIyQZWlCBoi17jdjmvrdt39RqAdzww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OX4WV+V8;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB3D606A682
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 13:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB3D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OX4WV+V8
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38adaf3b69aso6643054eec.0
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 05:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551280; x=1799156080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EWKpLzaxbv6kvOq1Nga1fihEStpyXNXrjSEdVEhDoY=;
        b=OX4WV+V8Wd+phTU89cmTXgWxKdqnkwZDwlj1cWB9cJ3y+DuGBk9oNZmYjZHcHmFnSX
         JevzacWLTDgJEBatLeRGScn9/6Nh1YajGdoOd7eM2C3chXphu6YcusubcDlI6vC8V4lZ
         +hRBzbrltaei3ZkZp4j0WZMjWbWY0C5ktIKfN8yENMfXSQ4lckTFMdB+b5/kZZnrAG93
         SpYyDKH1M22LrZcfGmambTKazgMhg5K7xvT8td5+SFgH3pdWA1qnPcBDjPDo01ZXeCW5
         h6Inqw3eN+hwzBVzsidKT6oZbi0oykSNHsNwd3QXTPDyCDus8sP16enK8GQdFsUeGfa1
         suiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551280; x=1799156080;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1EWKpLzaxbv6kvOq1Nga1fihEStpyXNXrjSEdVEhDoY=;
        b=I8oMU41Z/35YWENBDOdqhy0EZ8zr57Sv/erRnQI+vTWGIedpQrn8sO0JkEwahVScYz
         mXUTzBr/fP0va3PlgkBxZATQG9mJ5nnZlKCAW+vY7Dz5I9d7EwWrqRF7X9i2ejJ6zGFA
         X6SyxWIHwCnmQIy8FCeGxCBYexIvfhaOQw6IhPsXU7IA52jI19yKfvK8/EYU+W0uPXbj
         HoJuC3HZ1VT4ZczO1KqgLIpAAtby+VmfksDvKYr6fwYcDXN+xNeXuiDmwFHvRrub8jya
         kn7EV2k3mi0r0CrTMk/2ZOs6M0Z4cBSZ3Tf+YTYimvUHn56X0vVHsVNJJX0Q7JWmhEWD
         Yvxw==
X-Gm-Message-State: AB4q+uEgnpZRowZzicnEC6GWZSO0w+PdVLt2uP7nK/V12uYz8S7OfpUB
	w7iu9AGouXq3GHzBzi0a48+NaXNBCEvWVf5W90EqhZnjJ3pNkhRpYxdI5RuQz1ULq28=
X-Gm-Gg: AZFdTZfhM3sZ3+r8yQPG4JelGrgtweaojIeLy8LFL+10GjSKsl7VkR5Wk80klAhTQhI
	XEvbUGOnFZ02pVXJ6UBbOG+JR6rh+ne275kY2AKPDlC5oZgo/ljkArXmK5aDOh4fiizmVfe+G+X
	EkXgiaHwocydWchMY53DvolgJHcWMrVWheqwMJwn6SLH2w9SXr5bkmETnqfCHZz1Sm/ATTUDlph
	doMvL7a0FZFBk3M2CzNlmwviGGorvxVSN3XiRlfCbfyo3DjKx+uFCXgwfc8HNtdGzFCujM3/62v
	iJaqqdER3hWDb0KgwUiyo859HR03f4o68f5O5GyIRSsbaP4ReEmvRkwbK3aIQcj5I9I8FcKDudI
	3L4GnZme05GMp7lD+vi4/GYOBF7VWafxwzSew3lapha+GxWN/KEFlbS+SrcE5sv9VF7UZckfnia
	vGpLObqHCKi9W9Ve96f9hMeH9JsmboeNjeaty3BBAAfRR3M/alZK8ezVzKiUrPR4k/an9dZ0o8C
	Ez1rFjbYfHy5J9Osnk7Tr+4LOamLyZpj08Cgq1DbNZSeVfXZbyltPrm7cYLhdzepd3i86LX6xoG
	q36Kk1U1Wm1/XODFx83DFzbv9MB2UtsFTfcLf+L7c1yvUpJE5V+0vZ2uO69HWn8JGup5h5or6/B
	SLx591aMANXEjrjIxyCv5iAc6uopbzJUOVNxVSw1urhzbqDi+3EzlXvMNKwmtzeTnMfgUXGTB/Q
	==
X-Received: by 2002:a05:7300:80d6:b0:389:d38e:935 with SMTP id 5a478bee46e88-38b24320f86mr30662417eec.29.1798551279798;
        Tue, 29 Dec 2026 05:34:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm57652483eec.8.2026.12.29.05.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:34:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dominik Frisch <dominik.a.frisch@icloud.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261227180545.76213-1-dominik.a.frisch@icloud.com>
References: <20261227180545.76213-1-dominik.a.frisch@icloud.com>
Subject: Re: [PATCH] io_uring/net: keep waiting when a connect retry gets
 -EALREADY
Message-Id: <179855127531.247917.4189870394914009800.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:34:35 -0700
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

On Sun, 27 Dec 2026 19:05:45 +0100, Dominik Frisch wrote:
> A connect that returned -EINPROGRESS is retried when its poll entry wakes.
> For AF_VSOCK that wakeup is often not about the connect: freeing the packet
> that carried the request wakes writers through sock_wfree(). The retry then
> finds the socket still in SS_CONNECTING, vsock_connect() returns -EALREADY,
> and io_uring completes the request with that error although the connection
> is established a moment later.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring/net: keep waiting when a connect retry gets -EALREADY
      commit: f589bf8bcd6ec0e4df2251ceb02eece29b6055e2

Best regards,
-- 
Jens Axboe



