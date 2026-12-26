Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254934;
	b=bAWFMN24Y/HQhgC8Ys9ZX3kpHzidg8U9BpNdw45wkQlnIatHV162Hj5sMWp57PK/7/0g
	 UkYxZ+13+rrwUNz5eHWXQYX+HdZ/njpZdiCoW6uGqPDcznG31frC9FxpB53DXzKcVB6uc
	 II1NfkPp6NJ/9VMG2I0PLc7hDozm6nYraCNmtnq8+tfRLWllNtpLnPl/AhKqVgQO3m32j
	 iYnINiNz1KKI5Q8J4sN1iizGfjTfsvALROqtQNYviFLLKwCCFVmsKmkPQB50A4L0Wu0u5
	 s6U/xIDRHteCB6U7IIl8m29mj4D24sL7M/NWNFA6WVtoYLWP5cijndaxWvu2BwT9ndQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WuClcbOa6DWBnj7rfGU4jFXMV25WAlROICxEJ+Mmr48=;
	b=mTX1SRtjxHzpW5MD33KCXMl6RVVoQHifmoX0IdF98ZMVINlQwYUWONK3Cps2n0JMuosI
	 +qvOvzAfpm+GDGSSFJJwjd6pC/FOk/lyV5ir9+o48phEkOaJxT8ruftphl1xmV8tA64aD
	 ZSaGYcZOcjRHnk4PdmstwkTauq+I1TzktL4MxNFo1mAq3tW9AJUmQ3nypvJY+NpyXBcTe
	 4qX/QGxAMgCCkOSFwkm3jLetppTdva5wMOoZcFeY2xEENKvyeVpN6bouc+hzHkbKqE0YQ
	 vW6ie6vl1FS+ku6kZJxgFvG5nDnOa//pATn1jFRYPoF/aBtPX524BtY8nMVfX5JYMvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DzmfeeF3;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F780606A322
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F780606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DzmfeeF3
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-721abbc688fso1194817eaf.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254932; x=1798859732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WuClcbOa6DWBnj7rfGU4jFXMV25WAlROICxEJ+Mmr48=;
        b=DzmfeeF3Ay1w6HzbL0XPGFajgw1v2P7GtyJEzgx0zzKP9VQXTN42kDxUUEZAdnx5Bp
         pb2S5+dAB7bFfLteyf039rR+RQ0RFHDEcwotClHKb/Njehf8MsdL71m8aCNSwpc0VYBi
         r+sVq10O1LuPHXyN114DZ/zs1hcwOoSjmOkukpTFPFiZwDxKaiyZRqOgUu4o8EEQr9fr
         cmdlO5LHaCwrwzJU7c0IBdE/JSCPrlIhsLyncZoBpFPEKpIoeDXu7FGVZ3n3ihAkWfof
         ZxjWQYmZkignDH5nlEbH2aVJZ/MRKqQf91ufZX6brSjtXpkTMUjIqbo2/Lds98IvmO6i
         0Fdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254932; x=1798859732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WuClcbOa6DWBnj7rfGU4jFXMV25WAlROICxEJ+Mmr48=;
        b=gVnsgdc5tEmKxl831jzPLNYiIlyuTP42wYXchkIgM+OEqtLwMXuadqKxMdBSwsKDnE
         BjGje+jHyhYPiDYWnaDBocc1IUAhfrc2mvPnCjYYn0Dsvk8MsZegxCuxwyseNICM3Ep3
         gSI5BU7l6yvfftmQDjJEuxxNqk0MsxVE+ewTntlae7EtLk4XkMY85/Jvx+MH1N3CwUKx
         RIXOO8VhiBX6oNqHPepNEQAacF0t5It6mjHzCvL8dibjbBCTyHupvd1DqnyoZJDM3QDj
         l1I1xzoCllnK7DcFB9KRXaUlyIpB3KsMeA6L3CeeRHERCD4onCxe3kig1NKhnT64fX6C
         FdaA==
X-Gm-Message-State: AB4q+uE2AijdcFve0IIliFU3ImuTFw1+IEJ4Qcg91HntCU98w42MvdxY
	Kh9OR/aYY/nrHIIJ2B6yLQesM+7kRkFwyPBwoLdFBRizWtvuJi8olIYfF+3vF0PLXNJTHq21fkK
	Swz9/9Z8=
