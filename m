Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510638;
	b=eymZc4227iwOUgxciokEBOdflf67A5WoA5Hxs2U7/T+r9Oep7C1mKrAPuv9BvMPzdfnH
	 AsJwQr2ZEZ8JziUjGVGnHyntJHl/x7AUj5jZhF3Cq297VIhawRnW6F5eNOu1TDwXuC6vw
	 C5jlVutJkh3uZSshYn5l2+42VbpZkMXaepZUsh3XSqc324jQQokQ4t3WTF0ANU1AJ8Nrn
	 mFkWu/xPcy0u+k5znC0exqdRzgLvTlyD5Uy2iXI5Otp6UN0QD5XwxbMMx1yDyQlYVO9TF
	 NGSdvYzlCGgjwFBD85jRwGYIf54TJjjEEmCq2gHGnQPCh54acDiBBRvvM/qaXwIUh1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=2XuZu5t9W5QlxquXuEhAGpj7plVGQvxr9z/jteAjgkQ=;
	b=M43S3zGDvWSlT5vseCFRSSGxMJUuUYXr3iVssmGfCiGZjaOmw3aQYjId9OHXXZaYKaYk
	 Wx/OBama1Fv52DcP2soVNmJfBeZMGSfo3O0wPK6OLQuPjzJ/luCVhAbMX0SYmWKvIUtLd
	 gLHRjDokWNCTFteEuX6y1dSHRp9kK73wP0OE10a2PuCDrSXc0zhsV2GsgQfNwecWAyhOz
	 RGfr14ixSlz4d1sPZZfZUpY3VNgkHFGWL9h7J8iVgSa/PEhNPOfKOGRCUUOhWnaKyGR2Y
	 6OR2gRSL56UMLXavami3eYC5nokMQaeVe9IvWFzer1q8vTAUzd34S/jtfZv26ptPdzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MuWjrKYG;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACB2606A31D
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 12:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MuWjrKYG
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a43c0b706so1086115eec.0
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 04:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797510637; x=1798115437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2XuZu5t9W5QlxquXuEhAGpj7plVGQvxr9z/jteAjgkQ=;
        b=MuWjrKYGEUChE+cUCIM2yz7vg8NFwB2vtimEWRyoO9NgCgDT6c7x1m5MR9M7zePLQ+
         WpZ8QxGqX9eRhzdTzkURjyXlRaJs8rQ6a2sqEkkes5bA2HuTSEJ6jc4cwBYRyhEhMp3t
         3iyNxebECeLU1a8OZqbDS4iozjWVtPNszZDqUs/oZ9tArJ/S/DZS2xwtv459iq14nA3Z
         MTVkiw7v+mBQG+8d3jqUF9NRiX8NC1pDZpqRBPrJvw4dmCn00j2TpkNLynPM1vYA1rag
         FswM3BsRzfZqXPQ+JAZA3jTljz58zcX4rnUIA4MiRS5C/23KeeprNT3dH+1yCV77F3Vw
         tiGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510637; x=1798115437;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2XuZu5t9W5QlxquXuEhAGpj7plVGQvxr9z/jteAjgkQ=;
        b=sSjYG8PRD7TzfvTPVyvGojPVHrKWxtiPpyLbxHjFEleEz3COWgjLzP4Y4wds2bI9bd
         23M1UuSCn0AxIr/HXyvv4I1NV+MvI3NhVCYRbNseRaXpnnOG6KwCDqC85w7lVV9gSSEh
         Jtd2O1KurrlvxxwuaOIXbOq/QAJoB3MPwbdQ1roAtzgo8OSoSEeUUAbovgq32OPcNSoc
         dV8ESPYiYGHh20QewZhaiBkvRwVa5j1z+Cq5/J+JZYIUIJ64JSSjDp30B16dnDwTtt6N
         DSQ70Cmnj24HPOxx5BsG4ValOTZ/QM2Xwu/XYMY1sJiWPHASJOMFAK415bIqsTJ3pqw2
         uQaQ==
X-Gm-Message-State: AB4q+uFh+XcPU873YpEIGNAk4axjeDgBCfo5pgyH7hgyOQHxHVAi5lb/
	MDaIdtZl13Vfe/y5uFIZNB6H/3l9Ely16tY0vm0iVtkxM3pE9kd1Srg/VRxJkJzas4bYuZy2QP5
	BOjIVxOs=
X-Gm-Gg: AZFdTZf4barpYa4yb3vNIQ874Hp8/9zjHX8Bj2qTFif4tMe12JH25uDli2QG4R1r0SS
	6eXhM5FxTUsQbTMSKxtGZJaijkf+fOfg5ERu19kfWKklzdPhCtlZir6FcsDftJ2vZ2o+3QmUS3W
	xNtDBrk66bMUb/ZhCZ37CA5RsptzeI4V5595l8gZ537mFCjbgtviHyCA1rtm9054MMYPouUl1OW
	KxMqU7fJGdQK40c0B/Uq2KcjUkR6WAqO/5GgzGUmDGIAwyOzVH4Iv0qGy9/4L2Iv2mvEwRK8+9L
	Bw7p1GRi0GRnpbQfpCknQEsHbcU6kzNPzcPMQyv/brFlKsc7IEJ73gCGzHi6B+7UCehsu1wZiqp
	7oFysm1NU3Bv7lTwBfzboA4OBiomcrbJotKICkIZy+9g2ZWO/Ihays1fW66bJHNcFcYDO2MRIs2
	nej9KfgFb3RNv2yjv0cKs4O0NRF/yPZWSkW/S4ZLxDowX51lGG01o/iatYo+EPNQOcBBiqtbwFY
	Opqc8Otr0EN101iBbsMfKuXunRVu3ZIGTuxIxat9b/5Aj3PG8GHWM5r3ycSyBclPvYILo3gBR1m
	/BubD4u9MrIRdFY4jBZIOlzmz1Q4Knh7WeDYotQUc1nlmu3bjZ6tOoTmSDXVZ+VVpyYyJbIbHnB
	XzBY6ftuiYzq6ijzKq2A8xX9fKcVFQ8Vyy0f5z7sixYFqiwzh/n1UgK2h2bcF7EMJ5q4RLw==
X-Received: by 2002:a05:7300:a59a:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-38a725d161bmr1921945eec.16.1797510637080;
        Thu, 17 Dec 2026 04:30:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm20167695eec.26.2026.12.17.04.30.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:30:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: io-uring@vger.kernel.org
In-Reply-To: <20261207063705.2460540-1-hang.zhengyang1010@gmail.com>
References: <20261207063705.2460540-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH liburing] test/recv-mshot-fair: run with buffers
 smaller and larger than the cap
Message-Id: <179751063639.55303.17814049385648627089.b4-ty@b4>
Date: Thu, 17 Dec 2026 05:30:36 -0700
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

On Mon, 07 Dec 2026 06:37:05 +0000, Hang Zhengyang wrote:
> With 32-byte buffers, a non-bundle receive that ignores the 1024-byte
> per-invocation cap gets 33 * 32 = 1056 bytes in a row, within the
> test's one-buffer slack, so the test can't catch it. Also run with 512
> and 4096 byte buffers, allow one receive of slack, and size the buffer
> memory to match. Without "io_uring/net: cap a non-bundle multishot recv
> per invocation", the 512 and 4096 byte runs fail.
> 
> [...]

Applied to master, thanks!

[1/1] test/recv-mshot-fair: run with buffers smaller and larger than the cap
      commit: 853b605d31fe4ad560ccc50b42e58a4b792cfcd7

Best regards,
-- 
Jens Axboe