X-Gm-Gg: AZFdTZfQucmF9kteDbZypJl36WmG7H3YtefcpOO8/w1WaRLHbiv0wVjyoherZcsBoSw
	iFrZD1tKT0HIbENxEpTlKdnolrG/gxfCtwRjOx7zfXbHcDK3Cn+EWjY/e9IDrOMRPny8HFMQX8x
	5Gt9kkzuORK4cmgNssMmUxMpLqZtoJCJfU4t3PHw9rXTDdO1hqD7DrQGkbP0KyoUlLEz1bGDacr
	eKA94uHrCo5f/uy8Gmf3+iXlwLC6eGSPN8+MoebUyWvxv8RPfsK0LtZBnLCV627s5vTu36kRxfH
	6MjT2jgoMy4V7ZQf2gsw6H5aMek2mCIxC1xvxldSvRNTTBDmH2UNWwDxVm4G/whcVnUEh4lWjGx
	eDYmhKzag2+cNgNUMFkWxhUSTvVEXzyYcyfUWIywIjaxkLSzJFKvb5g6PWADkBe2wbk87IW3X3m
	A4HpIn1PCcLlPvkI7u2ZWZMSbWnkDeYlHYuTkeF62Qi9zojDCahC8jcCxCAj7Ta0PZafwBHRIT/
	xMRs++ChnWIYWJuiYbaAhgPxmLLW54d6rsSBGswm40EVrlnbSgWz4bk3k9jGiEibssosDHRSKWJ
	Lf0HjYd8ON5/FRKF/9Q/43KrU7EutGtotvsXfb+L+Lmys28223cyfHq78vcSEXuJ0gglOKPjQlh
	sHNw+pdmivgsFAFaTMyjB5eR6xmCulaFVyuRBXHPMBuGAE8dmBPU21uBACoEFamTW6cYbILdXge
	JESLo=
X-Received: by 2002:a05:6820:161f:b0:71a:e6e4:5554 with SMTP id 006d021491bc7-73abcd628f5mr10271433eaf.12.1798254932607;
        Fri, 25 Dec 2026 19:15:32 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 04/17] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
Date: Sat, 26 Dec 2026 03:15:06 +0000
Message-ID: <20261226031519.3145372-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit b6fc5e287c18cd1c9b5480c76dd0c6f44d0dee6e upstream.

io_ring_buffer_select() can select a length of 2G or more: ring entries
have a 32-bit length, and a request length of 0 takes the whole entry.
When the buffer is committed right away, for a file that can't be polled
or from io-wq, io_kbuf_commit() takes that length as a negative int. It
then clears REQ_F_BUFFERS_COMMIT without moving the ring head, and the
next selection hands out the same buffer again. With one 0x80000000-byte
buffer in the ring, two reads of a tmpfs file with a length of 0 both
get the same buffer ID.

The recv and recvmsg paths clamp the length only after the selection,
which doesn't help a recv from io-wq. Clamp it to MAX_RW_COUNT in
io_ring_buffer_select() instead, as io_ring_buffers_peek() already does.
An incremental entry longer than MAX_RW_COUNT is then consumed
MAX_RW_COUNT at a time by an early commit, as io_buffers_select() does
for sends.

Found by Andres Berbescu with AI assistance; fixed and tested by Claude
Code, I handled the review process.

Suggested-by: Andres Berbescu <aberbescu@gmail.com>
Reported-by: Andres Berbescu <aberbescu@gmail.com>
Closes: https://lore.kernel.org/io-uring/CAAOipkZW2sfxsnbXemEdxENHr4a0rKOBGPkUn44xsNbmarZpBw@mail.gmail.com/
Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261206093502.2059824-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/kbuf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 1f95b64731dd..debc1cd2866e 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -210,6 +210,8 @@ static struct io_br_sel io_ring_buffer_select(struct io_kiocb *req, size_t *len,
 	buf_len = READ_ONCE(buf->len);
 	if (*len == 0 || *len > buf_len)
 		*len = buf_len;
+	/* ring provided buffers can be up to 4G, the commit takes an int */
+	*len = min_t(size_t, *len, MAX_RW_COUNT);
 	req->flags |= REQ_F_BUFFER_RING | REQ_F_BUFFERS_COMMIT;
 	req->buf_index = READ_ONCE(buf->bid);
 	sel.buf_list = bl;
-- 
2.55.0

